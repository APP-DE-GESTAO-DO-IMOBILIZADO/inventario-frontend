import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../api/cliente_api.dart';
import '../api/erros.dart';
import '../app/tema.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';

/// Campos que o servidor aceita no mapeamento (MapeamentoColunas), na ordem
/// em que aparecem na lista. Os três primeiros são obrigatórios.
const _campos = <String, String>{
  'codigo': 'Plaqueta',
  'descricao': 'Descrição',
  'sala': 'Sala',
  'categoria': 'Categoria',
  'unidade': 'Unidade',
  'centro_custo': 'Centro de custo',
  'conta_contabil': 'Conta contábil',
  'data_aquisicao': 'Data de aquisição',
  'valor_aquisicao': 'Valor de aquisição',
  'situacao': 'Situação',
};

const _obrigatorios = ['codigo', 'descricao', 'sala'];

/// Um erro de linha que o servidor devolve quando a planilha não passa.
class _ErroLinha {
  const _ErroLinha(this.linha, this.campo, this.mensagem, this.valor);

  final int? linha;
  final String campo;
  final String mensagem;
  final String? valor;
}

/// Assistente "Planilha do cliente": importa e congela a base de abertura
/// do inventário em 4 passos. O servidor sugere colunas e categorias; com
/// qualquer erro, nada é gravado.
class TelaPlanilha extends ConsumerStatefulWidget {
  const TelaPlanilha({
    super.key,
    required this.inventarioId,
    required this.nomeInventario,
  });

  final String inventarioId;
  final String nomeInventario;

  @override
  ConsumerState<TelaPlanilha> createState() => _TelaPlanilhaState();
}

class _TelaPlanilhaState extends ConsumerState<TelaPlanilha> {
  /// 0 arquivo, 1 colunas, 2 categorias, 3 conferir e importar.
  int _passo = 0;
  bool _ocupado = false;

  Uint8List? _bytes;
  String? _nomeArquivo;

  List<String> _cabecalhos = [];

  /// Coluna da planilha -> campo do app (null = não usar).
  Map<String, String?> _campoDaColuna = {};

  List<String> _textos = [];

  /// Texto de categoria do cliente -> categoria do app.
  Map<String, String?> _dePara = {};

  /// Mensagem geral do último erro (planilha inválida, sem rede...).
  String? _erro;
  List<_ErroLinha> _errosLinha = [];

  /// Base já importada antes (o servidor recusa outra).
  bool _jaImportada = false;

  /// Bens gravados quando a importação deu certo.
  int? _bensImportados;

  String get _caminho => '/v1/inventarios/${widget.inventarioId}/base';

  @override
  void initState() {
    super.initState();
    _conferirSeJaTemBase();
  }

  Future<void> _conferirSeJaTemBase() async {
    try {
      final r = await ref
          .read(clienteApiProvider)
          .getInventriosApi()
          .obterV1InventariosInventarioIdGet(inventarioId: widget.inventarioId);
      if (mounted && r.data?.baseSha256 != null) {
        setState(() => _jaImportada = true);
      }
    } catch (_) {
      // Sem resposta agora: o servidor recusa de novo na hora de importar.
    }
  }

  // ------------------------------------------------------------- chamadas

  FormData _formulario(Map<String, String> campos) => FormData.fromMap({
    'arquivo': MultipartFile.fromBytes(_bytes!, filename: _nomeArquivo),
    ...campos,
  });

  Map<String, dynamic> _mapeamento() => {
    for (final e in _campoDaColuna.entries)
      if (e.value != null) e.value!: e.key,
  };

  String _configuracao() => jsonEncode({
    'mapeamento': _mapeamento(),
    'de_para_categorias': {
      for (final e in _dePara.entries)
        if (e.value != null) e.key: e.value,
    },
  });

  Future<void> _escolherArquivo() async {
    final arquivo = await FilePicker.pickFile(
      dialogTitle: 'Planilha do cliente',
      type: FileType.custom,
      allowedExtensions: const ['xlsx'],
    );
    if (arquivo == null) return;
    final bytes = await arquivo.readAsBytes();
    setState(() {
      _bytes = bytes;
      _nomeArquivo = arquivo.name;
      _cabecalhos = [];
      _campoDaColuna = {};
      _textos = [];
      _dePara = {};
      _erro = null;
      _errosLinha = [];
    });
  }

  /// Passo 1 do servidor: cabeçalhos e sugestão de colunas.
  Future<void> _lerColunas() async {
    final dados = await _chamar(
      () => ref
          .read(dioProvider)
          .post<Map<String, dynamic>>(
            '$_caminho/assistente',
            data: _formulario({}),
          ),
    );
    if (dados == null) return;
    final cabecalhos = [
      for (final c in (dados['cabecalhos'] as List? ?? const [])) '$c'.trim(),
    ].where((c) => c.isNotEmpty).toList();
    final sugestao = (dados['sugestao_mapeamento'] as Map?) ?? const {};
    final campoDaColuna = <String, String?>{
      for (final c in cabecalhos) c: null,
    };
    sugestao.forEach((campo, coluna) {
      if (coluna is String && campoDaColuna.containsKey(coluna)) {
        campoDaColuna[coluna] = '$campo';
      }
    });
    setState(() {
      _cabecalhos = cabecalhos;
      _campoDaColuna = campoDaColuna;
      _passo = 1;
    });
  }

  /// Passo 2 do servidor: textos de categoria e sugestão de de-para.
  Future<void> _lerCategorias() async {
    final dados = await _chamar(
      () => ref
          .read(dioProvider)
          .post<Map<String, dynamic>>(
            '$_caminho/assistente',
            data: _formulario({'mapeamento': jsonEncode(_mapeamento())}),
          ),
    );
    if (dados == null) return;
    final textos = [
      for (final t in (dados['textos'] as List? ?? const [])) '$t',
    ];
    final sugestao = (dados['sugestao_de_para'] as Map?) ?? const {};
    setState(() {
      _textos = textos;
      _dePara = {
        for (final t in textos)
          t:
              _dePara[t] ??
              (sugestao[t] is String ? sugestao[t] as String : null),
      };
      _passo = 2;
    });
  }

  Future<void> _importar() async {
    final dados = await _chamar(
      () => ref
          .read(dioProvider)
          .post<Map<String, dynamic>>(
            _caminho,
            data: _formulario({'configuracao': _configuracao()}),
          ),
    );
    if (dados == null) return;
    ref.invalidate(salasDoInventarioProvider(widget.inventarioId));
    setState(() => _bensImportados = (dados['bens'] as num?)?.toInt() ?? 0);
  }

  /// Roda uma chamada e trata os erros da importação. Devolve o corpo da
  /// resposta, ou null se falhou.
  Future<Map<String, dynamic>?> _chamar(
    Future<Response<Map<String, dynamic>>> Function() chamada,
  ) async {
    setState(() {
      _ocupado = true;
      _erro = null;
      _errosLinha = [];
    });
    try {
      final r = await chamada();
      return r.data ?? const {};
    } catch (e) {
      if (!mounted) return null;
      final codigo = codigoHttp(e);
      final detalhe = e is DioException && e.response?.data is Map
          ? (e.response!.data as Map)['detail']
          : null;
      setState(() {
        if (codigo == 409 && '$detalhe'.contains('já foi importada')) {
          _jaImportada = true;
        } else if (codigo == 422 && detalhe is Map) {
          _erro = '${detalhe['mensagem'] ?? 'A planilha tem erros'}';
          _errosLinha = [
            for (final item in (detalhe['erros'] as List? ?? const []))
              if (item is Map)
                _ErroLinha(
                  (item['linha'] as num?)?.toInt(),
                  '${item['campo'] ?? ''}',
                  '${item['mensagem'] ?? ''}',
                  item['valor'] == null ? null : '${item['valor']}',
                ),
          ];
        } else {
          _erro = mensagemErro(e);
        }
      });
      return null;
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  Future<void> _baixarRelatorioErros() async {
    final mensageiro = ScaffoldMessenger.of(context);
    mensageiro.showSnackBar(const SnackBar(content: Text('Baixando...')));
    try {
      final r = await ref
          .read(dioProvider)
          .post<List<int>>(
            '$_caminho/relatorio-erros',
            data: _formulario({'configuracao': _configuracao()}),
            options: Options(responseType: ResponseType.bytes),
          );
      final pasta = await getTemporaryDirectory();
      final arquivo = File(p.join(pasta.path, 'erros-importacao.xlsx'));
      await arquivo.writeAsBytes(r.data!, flush: true);
      mensageiro.hideCurrentSnackBar();
      final aberto = await OpenFilex.open(arquivo.path);
      if (aberto.type != ResultType.done) {
        await SharePlus.instance.share(
          ShareParams(files: [XFile(arquivo.path)]),
        );
      }
    } catch (e) {
      mensageiro.hideCurrentSnackBar();
      mensageiro.showSnackBar(SnackBar(content: Text(mensagemErro(e))));
    }
  }

  // ------------------------------------------------------------- regras

  List<String> get _faltamCampos => [
    for (final c in _obrigatorios)
      if (!_campoDaColuna.containsValue(c)) c,
  ];

  int get _faltamCategorias => _dePara.values.where((v) => v == null).length;

  bool get _podeContinuar => switch (_passo) {
    0 => _bytes != null,
    1 => _faltamCampos.isEmpty,
    2 => _faltamCategorias == 0,
    _ => true,
  };

  void _continuar() {
    switch (_passo) {
      case 0:
        _lerColunas();
      case 1:
        _lerCategorias();
      case 2:
        setState(() => _passo = 3);
      default:
        _importar();
    }
  }

  void _escolherCampo(String coluna, String? campo) {
    setState(() {
      // Cada campo vem de uma coluna só.
      if (campo != null) {
        for (final c in _campoDaColuna.keys) {
          if (_campoDaColuna[c] == campo) _campoDaColuna[c] = null;
        }
      }
      _campoDaColuna[coluna] = campo;
    });
  }

  // ------------------------------------------------------------- tela

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final concluida = _bensImportados != null;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Fechar',
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Planilha do cliente'),
            Text(
              'Base de abertura · ${widget.nomeInventario}',
              style: tema.textTheme.bodySmall,
            ),
          ],
        ),
      ),
      body: concluida
          ? _Resultado(
              icone: Icons.check_circle,
              cor: corVerificada,
              titulo: 'Planilha importada',
              texto:
                  '$_bensImportados bens gravados na base de abertura. '
                  'A conciliação já compara com o que for achado nas salas.',
            )
          : _jaImportada
          ? const _Resultado(
              icone: Icons.lock_outline,
              cor: corMarca,
              titulo: 'A planilha já foi importada',
              texto:
                  'Este inventário já tem a base de abertura do cliente. '
                  'Ela fica congelada e não pode ser trocada.',
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                for (var i = 0; i < 4; i++) ...[
                  _LinhaPasso(
                    numero: i + 1,
                    titulo: const [
                      'Arquivo',
                      'Colunas',
                      'Categorias',
                      'Conferir e importar',
                    ][i],
                    resumo: _resumoDoPasso(i),
                    estado: i < _passo
                        ? _EstadoPasso.feito
                        : i == _passo
                        ? _EstadoPasso.atual
                        : _EstadoPasso.depois,
                    aoTocar: i < _passo && !_ocupado
                        ? () => setState(() => _passo = i)
                        : null,
                  ),
                  if (i == _passo) _conteudoDoPasso(i),
                ],
                if (_erro != null) ...[
                  const SizedBox(height: 12),
                  _CaixaErros(
                    mensagem: _erro!,
                    erros: _errosLinha,
                    aoBaixar: _errosLinha.isEmpty
                        ? null
                        : _baixarRelatorioErros,
                  ),
                ],
              ],
            ),
      bottomNavigationBar: concluida || _jaImportada
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: FilledButton(
                  onPressed: () => Navigator.maybePop(context),
                  child: const Text('Voltar'),
                ),
              ),
            )
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: FilledButton.icon(
                  onPressed: _podeContinuar && !_ocupado ? _continuar : null,
                  icon: _ocupado
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(_passo == 3 ? Icons.upload : Icons.arrow_forward),
                  label: Text(_passo == 3 ? 'Importar' : 'Continuar'),
                ),
              ),
            ),
    );
  }

  String _resumoDoPasso(int i) {
    switch (i) {
      case 0:
        if (_nomeArquivo == null) return 'Escolha a planilha (.xlsx)';
        return '$_nomeArquivo · ${_tamanho(_bytes!.length)}';
      case 1:
        if (_passo < 1) return 'Qual coluna é cada informação';
        final usadas = _campoDaColuna.values.whereType<String>().length;
        return _passo == 1
            ? 'Confira o que o app entendeu'
            : '$usadas colunas usadas';
      case 2:
        if (_passo < 2) return 'Texto do cliente → categoria do app';
        return _passo == 2
            ? '${_textos.length} textos para ligar'
            : '${_textos.length} textos ligados';
      default:
        return 'Nada é gravado se houver erro';
    }
  }

  Widget _conteudoDoPasso(int i) => Padding(
    padding: const EdgeInsets.only(left: 36, bottom: 8),
    child: switch (i) {
      0 => _passoArquivo(),
      1 => _passoColunas(),
      2 => _passoCategorias(),
      _ => _passoConferir(),
    },
  );

  Widget _passoArquivo() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Text(
        'Use a planilha do imobilizado que o cliente mandou, em Excel '
        '(.xlsx). A primeira linha precisa ter os nomes das colunas.',
      ),
      const SizedBox(height: 10),
      OutlinedButton.icon(
        onPressed: _ocupado ? null : _escolherArquivo,
        icon: const Icon(Icons.attach_file),
        label: Text(_bytes == null ? 'Escolher planilha' : 'Trocar planilha'),
      ),
    ],
  );

  Widget _passoColunas() {
    final faltam = _faltamCampos;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (faltam.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Faixa(
              texto:
                  'Escolha a coluna de: ${faltam.map((c) => _campos[c]).join(', ')}.',
              icone: Icons.info_outline,
              cor: corAndamento,
              fundo: const Color(0xFFFFF4E0),
            ),
          ),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Column(
              children: [
                for (final coluna in _cabecalhos)
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          coluna,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontFamily: 'monospace'),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6),
                        child: Icon(Icons.arrow_forward, size: 16),
                      ),
                      Expanded(
                        child: DropdownButton<String?>(
                          isExpanded: true,
                          underline: const SizedBox(),
                          value: _campoDaColuna[coluna],
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text(
                                'Não usar',
                                style: TextStyle(color: Colors.black45),
                              ),
                            ),
                            for (final e in _campos.entries)
                              DropdownMenuItem(
                                value: e.key,
                                child: Text(
                                  e.value,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                          onChanged: (v) => _escolherCampo(coluna, v),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
        if (!_campoDaColuna.containsValue('categoria'))
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Text(
              'Sem coluna de categoria, o app usa a descrição para achar a '
              'categoria no próximo passo.',
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ),
      ],
    );
  }

  Widget _passoCategorias() {
    final categorias = ref.watch(categoriasProvider);
    return ConteudoAssincrono(
      valor: categorias,
      aoRepetir: () => ref.invalidate(categoriasProvider),
      construir: (lista) {
        if (_textos.isEmpty) {
          return const Text('A planilha não tem textos de categoria.');
        }
        final faltam = _faltamCategorias;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (faltam > 0)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Faixa(
                  texto: faltam == 1
                      ? 'Falta escolher 1 categoria.'
                      : 'Falta escolher $faltam categorias.',
                  icone: Icons.info_outline,
                  cor: corAndamento,
                  fundo: const Color(0xFFFFF4E0),
                ),
              ),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                child: Column(
                  children: [
                    for (final texto in _textos)
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '"$texto"',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6),
                            child: Icon(Icons.arrow_forward, size: 16),
                          ),
                          Expanded(
                            child: DropdownButton<String>(
                              isExpanded: true,
                              underline: const SizedBox(),
                              hint: const Text(
                                'Escolher',
                                style: TextStyle(color: corAtencao),
                              ),
                              value: lista.any((c) => c.nome == _dePara[texto])
                                  ? _dePara[texto]
                                  : null,
                              items: [
                                for (final c in lista)
                                  DropdownMenuItem(
                                    value: c.nome,
                                    child: Text(
                                      rotuloCategoria(c.nome),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                              ],
                              onChanged: (v) =>
                                  setState(() => _dePara[texto] = v),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _passoConferir() {
    final usadas = {
      for (final e in _campoDaColuna.entries)
        if (e.value != null) e.value!: e.key,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _LinhaResumo('Arquivo', _nomeArquivo ?? ''),
                for (final c in _campos.keys)
                  if (usadas[c] != null) _LinhaResumo(_campos[c]!, usadas[c]!),
                _LinhaResumo('Categorias', '${_textos.length} textos ligados'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Faixa(
          texto:
              'Nada é gravado se houver erro. Depois de importada, a '
              'planilha fica congelada e não pode ser trocada.',
          icone: Icons.lock_outline,
          cor: corMarca,
          fundo: Color(0xFFE6EEF6),
        ),
      ],
    );
  }
}

String _tamanho(int bytes) {
  if (bytes < 1024) return '$bytes bytes';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).round()} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}

enum _EstadoPasso { feito, atual, depois }

class _LinhaPasso extends StatelessWidget {
  const _LinhaPasso({
    required this.numero,
    required this.titulo,
    required this.resumo,
    required this.estado,
    this.aoTocar,
  });

  final int numero;
  final String titulo;
  final String resumo;
  final _EstadoPasso estado;
  final VoidCallback? aoTocar;

  @override
  Widget build(BuildContext context) {
    final bolinha = switch (estado) {
      _EstadoPasso.feito => const CircleAvatar(
        radius: 12,
        backgroundColor: corVerificada,
        child: Icon(Icons.check, size: 14, color: Colors.white),
      ),
      _EstadoPasso.atual => CircleAvatar(
        radius: 12,
        backgroundColor: corMarca,
        child: Text(
          '$numero',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
      _EstadoPasso.depois => const CircleAvatar(
        radius: 12,
        backgroundColor: corBorda,
        child: SizedBox(),
      ),
    };
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: bolinha,
      minLeadingWidth: 24,
      title: Text(
        '$numero. $titulo',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: estado == _EstadoPasso.depois ? Colors.black45 : null,
        ),
      ),
      subtitle: Text(resumo),
      trailing: aoTocar == null ? null : const Icon(Icons.edit, size: 18),
      onTap: aoTocar,
    );
  }
}

class _LinhaResumo extends StatelessWidget {
  const _LinhaResumo(this.rotulo, this.valor);

  final String rotulo;
  final String valor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(rotulo, style: const TextStyle(color: Colors.black54)),
          ),
          Expanded(
            child: Text(
              valor,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _CaixaErros extends StatefulWidget {
  const _CaixaErros({
    required this.mensagem,
    required this.erros,
    this.aoBaixar,
  });

  final String mensagem;
  final List<_ErroLinha> erros;
  final VoidCallback? aoBaixar;

  @override
  State<_CaixaErros> createState() => _CaixaErrosState();
}

class _CaixaErrosState extends State<_CaixaErros> {
  bool _todos = false;

  @override
  Widget build(BuildContext context) {
    final erros = widget.erros;
    final visiveis = _todos ? erros : erros.take(20).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Faixa(
          texto: erros.isEmpty
              ? widget.mensagem
              : '${_maiuscula(widget.mensagem)}: ${erros.length} '
                    '${erros.length == 1 ? 'erro' : 'erros'}. Nada foi gravado.',
          icone: Icons.error_outline,
          cor: corAtencao,
          fundo: const Color(0xFFFDECEC),
        ),
        if (erros.isNotEmpty) ...[
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                for (final e in visiveis)
                  ListTile(
                    dense: true,
                    leading: const Icon(
                      Icons.close,
                      color: corAtencao,
                      size: 18,
                    ),
                    title: Text(e.mensagem),
                    subtitle: Text(
                      [
                        if (e.linha != null) 'Linha ${e.linha}',
                        if (e.campo.isNotEmpty) _campos[e.campo] ?? e.campo,
                        if (e.valor != null && e.valor!.isNotEmpty)
                          '"${e.valor}"',
                      ].join(' · '),
                    ),
                  ),
                if (erros.length > visiveis.length)
                  TextButton(
                    onPressed: () => setState(() => _todos = true),
                    child: Text('Ver todos os ${erros.length}'),
                  ),
              ],
            ),
          ),
        ],
        if (widget.aoBaixar != null) ...[
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: widget.aoBaixar,
            icon: const Icon(Icons.file_download_outlined),
            label: const Text('Baixar relatório de erros'),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Text(
              'Mande o relatório ao cliente para corrigir a planilha.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ),
        ],
      ],
    );
  }
}

String _maiuscula(String texto) =>
    texto.isEmpty ? texto : texto[0].toUpperCase() + texto.substring(1);

/// Tela final (deu certo ou já tinha base).
class _Resultado extends StatelessWidget {
  const _Resultado({
    required this.icone,
    required this.cor,
    required this.titulo,
    required this.texto,
  });

  final IconData icone;
  final Color cor;
  final String titulo;
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icone, size: 64, color: cor),
            const SizedBox(height: 16),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(texto, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

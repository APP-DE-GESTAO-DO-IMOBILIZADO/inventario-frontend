import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:uuid/uuid.dart';

import '../api/cliente_api.dart';
import '../api/conversoes.dart';
import '../api/erros.dart';
import '../app/tema.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import '../inventarios/dados.dart';
import 'foto_do_bem.dart';
import 'pecas_sala.dart';

/// Estado de conservação do bem, como aparece na tela.
const rotulosEstado = <String, String>{
  'bom': 'Bom',
  'regular': 'Regular',
  'ruim': 'Ruim',
  'inservivel': 'Inservível',
};

/// Abre a folha de um bem novo na sala, já com a categoria se ela vier.
/// Devolve verdadeiro quando pelo menos um bem foi gravado ("Salvar e mais
/// um" grava vários sem fechar a folha).
Future<bool> adicionarBem(
  BuildContext context,
  ChaveSala chave, {
  String? categoria,
}) async {
  var gravou = false;
  await _abrirFolha(
    context,
    _FormBem(
      inventarioId: chave.inventarioId,
      salaId: chave.salaId,
      categoriaInicial: categoria,
      aoGravar: () => gravou = true,
    ),
  );
  return gravou;
}

/// Um bem já registrado, para corrigir.
typedef BemExistente = ({
  String id,
  String salaId,
  String? fotoId,
  String categoria,
  String? codigo,
  String? estado,
  String? descricao,
});

/// Corrige um bem (admin e gestor): categoria, plaqueta, estado, descrição e
/// foto. Devolve verdadeiro quando salvou.
Future<bool> editarBem(
  BuildContext context, {
  required String inventarioId,
  required BemExistente bem,
}) async {
  var gravou = false;
  await _abrirFolha(
    context,
    _FormBem(
      inventarioId: inventarioId,
      salaId: bem.salaId,
      existente: bem,
      aoGravar: () => gravou = true,
    ),
  );
  return gravou;
}

Future<void> _abrirFolha(BuildContext context, Widget conteudo) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => conteudo,
  );
}

/// Nome do bem na lista: a descrição, ou a categoria quando não há.
String tituloDoBem(LeituraSaida bem) => (bem.descricao ?? '').isNotEmpty
    ? bem.descricao!
    : rotuloCategoria(bem.categoria);

/// "Monitor · Plaqueta 004512 · Bom".
String detalheDoBem(LeituraSaida bem) => [
  rotuloCategoria(bem.categoria),
  bem.codigo == null ? 'Sem plaqueta' : 'Plaqueta ${bem.codigo}',
  if (bem.estado != null) rotulosEstado[bem.estado] ?? bem.estado!,
].join(' · ');

/// Os bens registrados um a um na sala (cada bem é uma leitura no backend,
/// com ou sem plaqueta). Quem pode adicionar vê "+ Adicionar"; só admin e
/// gestor corrigem (tocando no bem) e removem (lixeira).
class BensRegistrados extends ConsumerWidget {
  const BensRegistrados({
    super.key,
    required this.chave,
    required this.estado,
    required this.podeAdicionar,
    required this.editaBens,
  });

  final ChaveSala chave;
  final EstadoSala estado;
  final bool podeAdicionar;
  final bool editaBens;

  Future<void> _adicionar(BuildContext context, WidgetRef ref) async {
    if (await adicionarBem(context, chave)) {
      ref.invalidate(estadoSalaProvider(chave));
    }
  }

  Future<void> _editar(
    BuildContext context,
    WidgetRef ref,
    LeituraSaida bem,
  ) async {
    final ok = await editarBem(
      context,
      inventarioId: chave.inventarioId,
      bem: (
        id: bem.id,
        salaId: chave.salaId,
        fotoId: bem.fotoId,
        categoria: bem.categoria,
        codigo: bem.codigo,
        estado: bem.estado,
        descricao: bem.descricao,
      ),
    );
    if (ok) ref.invalidate(estadoSalaProvider(chave));
  }

  Future<void> _remover(
    BuildContext context,
    WidgetRef ref,
    LeituraSaida bem,
  ) async {
    final motivo = await showDialog<String>(
      context: context,
      builder: (_) => _DialogoRemover(nome: tituloDoBem(bem)),
    );
    if (motivo == null || !context.mounted) return;
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getCampoApi()
          .cancelarLeituraV1InventariosInventarioIdLeiturasLeituraIdCancelarPost(
            inventarioId: chave.inventarioId,
            leituraId: bem.id,
            cancelarLeitura: CancelarLeitura((b) => b..motivo = motivo),
          ),
      sucesso: 'Bem removido.',
    );
    ref.invalidate(estadoSalaProvider(chave));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bens = estado.leituras.toList()
      ..sort((a, b) => b.registradoEm.compareTo(a.registradoEm));
    if (bens.isEmpty) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(8, 28, 8, 8),
        child: Column(
          children: [
            const IconeRedondo(icone: Icons.videocam_outlined),
            const SizedBox(height: 12),
            Text(
              estado.fechada
                  ? 'Nenhum bem registrado'
                  : 'Sala ainda não verificada',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              estado.fechada
                  ? 'A sala foi fechada sem bens.'
                  : 'Filme a sala girando devagar. A IA sugere os bens e você '
                        'confere.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (podeAdicionar) ...[
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: () => _adicionar(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Adicionar bem sem filmar'),
              ),
            ],
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TituloSecao(
          bens.length == 1
              ? '1 bem registrado'
              : '${bens.length} bens registrados',
          direita: podeAdicionar
              ? TextButton.icon(
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                  ),
                  onPressed: () => _adicionar(context, ref),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Adicionar'),
                )
              : null,
        ),
        Card(
          child: Column(
            children: [
              for (final (i, bem) in bens.indexed) ...[
                if (i > 0) const Divider(height: 1, indent: 72),
                ListTile(
                  leading: bem.fotoId != null
                      ? MiniaturaFoto(bem.fotoId!)
                      : IconeBem(semPlaqueta: bem.codigo == null),
                  title: Text(
                    tituloDoBem(bem),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(detalheDoBem(bem)),
                  onTap: editaBens ? () => _editar(context, ref, bem) : null,
                  trailing: editaBens
                      ? IconButton(
                          tooltip: 'Remover',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _remover(context, ref, bem),
                        )
                      : null,
                ),
              ],
            ],
          ),
        ),
        if (editaBens)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
            child: Text(
              'Toque num bem para corrigir.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
      ],
    );
  }
}

/// Pergunta o motivo da remoção, com motivos prontos. Devolve o texto.
class _DialogoRemover extends StatefulWidget {
  const _DialogoRemover({required this.nome});

  final String nome;

  @override
  State<_DialogoRemover> createState() => _DialogoRemoverState();
}

class _DialogoRemoverState extends State<_DialogoRemover> {
  static const _motivos = [
    'Lançado por engano',
    'Duplicado',
    'Bem de outra sala',
    'Outro',
  ];

  String _motivo = _motivos.first;
  final _outro = TextEditingController();
  String? _erro;

  @override
  void dispose() {
    _outro.dispose();
    super.dispose();
  }

  void _remover() {
    if (_motivo != 'Outro') {
      Navigator.pop(context, _motivo);
      return;
    }
    final texto = _outro.text.trim();
    if (texto.length < 3) {
      setState(() => _erro = 'Escreva o motivo');
      return;
    }
    Navigator.pop(context, texto);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Remover "${widget.nome}"?'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'O bem sai da sala. O motivo fica guardado no registro.',
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final m in _motivos)
                  ChoiceChip(
                    label: Text(m),
                    selected: _motivo == m,
                    onSelected: (_) => setState(() {
                      _motivo = m;
                      _erro = null;
                    }),
                  ),
              ],
            ),
            if (_motivo == 'Outro') ...[
              const SizedBox(height: 12),
              TextField(
                controller: _outro,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: 'Motivo',
                  errorText: _erro,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: corAtencao,
            foregroundColor: Colors.white,
          ),
          onPressed: _remover,
          child: const Text('Remover'),
        ),
      ],
    );
  }
}

class _FormBem extends ConsumerStatefulWidget {
  const _FormBem({
    required this.inventarioId,
    required this.aoGravar,
    this.salaId,
    this.categoriaInicial,
    this.existente,
  });

  final String inventarioId;

  /// Chamado a cada bem gravado (a folha pode gravar vários).
  final VoidCallback aoGravar;

  /// Sala do bem (onde a foto é guardada).
  final String? salaId;
  final String? categoriaInicial;

  /// Com ele, o formulário corrige este bem em vez de criar outro.
  final BemExistente? existente;

  @override
  ConsumerState<_FormBem> createState() => _FormBemState();
}

class _FormBemState extends ConsumerState<_FormBem> {
  final _form = GlobalKey<FormState>();
  late final _descricao = TextEditingController(
    text: widget.existente?.descricao ?? '',
  );
  late final _plaqueta = TextEditingController(
    text: widget.existente?.codigo ?? '',
  );
  late String? _categoria =
      widget.existente?.categoria ?? widget.categoriaInicial;
  late String? _estado = widget.existente?.estado;
  late String? _fotoId = widget.existente?.fotoId;
  bool _enviandoFoto = false;
  bool _salvando = false;
  bool _faltaCategoria = false;
  String? _erro;

  /// Recado depois de "Salvar e mais um".
  String? _feito;

  bool get _editando => widget.existente != null;

  @override
  void dispose() {
    _descricao.dispose();
    _plaqueta.dispose();
    super.dispose();
  }

  Future<void> _lerPlaqueta() async {
    final codigo = await Navigator.of(
      context,
    ).push<String>(MaterialPageRoute(builder: (_) => const _TelaLerPlaqueta()));
    if (codigo != null) setState(() => _plaqueta.text = codigo);
  }

  Future<void> _tirarFoto() async {
    setState(() {
      _enviandoFoto = true;
      _erro = null;
    });
    try {
      final id = await tirarFotoDoBem(
        ref,
        inventarioId: widget.inventarioId,
        salaId: widget.salaId!,
      );
      if (id != null && mounted) setState(() => _fotoId = id);
    } catch (e) {
      if (mounted) setState(() => _erro = mensagemErro(e));
    } finally {
      if (mounted) setState(() => _enviandoFoto = false);
    }
  }

  Future<void> _salvarEdicao(BemExistente bem) async {
    final plaqueta = _plaqueta.text.trim();
    final descricao = _descricao.text.trim();
    final alteracao = LeituraAlteracao((a) {
      if (_categoria != bem.categoria) {
        a.categoria = enumDoTexto<LeituraAlteracaoCategoriaEnum>(_categoria!);
      }
      // Vazio tira a plaqueta: o bem passa a ser sem plaqueta.
      if (plaqueta != (bem.codigo ?? '')) a.codigo = plaqueta;
      if (_estado != null && _estado != bem.estado) {
        a.estado = enumDoTexto<LeituraAlteracaoEstadoEnum>(_estado!);
      }
      if (descricao != (bem.descricao ?? '')) a.descricao = descricao;
      if (_fotoId != null && _fotoId != bem.fotoId) a.fotoId = _fotoId;
    });
    await ref
        .read(clienteApiProvider)
        .getCampoApi()
        .alterarBemV1InventariosInventarioIdLeiturasLeituraIdPatch(
          inventarioId: widget.inventarioId,
          leituraId: bem.id,
          leituraAlteracao: alteracao,
        );
    widget.aoGravar();
    if (!mounted) return;
    avisar(context, 'Bem atualizado.');
    Navigator.pop(context);
  }

  /// Grava um bem novo. Devolve o recado de sucesso, ou null quando o
  /// servidor recusou (o motivo fica em [_erro]).
  Future<String?> _gravarNovo() async {
    final plaqueta = _plaqueta.text.trim();
    final descricao = _descricao.text.trim();
    final r = await ref
        .read(clienteApiProvider)
        .getCampoApi()
        .receberLeiturasV1InventariosInventarioIdLeiturasLotePost(
          inventarioId: widget.inventarioId,
          loteLeituras: LoteLeituras(
            (b) => b.leituras.add(
              LeituraEntrada((l) {
                l
                  ..id = const Uuid().v4()
                  ..salaId = widget.salaId
                  ..categoria = enumDoTexto<LeituraEntradaCategoriaEnum>(
                    _categoria!,
                  )
                  ..registradoEm = DateTime.now().toUtc();
                if (plaqueta.isNotEmpty) l.codigo = plaqueta;
                if (descricao.isNotEmpty) l.descricao = descricao;
                if (_fotoId != null) l.fotoId = _fotoId;
                if (_estado != null) {
                  l.estado = enumDoTexto<LeituraEntradaEstadoEnum>(_estado!);
                }
              }),
            ),
          ),
        );
    final resultado = r.data!.single;
    switch (resultado.situacao) {
      case ResultadoLeituraSituacaoEnum.aceita:
      case ResultadoLeituraSituacaoEnum.jaRecebida:
        widget.aoGravar();
        return 'Bem adicionado.';
      case ResultadoLeituraSituacaoEnum.conflito:
        // Foi gravado, mas a mesma plaqueta está em outra sala.
        widget.aoGravar();
        return 'Bem adicionado. Atenção: ${resultado.mensagem ?? 'plaqueta '
                'já lida em outra sala'}.';
      case ResultadoLeituraSituacaoEnum.duplicada:
        _erro = 'Esta plaqueta já está nesta sala.';
      case ResultadoLeituraSituacaoEnum.salaFechada:
        _erro = 'A sala já foi fechada.';
      default:
        _erro = resultado.mensagem ?? 'O servidor recusou o bem.';
    }
    return null;
  }

  Future<void> _salvar({bool maisUm = false}) async {
    setState(() => _faltaCategoria = _categoria == null);
    final valido = _form.currentState!.validate();
    if (_categoria == null || !valido) return;
    setState(() {
      _salvando = true;
      _erro = null;
      _feito = null;
    });
    try {
      final existente = widget.existente;
      if (existente != null) {
        await _salvarEdicao(existente);
        return;
      }
      final recado = await _gravarNovo();
      if (!mounted) return;
      if (recado == null) {
        setState(() {});
        return;
      }
      if (!maisUm) {
        avisar(context, recado);
        Navigator.pop(context);
        return;
      }
      // Limpa para o próximo bem; a categoria fica (costuma se repetir).
      setState(() {
        _feito = '$recado Pode cadastrar o próximo.';
        _descricao.clear();
        _plaqueta.clear();
        _fotoId = null;
        _estado = null;
      });
    } catch (e) {
      if (mounted) setState(() => _erro = mensagemErro(e));
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  Widget _botaoFoto() {
    final semSala = widget.salaId == null;
    final icone = _enviandoFoto
        ? const SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : const Icon(Icons.photo_camera_outlined);
    final texto = Text(
      _enviandoFoto
          ? 'Enviando foto...'
          : (_fotoId == null ? 'Tirar foto' : 'Trocar foto'),
    );
    final aoTocar = _enviandoFoto || semSala ? null : _tirarFoto;
    if (_editando) {
      return TextButton.icon(onPressed: aoTocar, icon: icone, label: texto);
    }
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(minimumSize: const Size(0, 40)),
      onPressed: aoTocar,
      icon: icone,
      label: texto,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final categorias = ref.watch(categoriasProvider).value ?? const [];
    final opcoesEstado = <(String?, String)>[
      // Estado já informado pode mudar, mas não voltar a vazio.
      if (widget.existente?.estado == null) (null, 'Não informar'),
      for (final e in rotulosEstado.entries) (e.key, e.value),
    ];
    final ocupado = _salvando || _enviandoFoto;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Form(
          key: _form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _editando ? 'Editar bem' : 'Adicionar bem',
                style: tema.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (_editando) ...[
                const SizedBox(height: 12),
                _FotoGrande(fotoId: _fotoId),
                Align(alignment: Alignment.centerLeft, child: _botaoFoto()),
              ],
              const TituloSecao('Categoria'),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final c in categorias)
                    ChoiceChip(
                      label: Text(rotuloCategoria(c.nome)),
                      selected: _categoria == c.nome,
                      onSelected: (_) => setState(() {
                        _categoria = c.nome;
                        _faltaCategoria = false;
                      }),
                    ),
                ],
              ),
              if (_faltaCategoria)
                Padding(
                  padding: const EdgeInsets.only(top: 6, left: 4),
                  child: Text(
                    'Escolha a categoria',
                    style: TextStyle(
                      color: tema.colorScheme.error,
                      fontSize: 12,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descricao,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Descrição',
                  helperText: 'Ex.: cadeira giratória preta',
                ),
                validator: (v) =>
                    _categoria == 'outros' && (v ?? '').trim().isEmpty
                    ? 'Em "Outros", descreva o bem'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _plaqueta,
                decoration: InputDecoration(
                  labelText: 'Plaqueta (opcional)',
                  helperText: 'Vazio = bem sem plaqueta',
                  suffixIcon: IconButton(
                    tooltip: 'Ler com a câmera',
                    color: corMarca,
                    icon: const Icon(Icons.qr_code_scanner),
                    onPressed: _lerPlaqueta,
                  ),
                ),
              ),
              if (!_editando) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (_fotoId != null) ...[
                      MiniaturaFoto(_fotoId!, tamanho: 56),
                      const SizedBox(width: 12),
                    ],
                    _botaoFoto(),
                  ],
                ),
              ],
              const TituloSecao('Estado'),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final (valor, rotulo) in opcoesEstado)
                    ChoiceChip(
                      label: Text(rotulo),
                      selected: _estado == valor,
                      onSelected: (_) => setState(() => _estado = valor),
                    ),
                ],
              ),
              if (_erro != null) ...[
                const SizedBox(height: 12),
                Text(_erro!, style: TextStyle(color: tema.colorScheme.error)),
              ],
              if (_feito != null) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.check_circle, color: corVerificada),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _feito!,
                        style: const TextStyle(color: corVerificada),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 20),
              if (_editando)
                FilledButton(
                  onPressed: ocupado ? null : _salvar,
                  child: Text(_salvando ? 'Salvando...' : 'Salvar'),
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: ocupado ? null : () => _salvar(maisUm: true),
                        child: const Text('Salvar e mais um'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        onPressed: ocupado ? null : _salvar,
                        child: Text(_salvando ? 'Salvando...' : 'Adicionar'),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Foto do bem em tamanho grande, no alto da folha de edição.
class _FotoGrande extends ConsumerWidget {
  const _FotoGrande({required this.fotoId});

  final String? fotoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = fotoId;
    const vazio = ColoredBox(
      color: Color(0xFFE8EDF2),
      child: Center(
        child: Icon(Icons.photo_outlined, size: 40, color: Color(0xFF8A94A0)),
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 160,
        child: id == null
            ? vazio
            : ref
                  .watch(fotoProvider(id))
                  .when(
                    data: (bytes) => Image.memory(bytes, fit: BoxFit.cover),
                    loading: () => const ColoredBox(color: Color(0xFFE8EDF2)),
                    error: (_, _) => vazio,
                  ),
      ),
    );
  }
}

/// Câmera para ler o código de barras ou QR da plaqueta. Devolve o texto lido.
class _TelaLerPlaqueta extends StatefulWidget {
  const _TelaLerPlaqueta();

  @override
  State<_TelaLerPlaqueta> createState() => _TelaLerPlaquetaState();
}

class _TelaLerPlaquetaState extends State<_TelaLerPlaqueta> {
  bool _lido = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        leading: IconButton(
          tooltip: 'Fechar',
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Ler plaqueta',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            onDetect: (captura) {
              if (_lido) return;
              final codigo = captura.barcodes
                  .map((b) => b.rawValue?.trim() ?? '')
                  .where((t) => t.isNotEmpty)
                  .firstOrNull;
              if (codigo == null) return;
              _lido = true;
              Navigator.pop(context, codigo);
            },
          ),
          // Moldura branca com a linha vermelha de leitura.
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 270,
                  height: 170,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 3),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    height: 2,
                    margin: const EdgeInsets.symmetric(horizontal: 14),
                    color: const Color(0xFFFF5252),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Aponte para a plaqueta',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    shadows: [Shadow(blurRadius: 4)],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

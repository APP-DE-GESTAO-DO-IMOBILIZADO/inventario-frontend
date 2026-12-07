import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../api/erros.dart';

/// Admin e gestor fazem os cadastros; inventariante e fiscal não.
bool fazGestao(Perfil? perfil) =>
    perfil == Perfil.admin || perfil == Perfil.gestor;

final usuariosProvider = FutureProvider.autoDispose<List<UsuarioSaida>>((
  ref,
) async {
  final r = await ref
      .watch(clienteApiProvider)
      .getUsuriosApi()
      .listarUsuariosV1UsuariosGet();
  return r.data!.toList();
});

final unidadesProvider = FutureProvider.autoDispose
    .family<List<UnidadeSaida>, String>((ref, empresaId) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getCadastroApi()
          .listarUnidadesV1EmpresasEmpresaIdUnidadesGet(empresaId: empresaId);
      return r.data!.toList();
    });

final salasDaEmpresaProvider = FutureProvider.autoDispose
    .family<List<SalaSaida>, String>((ref, empresaId) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getCadastroApi()
          .listarSalasV1EmpresasEmpresaIdSalasGet(empresaId: empresaId);
      return r.data!.toList();
    });

/// Roda uma chamada à API e mostra o erro na tela se ela falhar.
/// Devolve verdadeiro quando deu certo.
Future<bool> tentar(
  BuildContext context,
  Future<void> Function() acao, {
  String? sucesso,
}) async {
  final mensageiro = ScaffoldMessenger.of(context);
  try {
    await acao();
    if (sucesso != null) {
      mensageiro.showSnackBar(SnackBar(content: Text(sucesso)));
    }
    return true;
  } catch (e) {
    mensageiro.showSnackBar(SnackBar(content: Text(mensagemErro(e))));
    return false;
  }
}

/// Um campo de texto de um diálogo de cadastro.
class CampoTexto {
  const CampoTexto(
    this.chave,
    this.rotulo, {
    this.inicial = '',
    this.ajuda,
    this.opcional = false,
    this.teclado,
    this.validar,
  });

  final String chave;
  final String rotulo;
  final String inicial;
  final String? ajuda;
  final bool opcional;
  final TextInputType? teclado;

  /// Devolve a mensagem de erro, ou null se o texto serve.
  final String? Function(String texto)? validar;
}

/// Código de unidade e de sala: letras, números, ponto, traço, barra e sublinhado.
String? validarCodigo(String texto) =>
    RegExp(r'^[A-Za-z0-9][A-Za-z0-9._/-]*$').hasMatch(texto)
    ? null
    : 'Use só letras, números, ponto, traço ou barra, sem espaço';

/// Diálogo com um ou mais campos de texto. Devolve os valores (sem espaços nas
/// pontas) por chave, ou null se a pessoa cancelou.
Future<Map<String, String>?> pedirCampos(
  BuildContext context, {
  required String titulo,
  required List<CampoTexto> campos,
  String confirmar = 'Salvar',
}) {
  return showDialog<Map<String, String>>(
    context: context,
    builder: (_) =>
        _DialogoCampos(titulo: titulo, campos: campos, confirmar: confirmar),
  );
}

class _DialogoCampos extends StatefulWidget {
  const _DialogoCampos({
    required this.titulo,
    required this.campos,
    required this.confirmar,
  });

  final String titulo;
  final List<CampoTexto> campos;
  final String confirmar;

  @override
  State<_DialogoCampos> createState() => _DialogoCamposState();
}

class _DialogoCamposState extends State<_DialogoCampos> {
  final _form = GlobalKey<FormState>();
  late final _controles = {
    for (final c in widget.campos)
      c.chave: TextEditingController(text: c.inicial),
  };

  @override
  void dispose() {
    for (final c in _controles.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _salvar() {
    if (!_form.currentState!.validate()) return;
    Navigator.pop(context, {
      for (final e in _controles.entries) e.key: e.value.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.titulo),
      content: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (i, c) in widget.campos.indexed)
                Padding(
                  padding: EdgeInsets.only(top: i == 0 ? 4 : 16),
                  child: TextFormField(
                    controller: _controles[c.chave],
                    autofocus: i == 0,
                    keyboardType: c.teclado,
                    decoration: InputDecoration(
                      labelText: c.opcional
                          ? '${c.rotulo} (opcional)'
                          : c.rotulo,
                      helperText: c.ajuda,
                      helperMaxLines: 2,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (v) {
                      final texto = (v ?? '').trim();
                      if (texto.isEmpty) {
                        return c.opcional ? null : 'Preencha este campo';
                      }
                      return c.validar?.call(texto);
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(onPressed: _salvar, child: Text(widget.confirmar)),
      ],
    );
  }
}

/// Pergunta de sim ou não antes de uma ação que afeta outra pessoa.
Future<bool> confirmar(
  BuildContext context, {
  required String titulo,
  required String texto,
  required String acao,
  String negar = 'Cancelar',
}) async {
  final resposta = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(titulo),
      content: Text(texto),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(negar),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(acao),
        ),
      ],
    ),
  );
  return resposta ?? false;
}

/// Etiqueta pequena ao lado de um item da lista ("Desativado", "Senha provisória").
class Etiqueta extends StatelessWidget {
  const Etiqueta(this.texto, {super.key, this.alerta = false});

  final String texto;
  final bool alerta;

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: alerta ? cores.errorContainer : cores.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        texto,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: alerta ? cores.onErrorContainer : cores.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Como a sala é usada. "diario": deve ser conferida todo dia (dia sem
/// verificação fica vermelho no calendário). "eventual": de tempos em tempos.
const rotulosUso = <String, String>{
  'diario': 'Uso diário',
  'eventual': 'Uso eventual',
};

const _ajudaUso = <String, String>{
  'diario': 'Conferida todo dia. Dia sem verificação aparece em vermelho.',
  'eventual': 'Conferida de tempos em tempos. Dia sem verificação não conta.',
};

/// Dados de uma sala nova. [codigo] só vem quando foi pedido.
typedef SalaPedida = ({String? codigo, String nome, String uso});

/// Diálogo de sala nova: nome, tipo de uso e, se [comCodigo], o código.
Future<SalaPedida?> pedirSala(
  BuildContext context, {
  required String titulo,
  bool comCodigo = false,
}) {
  return showDialog<SalaPedida>(
    context: context,
    builder: (_) => _DialogoSala(titulo: titulo, comCodigo: comCodigo),
  );
}

class _DialogoSala extends StatefulWidget {
  const _DialogoSala({required this.titulo, required this.comCodigo});

  final String titulo;
  final bool comCodigo;

  @override
  State<_DialogoSala> createState() => _DialogoSalaState();
}

class _DialogoSalaState extends State<_DialogoSala> {
  final _form = GlobalKey<FormState>();
  final _codigo = TextEditingController();
  final _nome = TextEditingController();
  String _uso = 'diario';

  @override
  void dispose() {
    _codigo.dispose();
    _nome.dispose();
    super.dispose();
  }

  void _salvar() {
    if (!_form.currentState!.validate()) return;
    Navigator.pop(context, (
      codigo: widget.comCodigo ? _codigo.text.trim() : null,
      nome: _nome.text.trim(),
      uso: _uso,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return AlertDialog(
      title: Text(widget.titulo),
      content: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 4),
              if (widget.comCodigo) ...[
                TextFormField(
                  controller: _codigo,
                  decoration: const InputDecoration(
                    labelText: 'Código',
                    helperText: 'Como está na planilha do cliente. Ex.: S01',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    final t = (v ?? '').trim();
                    return t.isEmpty ? 'Preencha este campo' : validarCodigo(t);
                  },
                ),
                const SizedBox(height: 16),
              ],
              TextFormField(
                controller: _nome,
                autofocus: !widget.comCodigo,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Nome da sala',
                  helperText: 'Ex.: Sala de reunião 1',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Preencha este campo' : null,
              ),
              const SizedBox(height: 16),
              Text(
                'Com que frequência é usada?',
                style: tema.textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: [
                  for (final e in rotulosUso.entries)
                    ButtonSegment(value: e.key, label: Text(e.value)),
                ],
                selected: {_uso},
                onSelectionChanged: (s) => setState(() => _uso = s.single),
              ),
              const SizedBox(height: 6),
              Text(_ajudaUso[_uso]!, style: tema.textTheme.bodySmall),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(onPressed: _salvar, child: const Text('Criar')),
      ],
    );
  }
}

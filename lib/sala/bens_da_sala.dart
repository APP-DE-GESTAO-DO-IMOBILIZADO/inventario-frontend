import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:uuid/uuid.dart';

import '../api/cliente_api.dart';
import '../api/conversoes.dart';
import '../api/erros.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import '../inventarios/dados.dart';

const _estados = <String, String>{
  'bom': 'Bom',
  'regular': 'Regular',
  'ruim': 'Ruim',
  'inservivel': 'Inservível',
};

/// Abre o formulário de um bem novo na sala, já com a categoria se ela vier.
/// Devolve verdadeiro quando o bem foi gravado.
Future<bool> adicionarBem(
  BuildContext context,
  ChaveSala chave, {
  String? categoria,
}) async {
  final adicionou = await showDialog<bool>(
    context: context,
    builder: (_) => _FormBem(chave: chave, categoriaInicial: categoria),
  );
  return adicionou == true;
}

/// Os bens registrados um a um na sala: lista, "Adicionar bem" e remoção.
/// Cada bem é uma leitura no backend (com ou sem plaqueta).
class CartaoBens extends ConsumerWidget {
  const CartaoBens({super.key, required this.chave, required this.estado});

  final ChaveSala chave;
  final EstadoSala estado;

  Future<void> _adicionar(BuildContext context, WidgetRef ref) async {
    if (await adicionarBem(context, chave)) {
      ref.invalidate(estadoSalaProvider(chave));
    }
  }

  Future<void> _remover(
    BuildContext context,
    WidgetRef ref,
    LeituraSaida bem,
  ) async {
    final dados = await pedirCampos(
      context,
      titulo: 'Remover ${_titulo(bem)}',
      confirmar: 'Remover',
      campos: [
        CampoTexto(
          'motivo',
          'Motivo',
          ajuda: 'Fica guardado no registro. Ex.: lançado por engano',
          validar: (t) => t.length < 3 ? 'Escreva o motivo' : null,
        ),
      ],
    );
    if (dados == null || !context.mounted) return;
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getCampoApi()
          .cancelarLeituraV1InventariosInventarioIdLeiturasLeituraIdCancelarPost(
            inventarioId: chave.inventarioId,
            leituraId: bem.id,
            cancelarLeitura: CancelarLeitura(
              (b) => b..motivo = dados['motivo'],
            ),
          ),
      sucesso: 'Bem removido.',
    );
    ref.invalidate(estadoSalaProvider(chave));
  }

  static String _titulo(LeituraSaida bem) => (bem.descricao ?? '').isNotEmpty
      ? bem.descricao!
      : rotuloCategoria(bem.categoria);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final bens = estado.leituras.toList()
      ..sort((a, b) => b.registradoEm.compareTo(a.registradoEm));
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Bens da sala', style: tema.textTheme.titleMedium),
            Text(
              bens.isEmpty
                  ? 'Nenhum bem registrado ainda.'
                  : '${bens.length} bem(ns) registrado(s)',
              style: tema.textTheme.bodySmall,
            ),
            for (final bem in bens)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  bem.codigo == null
                      ? Icons.label_off_outlined
                      : Icons.qr_code_2,
                ),
                title: Text(_titulo(bem)),
                subtitle: Text(
                  [
                    rotuloCategoria(bem.categoria),
                    bem.codigo == null
                        ? 'Sem plaqueta'
                        : 'Plaqueta ${bem.codigo}',
                    if (bem.estado != null) _estados[bem.estado] ?? bem.estado!,
                  ].join(' · '),
                ),
                trailing: estado.fechada
                    ? null
                    : IconButton(
                        tooltip: 'Remover',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _remover(context, ref, bem),
                      ),
              ),
            if (!estado.fechada)
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 8),
                child: FilledButton.icon(
                  onPressed: () => _adicionar(context, ref),
                  icon: const Icon(Icons.add),
                  label: const Text('Adicionar bem'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _FormBem extends ConsumerStatefulWidget {
  const _FormBem({required this.chave, this.categoriaInicial});

  final ChaveSala chave;
  final String? categoriaInicial;

  @override
  ConsumerState<_FormBem> createState() => _FormBemState();
}

class _FormBemState extends ConsumerState<_FormBem> {
  final _form = GlobalKey<FormState>();
  final _descricao = TextEditingController();
  final _plaqueta = TextEditingController();
  late String? _categoria = widget.categoriaInicial;
  String? _estado;
  bool _salvando = false;
  String? _erro;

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

  Future<void> _salvar() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _salvando = true;
      _erro = null;
    });
    final plaqueta = _plaqueta.text.trim();
    final descricao = _descricao.text.trim();
    try {
      final r = await ref
          .read(clienteApiProvider)
          .getCampoApi()
          .receberLeiturasV1InventariosInventarioIdLeiturasLotePost(
            inventarioId: widget.chave.inventarioId,
            loteLeituras: LoteLeituras(
              (b) => b.leituras.add(
                LeituraEntrada((l) {
                  l
                    ..id = const Uuid().v4()
                    ..salaId = widget.chave.salaId
                    ..categoria = enumDoTexto<LeituraEntradaCategoriaEnum>(
                      _categoria!,
                    )
                    ..registradoEm = DateTime.now().toUtc();
                  if (plaqueta.isNotEmpty) l.codigo = plaqueta;
                  if (descricao.isNotEmpty) l.descricao = descricao;
                  if (_estado != null) {
                    l.estado = enumDoTexto<LeituraEntradaEstadoEnum>(_estado!);
                  }
                }),
              ),
            ),
          );
      final resultado = r.data!.single;
      if (!mounted) return;
      switch (resultado.situacao) {
        case ResultadoLeituraSituacaoEnum.aceita:
        case ResultadoLeituraSituacaoEnum.jaRecebida:
          avisar(context, 'Bem adicionado.');
          Navigator.pop(context, true);
        case ResultadoLeituraSituacaoEnum.conflito:
          // Foi gravado, mas a mesma plaqueta está em outra sala.
          avisar(
            context,
            'Bem adicionado. Atenção: ${resultado.mensagem ?? 'plaqueta '
                    'já lida em outra sala'}.',
          );
          Navigator.pop(context, true);
        case ResultadoLeituraSituacaoEnum.duplicada:
          setState(() => _erro = 'Esta plaqueta já está nesta sala.');
        case ResultadoLeituraSituacaoEnum.salaFechada:
          setState(() => _erro = 'A sala já foi fechada.');
        default:
          setState(
            () => _erro = resultado.mensagem ?? 'O servidor recusou o bem.',
          );
      }
    } catch (e) {
      if (mounted) setState(() => _erro = mensagemErro(e));
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categorias = ref.watch(categoriasProvider).value ?? const [];
    return AlertDialog(
      title: const Text('Adicionar bem'),
      content: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 4),
              DropdownButtonFormField<String>(
                initialValue: _categoria,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Categoria',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final c in categorias)
                    DropdownMenuItem(
                      value: c.nome,
                      child: Text(rotuloCategoria(c.nome)),
                    ),
                ],
                onChanged: (v) => setState(() => _categoria = v),
                validator: (v) => v == null ? 'Escolha a categoria' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descricao,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Descrição',
                  helperText: 'Ex.: cadeira giratória preta',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    _categoria == 'outros' && (v ?? '').trim().isEmpty
                    ? 'Em "Outros", descreva o bem'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _plaqueta,
                decoration: InputDecoration(
                  labelText: 'Plaqueta (opcional)',
                  helperText: 'Vazio = bem sem plaqueta',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    tooltip: 'Ler com a câmera',
                    icon: const Icon(Icons.qr_code_scanner),
                    onPressed: _lerPlaqueta,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String?>(
                initialValue: _estado,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Estado (opcional)',
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem(child: Text('Não informar')),
                  for (final e in _estados.entries)
                    DropdownMenuItem(value: e.key, child: Text(e.value)),
                ],
                onChanged: (v) => setState(() => _estado = v),
              ),
              if (_erro != null) ...[
                const SizedBox(height: 12),
                Text(
                  _erro!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _salvando ? null : () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _salvando ? null : _salvar,
          child: Text(_salvando ? 'Salvando...' : 'Adicionar'),
        ),
      ],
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
      appBar: AppBar(title: const Text('Ler plaqueta')),
      body: Stack(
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
          const Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Text('Aponte a câmera para o código da plaqueta.'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

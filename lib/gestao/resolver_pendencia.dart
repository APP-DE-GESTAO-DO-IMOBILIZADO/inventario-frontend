import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../api/erros.dart';
import '../app/rotas.dart';
import '../app/tema.dart';

/// Justificativas padronizadas que o servidor aceita (RF-17). O cliente gerado
/// não traz a lista; ela é a mesma de `JUSTIFICATIVAS` no backend.
const motivosJustificativa = <String, String>{
  'ia_contou_outra_sala':
      'IA contou bem visível de outra sala (porta, vidro, corredor)',
  'ia_contou_errado': 'Contagem da IA incorreta, conferida no local',
  'nao_patrimoniado': 'Item não patrimoniado pela política do cliente',
  'bem_de_terceiro': 'Bem de terceiro (locado ou comodato)',
  'bem_em_manutencao': 'Bem retirado para manutenção, com comprovante',
  'outro': 'Outro motivo (descrever)',
};

/// Nome curto do tipo de pendência, para os filtros e as linhas.
String tipoDaPendencia(String tipo) => switch (tipo) {
  'falta_registro' => 'Bem faltando',
  'contagem_abaixo' => 'Contagem abaixo',
  'leitura_duplicada' => 'Duplicada',
  'conflito_localizacao' => 'Plaqueta em 2 salas',
  _ => tipo.replaceAll('_', ' '),
};

/// Ícone e cor de cada tipo de pendência.
(IconData, Color) iconeDaPendencia(String tipo) => switch (tipo) {
  'falta_registro' => (Icons.warning_amber_rounded, corAtencao),
  'conflito_localizacao' => (Icons.swap_horiz, corAndamento),
  'leitura_duplicada' => (Icons.copy_outlined, corAndamento),
  'contagem_abaixo' => (Icons.exposure_outlined, corAndamento),
  _ => (Icons.error_outline, corAtencao),
};

/// Abre a folha "Resolver pendência". Devolve verdadeiro quando algo mudou no
/// servidor (justificou ou confirmou o local), para a lista ser recarregada.
Future<bool> resolverPendencia(
  BuildContext context, {
  required String inventarioId,
  required SalaPainel sala,
  required PendenciaSaida pendencia,
}) async {
  final mudou = await showModalBottomSheet<bool>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => _FolhaResolver(
      inventarioId: inventarioId,
      sala: sala,
      pendencia: pendencia,
    ),
  );
  return mudou ?? false;
}

class _FolhaResolver extends ConsumerStatefulWidget {
  const _FolhaResolver({
    required this.inventarioId,
    required this.sala,
    required this.pendencia,
  });

  final String inventarioId;
  final SalaPainel sala;
  final PendenciaSaida pendencia;

  @override
  ConsumerState<_FolhaResolver> createState() => _FolhaResolverState();
}

class _FolhaResolverState extends ConsumerState<_FolhaResolver> {
  final _observacao = TextEditingController();
  String? _motivo;
  bool _enviando = false;
  String? _erro;

  /// Salas onde a plaqueta foi lida (só no conflito de localização).
  List<BemDaSala>? _leituras;
  String? _salaEscolhida;

  PendenciaSaida get p => widget.pendencia;
  bool get _conflito => p.tipo == 'conflito_localizacao';

  @override
  void initState() {
    super.initState();
    if (_conflito) _carregarLeituras();
  }

  @override
  void dispose() {
    _observacao.dispose();
    super.dispose();
  }

  Future<void> _carregarLeituras() async {
    try {
      final r = await ref
          .read(clienteApiProvider)
          .getCampoApi()
          .listarBensV1InventariosInventarioIdLeiturasGet(
            inventarioId: widget.inventarioId,
          );
      final porSala = <String, BemDaSala>{};
      for (final b in r.data!) {
        if (b.codigo != null && b.codigo == p.codigo) {
          porSala.putIfAbsent(b.salaId, () => b);
        }
      }
      if (!mounted) return;
      setState(() {
        _leituras = porSala.values.toList();
        _salaEscolhida = porSala.containsKey(widget.sala.id)
            ? widget.sala.id
            : porSala.keys.firstOrNull;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _leituras = const [];
          _erro = mensagemErro(e);
        });
      }
    }
  }

  Future<void> _enviar(Future<void> Function() acao, String sucesso) async {
    setState(() {
      _enviando = true;
      _erro = null;
    });
    final mensageiro = ScaffoldMessenger.of(context);
    try {
      await acao();
      if (!mounted) return;
      mensageiro.showSnackBar(SnackBar(content: Text(sucesso)));
      Navigator.pop(context, true);
    } catch (e) {
      if (mounted) setState(() => _erro = mensagemErro(e));
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  Future<void> _confirmarLocal() => _enviar(
    () => ref
        .read(clienteApiProvider)
        .getCampoApi()
        .confirmarLocalV1InventariosInventarioIdSalasSalaIdConfirmarLocalPost(
          inventarioId: widget.inventarioId,
          salaId: _salaEscolhida!,
          confirmarLocal: ConfirmarLocal((b) => b..codigo = p.codigo),
        ),
    'Local confirmado.',
  );

  Future<void> _justificar() {
    final texto = _observacao.text.trim();
    if (_motivo == 'outro' && texto.isEmpty) {
      setState(() => _erro = 'Descreva o motivo na observação.');
      return Future.value();
    }
    return _enviar(
      () => ref
          .read(clienteApiProvider)
          .getCampoApi()
          .justificarV1InventariosInventarioIdSalasSalaIdJustificativasPost(
            inventarioId: widget.inventarioId,
            salaId: widget.sala.id,
            justificativaEntrada: JustificativaEntrada(
              (b) => b
                ..chavePendencia = p.chave
                ..codigo = _motivo
                ..texto = texto.isEmpty ? null : texto,
            ),
          ),
      'Pendência justificada.',
    );
  }

  void _abrirSala() {
    final roteador = GoRouter.of(context);
    Navigator.pop(context, false);
    roteador.push(
      caminhoSala((inventarioId: widget.inventarioId, salaId: widget.sala.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final (icone, cor) = iconeDaPendencia(p.tipo);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.85,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _conflito ? 'Onde está este bem?' : 'Resolver pendência',
                  style: tema.textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.sala.codigo} · ${widget.sala.nome}',
                  style: tema.textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: cor.withValues(alpha: .08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: cor.withValues(alpha: .3)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(icone, color: cor),
                      const SizedBox(width: 10),
                      Expanded(child: Text(p.mensagem)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                ...switch (p.tipo) {
                  'conflito_localizacao' => _conteudoConflito(tema),
                  'contagem_abaixo' => _conteudoContagem(tema),
                  _ => _conteudoJustificar(tema),
                },
                if (_erro != null) ...[
                  const SizedBox(height: 8),
                  Text(_erro!, style: TextStyle(color: tema.colorScheme.error)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _conteudoConflito(ThemeData tema) {
    final leituras = _leituras;
    if (leituras == null) {
      return const [
        Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }
    final escolhida = leituras
        .where((b) => b.salaId == _salaEscolhida)
        .firstOrNull;
    return [
      Text(
        'Um bem só pode estar em um lugar. Onde ele está de verdade?',
        style: tema.textTheme.bodyMedium,
      ),
      const SizedBox(height: 8),
      if (leituras.isEmpty)
        const Text('Não foi possível achar as leituras desta plaqueta.'),
      for (final b in leituras)
        _Opcao(
          titulo: '${b.salaCodigo} · ${b.salaNome}',
          subtitulo:
              'Lida em ${_dataHora(b.registradoEm)}'
              '${b.salaFechada ? ' · sala fechada' : ''}',
          marcada: b.salaId == _salaEscolhida,
          aoTocar: () => setState(() => _salaEscolhida = b.salaId),
        ),
      const SizedBox(height: 4),
      Text(
        'A leitura da outra sala vira "movida" e fica no registro.',
        style: tema.textTheme.bodySmall,
      ),
      const SizedBox(height: 16),
      FilledButton(
        onPressed: _enviando || escolhida == null ? null : _confirmarLocal,
        child: Text(
          _enviando
              ? 'Confirmando...'
              : escolhida == null
              ? 'Escolha a sala'
              : 'Está em ${escolhida.salaNome}',
        ),
      ),
      const SizedBox(height: 8),
      OutlinedButton.icon(
        onPressed: _abrirSala,
        icon: const Icon(Icons.meeting_room_outlined),
        label: const Text('Abrir a sala'),
      ),
    ];
  }

  List<Widget> _conteudoContagem(ThemeData tema) => [
    Text(
      'Esta pendência não se resolve com justificativa: a contagem precisa '
      'ser corrigida na sala.',
      style: tema.textTheme.bodyMedium,
    ),
    const SizedBox(height: 16),
    FilledButton.icon(
      onPressed: _abrirSala,
      icon: const Icon(Icons.meeting_room_outlined),
      label: const Text('Abrir a sala'),
    ),
  ];

  List<Widget> _conteudoJustificar(ThemeData tema) => [
    Text(
      'Escolha o motivo. Fica guardado no registro e no relatório.',
      style: tema.textTheme.bodyMedium,
    ),
    const SizedBox(height: 8),
    for (final m in motivosJustificativa.entries)
      _Opcao(
        titulo: m.value,
        marcada: _motivo == m.key,
        aoTocar: () => setState(() => _motivo = m.key),
      ),
    const SizedBox(height: 8),
    TextField(
      controller: _observacao,
      textCapitalization: TextCapitalization.sentences,
      maxLines: 2,
      decoration: InputDecoration(
        labelText: _motivo == 'outro'
            ? 'Descreva o motivo'
            : 'Observação (opcional)',
      ),
    ),
    const SizedBox(height: 16),
    Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: _abrirSala,
            child: const Text('Abrir a sala'),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: FilledButton(
            onPressed: _enviando || _motivo == null ? null : _justificar,
            child: Text(_enviando ? 'Enviando...' : 'Justificar'),
          ),
        ),
      ],
    ),
  ];
}

/// Linha escolhível com bolinha de rádio (marcada fica azul com borda).
class _Opcao extends StatelessWidget {
  const _Opcao({
    required this.titulo,
    this.subtitulo,
    required this.marcada,
    required this.aoTocar,
  });

  final String titulo;
  final String? subtitulo;
  final bool marcada;
  final VoidCallback aoTocar;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: marcada ? corMarca : corBorda,
          width: marcada ? 2 : 1,
        ),
      ),
      child: ListTile(
        onTap: aoTocar,
        leading: Icon(
          marcada ? Icons.radio_button_checked : Icons.radio_button_unchecked,
          color: marcada ? corMarca : const Color(0xFF8A94A0),
        ),
        title: Text(titulo),
        subtitle: subtitulo == null ? null : Text(subtitulo!),
      ),
    );
  }
}

String _dataHora(DateTime d) {
  final l = d.toLocal();
  String dois(int n) => n.toString().padLeft(2, '0');
  return '${dois(l.day)}/${dois(l.month)} ${dois(l.hour)}:${dois(l.minute)}';
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../api/erros.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import 'bens_da_sala.dart';

/// Aparece logo depois de gravar o vídeo: espera a IA terminar e mostra o que
/// ela viu na sala. É só sugestão: cada item tem "Adicionar" e o resto pode
/// ser ignorado. "Concluir" volta para a sala.
class TelaSugestoes extends ConsumerStatefulWidget {
  const TelaSugestoes({
    super.key,
    required this.chave,
    required this.analiseId,
  });

  final ChaveSala chave;
  final String analiseId;

  @override
  ConsumerState<TelaSugestoes> createState() => _TelaSugestoesState();
}

class _TelaSugestoesState extends ConsumerState<TelaSugestoes> {
  static const _intervalo = Duration(seconds: 3);

  AnaliseSaida? _analise;
  String? _erro;
  Timer? _proxima;

  @override
  void initState() {
    super.initState();
    _consultar();
  }

  @override
  void dispose() {
    _proxima?.cancel();
    super.dispose();
  }

  Future<void> _consultar() async {
    try {
      final r = await ref
          .read(clienteApiProvider)
          .getIaApi()
          .consultarAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesAnaliseIdGet(
            inventarioId: widget.chave.inventarioId,
            salaId: widget.chave.salaId,
            analiseId: widget.analiseId,
          );
      if (!mounted) return;
      setState(() {
        _erro = null;
        _analise = r.data;
      });
      if (r.data!.situacao == AnaliseSaidaSituacaoEnum.pendente) {
        _proxima = Timer(_intervalo, _consultar);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _erro = mensagemErro(e));
      // Queda de rede no meio da espera: continua tentando.
      if (semConexao(e)) _proxima = Timer(_intervalo, _consultar);
    }
  }

  void _concluir() {
    ref.invalidate(estadoSalaProvider(widget.chave));
    ref.invalidate(analisesDaSalaProvider(widget.chave));
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final analise = _analise;
    return Scaffold(
      appBar: AppBar(title: const Text('Sugestões da IA')),
      body: switch (analise?.situacao) {
        AnaliseSaidaSituacaoEnum.concluida => _sugestoes(analise!),
        AnaliseSaidaSituacaoEnum.falhou => _falhou(analise!),
        _ => _esperando(),
      },
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: FilledButton(
            onPressed: _concluir,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text('Concluir'),
            ),
          ),
        ),
      ),
    );
  }

  Widget _esperando() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 24),
            Text(
              'A IA está olhando o vídeo...',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Leva uns segundos. Se preferir, toque em Concluir: as '
              'sugestões ficam guardadas na sala.',
              textAlign: TextAlign.center,
            ),
            if (_erro != null) ...[
              const SizedBox(height: 16),
              Text(
                _erro!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _falhou(AnaliseSaida analise) {
    return ListaVazia(
      'A IA não conseguiu analisar o vídeo'
      '${analise.erro == null ? '' : ' (${analise.erro})'}. Registre os '
      'bens direto na sala ou filme de novo.',
    );
  }

  Widget _sugestoes(AnaliseSaida analise) {
    final tema = Theme.of(context);
    final estado = ref.watch(estadoSalaProvider(widget.chave)).value;
    final registrados = <String, int>{};
    for (final bem in estado?.leituras ?? const <LeituraSaida>[]) {
      registrados[bem.categoria] = (registrados[bem.categoria] ?? 0) + 1;
    }
    final descricoes = {
      for (final b in analise.bens ?? const <BemSugerido>[])
        if ((b.descricao ?? '').isNotEmpty) b.categoria: b.descricao!,
    };
    final itens =
        (analise.contagem?.toMap() ?? const <String, int>{}).entries
            .where((e) => e.value > 0)
            .toList()
          ..sort((a, b) => a.key.compareTo(b.key));

    if (itens.isEmpty) {
      return const ListaVazia(
        'A IA não reconheceu nenhum bem no vídeo. Registre os bens direto '
        'na sala.',
      );
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Icon(Icons.auto_awesome, color: tema.colorScheme.primary),
            const SizedBox(width: 8),
            Text('A IA viu isto no vídeo', style: tema.textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'É só uma sugestão. Adicione o que existir na sala; o que não '
          'existir, é só deixar.',
          style: tema.textTheme.bodySmall,
        ),
        const SizedBox(height: 8),
        for (final e in itens)
          _LinhaSugestao(
            categoria: e.key,
            sugerido: e.value,
            registrado: registrados[e.key] ?? 0,
            descricao: descricoes[e.key],
            aoAdicionar: () async {
              final ok = await adicionarBem(
                context,
                widget.chave,
                categoria: e.key,
              );
              if (ok) ref.invalidate(estadoSalaProvider(widget.chave));
            },
          ),
        if ((analise.observacoes ?? '').isNotEmpty) ...[
          const SizedBox(height: 16),
          Text('Observação da IA', style: tema.textTheme.labelLarge),
          Text(analise.observacoes!, style: tema.textTheme.bodySmall),
        ],
      ],
    );
  }
}

class _LinhaSugestao extends StatelessWidget {
  const _LinhaSugestao({
    required this.categoria,
    required this.sugerido,
    required this.registrado,
    required this.descricao,
    required this.aoAdicionar,
  });

  final String categoria;
  final int sugerido;
  final int registrado;
  final String? descricao;
  final VoidCallback aoAdicionar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final completo = registrado >= sugerido;
    return Card(
      child: ListTile(
        leading: Icon(
          completo ? Icons.check_circle : Icons.radio_button_unchecked,
          color: completo ? tema.colorScheme.primary : tema.colorScheme.outline,
        ),
        title: Text('$sugerido × ${rotuloCategoria(categoria)}'),
        subtitle: Text(
          [
            ?descricao,
            if (registrado > 0) '$registrado já registrado(s) na sala',
          ].join('\n'),
        ),
        isThreeLine: descricao != null && registrado > 0,
        trailing: TextButton.icon(
          onPressed: aoAdicionar,
          icon: const Icon(Icons.add),
          label: const Text('Adicionar'),
        ),
      ),
    );
  }
}

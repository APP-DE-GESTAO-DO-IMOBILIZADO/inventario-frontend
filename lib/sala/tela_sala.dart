import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../app/rotas.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';

/// Situação de uma sala no inventário: contagem, leituras e pendências.
/// Sem contagem ainda, oferece filmar a sala (IA) ou contar manualmente.
class TelaSala extends ConsumerWidget {
  const TelaSala({super.key, required this.chave});

  final ChaveSala chave;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estado = ref.watch(estadoSalaProvider(chave));
    return Scaffold(
      appBar: AppBar(
        title: Text(
          estado.value == null
              ? 'Sala'
              : '${estado.value!.sala.codigo} · ${estado.value!.sala.nome}',
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () {
          ref.invalidate(analisesDaSalaProvider(chave));
          return ref.refresh(estadoSalaProvider(chave).future);
        },
        child: ConteudoAssincrono(
          valor: estado,
          aoRepetir: () => ref.invalidate(estadoSalaProvider(chave)),
          construir: (e) => _Corpo(chave: chave, estado: e),
        ),
      ),
    );
  }
}

class _Corpo extends ConsumerWidget {
  const _Corpo({required this.chave, required this.estado});

  final ChaveSala chave;
  final EstadoSala estado;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final contagem = estado.contagem;
    final abertas = estado.pendencias.where((p) => p.aberta).toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (estado.fechada)
          Card(
            color: tema.colorScheme.primaryContainer,
            child: const ListTile(
              leading: Icon(Icons.lock),
              title: Text('Sala fechada'),
              subtitle: Text('Não aceita mais alterações.'),
            ),
          ),
        for (final aviso in estado.avisos)
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(aviso),
            ),
          ),
        if (contagem == null && !estado.fechada)
          _SemContagem(chave: chave)
        else if (contagem != null)
          _CartaoContagem(contagem: contagem),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.qr_code_scanner),
            title: Text('${estado.leituras.length} plaqueta(s) lida(s)'),
            subtitle: const Text('A leitura de plaquetas entra na etapa 5.'),
          ),
        ),
        if (abertas.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text('Pendências', style: tema.textTheme.titleMedium),
          for (final p in abertas)
            Card(
              child: ListTile(
                leading: Icon(
                  Icons.warning_amber,
                  color: tema.colorScheme.error,
                ),
                title: Text(p.mensagem),
              ),
            ),
        ],
      ],
    );
  }
}

class _SemContagem extends ConsumerWidget {
  const _SemContagem({required this.chave});

  final ChaveSala chave;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final analises = ref.watch(analisesDaSalaProvider(chave)).value ?? [];
    // A análise mais recente que ainda pode virar contagem.
    final ordenadas = [...analises]
      ..sort((a, b) => b.solicitadoEm.compareTo(a.solicitadoEm));
    final pronta = ordenadas
        .where((a) => a.situacao == AnaliseSaidaSituacaoEnum.concluida)
        .firstOrNull;
    final pendente = ordenadas
        .where((a) => a.situacao == AnaliseSaidaSituacaoEnum.pendente)
        .firstOrNull;

    Future<void> ir(String resto) async {
      await context.push(caminhoSala(chave, resto));
      ref.invalidate(estadoSalaProvider(chave));
      ref.invalidate(analisesDaSalaProvider(chave));
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Esta sala ainda não tem contagem',
              style: tema.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            if (pronta != null) ...[
              FilledButton.icon(
                onPressed: () => ir('revisao/${pronta.id}'),
                icon: const Icon(Icons.rule),
                label: const Text('Revisar a sugestão da IA'),
              ),
              const SizedBox(height: 8),
            ] else if (pendente != null) ...[
              OutlinedButton.icon(
                onPressed: () => ir('revisao/${pendente.id}'),
                icon: const Icon(Icons.hourglass_top),
                label: const Text('Análise em andamento: acompanhar'),
              ),
              const SizedBox(height: 8),
            ],
            if (pronta == null)
              FilledButton.icon(
                onPressed: () => ir('orientacoes'),
                icon: const Icon(Icons.videocam),
                label: const Text('Filmar a sala (contagem por IA)'),
              )
            else
              OutlinedButton.icon(
                onPressed: () => ir('orientacoes'),
                icon: const Icon(Icons.videocam),
                label: const Text('Filmar de novo'),
              ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => ir('manual'),
              icon: const Icon(Icons.edit_note),
              label: const Text('Contar manualmente'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartaoContagem extends StatelessWidget {
  const _CartaoContagem({required this.contagem});

  final ContagemVigente contagem;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final itens = contagem.contagem.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    final total = itens.fold<int>(0, (soma, e) => soma + e.value);
    final porIa = contagem.origem == ContagemVigenteOrigemEnum.ia;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Contagem', style: tema.textTheme.titleMedium),
            Text(
              '${porIa ? 'Sugerida pela IA e revisada' : 'Digitada'} · '
              'versão ${contagem.versao} · $total bem(ns)',
              style: tema.textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            if (itens.isEmpty) const Text('Nenhum bem na sala.'),
            for (final e in itens)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Expanded(child: Text(rotuloCategoria(e.key))),
                    Text('${e.value}', style: tema.textTheme.titleMedium),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

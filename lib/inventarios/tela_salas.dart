import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../app/rotas.dart';
import '../comum/widgets.dart';
import 'dados.dart';

class TelaSalas extends ConsumerWidget {
  const TelaSalas({
    super.key,
    required this.inventarioId,
    required this.nomeInventario,
  });

  final String inventarioId;
  final String nomeInventario;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final salas = ref.watch(salasDoInventarioProvider(inventarioId));
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Salas'),
            Text(nomeInventario, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () =>
            ref.refresh(salasDoInventarioProvider(inventarioId).future),
        child: ConteudoAssincrono(
          valor: salas,
          aoRepetir: () =>
              ref.invalidate(salasDoInventarioProvider(inventarioId)),
          construir: (lista) {
            if (lista.isEmpty) {
              return const ListaVazia('Nenhuma sala cadastrada.');
            }
            return ListView.separated(
              itemCount: lista.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final sala = lista[i];
                return ListTile(
                  leading: SeloSituacaoSala(sala.situacao),
                  title: Text('${sala.codigo} · ${sala.nome}'),
                  subtitle: Text(
                    '${textoSituacaoSala(sala.situacao)} · '
                    '${sala.leituras} leitura(s)',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await context.push(
                      caminhoSala((
                        inventarioId: inventarioId,
                        salaId: sala.id,
                      )),
                    );
                    ref.invalidate(salasDoInventarioProvider(inventarioId));
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}

String textoSituacaoSala(SalaPainelSituacaoEnum s) => switch (s) {
  SalaPainelSituacaoEnum.naoIniciada => 'Não iniciada',
  SalaPainelSituacaoEnum.emAndamento => 'Em andamento',
  SalaPainelSituacaoEnum.fechada => 'Fechada',
  _ => s.name,
};

class SeloSituacaoSala extends StatelessWidget {
  const SeloSituacaoSala(this.situacao, {super.key});

  final SalaPainelSituacaoEnum situacao;

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    final (icone, cor) = switch (situacao) {
      SalaPainelSituacaoEnum.fechada => (Icons.lock, cores.primary),
      SalaPainelSituacaoEnum.emAndamento => (Icons.timelapse, cores.tertiary),
      _ => (Icons.radio_button_unchecked, cores.outline),
    };
    return Icon(icone, color: cor);
  }
}

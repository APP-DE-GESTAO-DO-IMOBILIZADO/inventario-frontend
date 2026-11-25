import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/rotas.dart';
import '../comum/widgets.dart';

/// Pendências em aberto de uma sala.
class FaltasDaSala {
  const FaltasDaSala(this.sala, this.pendencias);

  final SalaPainel sala;
  final List<PendenciaSaida> pendencias;
}

/// Caixa de faltas do gestor: as pendências em aberto de todas as salas do
/// inventário.
///
/// O backend ainda não tem uma consulta única para isso, então o app lê a
/// situação de cada sala (GET .../salas/{sala}), poucas por vez. As
/// pendências em si são calculadas pelo backend; o app só junta a lista.
final faltasDoInventarioProvider = FutureProvider.autoDispose
    .family<List<FaltasDaSala>, String>((ref, inventarioId) async {
      final api = ref.watch(clienteApiProvider).getCampoApi();
      final salas = (await api.listarSalasV1InventariosInventarioIdSalasGet(
        inventarioId: inventarioId,
      )).data!.toList();

      // Sala não iniciada não tem contagem nem leitura, logo não tem pendência.
      final comTrabalho = salas
          .where((s) => s.situacao != SalaPainelSituacaoEnum.naoIniciada)
          .toList();

      final resultado = <FaltasDaSala>[];
      const porVez = 4;
      for (var i = 0; i < comTrabalho.length; i += porVez) {
        final lote = comTrabalho.skip(i).take(porVez);
        final estados = await Future.wait([
          for (final sala in lote)
            api.obterEstadoV1InventariosInventarioIdSalasSalaIdGet(
              inventarioId: inventarioId,
              salaId: sala.id,
            ),
        ]);
        for (final (indice, sala) in lote.indexed) {
          final abertas = estados[indice].data!.pendencias
              .where((p) => p.aberta)
              .toList();
          if (abertas.isNotEmpty) resultado.add(FaltasDaSala(sala, abertas));
        }
      }
      return resultado;
    });

String _tipoDaPendencia(String tipo) => switch (tipo) {
  'falta_registro' => 'Em falta',
  'contagem_abaixo' => 'Contagem abaixo das leituras',
  'leitura_duplicada' => 'Leitura duplicada',
  'conflito_localizacao' => 'Plaqueta lida em outra sala',
  _ => rotuloCategoria(tipo),
};

class TelaFaltas extends ConsumerWidget {
  const TelaFaltas({super.key, required this.inventarioId});

  final String inventarioId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final faltas = ref.watch(faltasDoInventarioProvider(inventarioId));
    return Scaffold(
      appBar: AppBar(title: const Text('Caixa de faltas')),
      body: RefreshIndicator(
        onRefresh: () =>
            ref.refresh(faltasDoInventarioProvider(inventarioId).future),
        child: ConteudoAssincrono(
          valor: faltas,
          aoRepetir: () =>
              ref.invalidate(faltasDoInventarioProvider(inventarioId)),
          construir: (lista) {
            if (lista.isEmpty) {
              return const ListaVazia(
                'Nenhuma falta em aberto nas salas deste inventário.',
              );
            }
            final total = lista.fold<int>(
              0,
              (soma, f) => soma + f.pendencias.length,
            );
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  '$total pendência(s) em aberto em ${lista.length} sala(s)',
                  style: tema.textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                for (final f in lista)
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ListTile(
                          title: Text(
                            '${f.sala.codigo} · ${f.sala.nome}',
                            style: tema.textTheme.titleMedium,
                          ),
                          subtitle: Text(
                            f.sala.situacao == SalaPainelSituacaoEnum.fechada
                                ? 'Sala fechada'
                                : 'Sala em andamento',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () async {
                            await context.push(
                              caminhoSala((
                                inventarioId: inventarioId,
                                salaId: f.sala.id,
                              )),
                            );
                            ref.invalidate(
                              faltasDoInventarioProvider(inventarioId),
                            );
                          },
                        ),
                        const Divider(height: 1),
                        for (final p in f.pendencias)
                          ListTile(
                            dense: true,
                            leading: Icon(
                              Icons.warning_amber,
                              color: tema.colorScheme.error,
                            ),
                            title: Text(p.mensagem),
                            subtitle: Text(_tipoDaPendencia(p.tipo)),
                          ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/rotas.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import 'resolver_pendencia.dart';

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

/// Pendências em aberto de todas as salas do inventário, com filtro por tipo.
/// "Resolver" abre a folha de justificativa ou de confirmar o local.
class TelaFaltas extends ConsumerStatefulWidget {
  const TelaFaltas({super.key, required this.inventarioId});

  final String inventarioId;

  @override
  ConsumerState<TelaFaltas> createState() => _TelaFaltasState();
}

class _TelaFaltasState extends ConsumerState<TelaFaltas> {
  /// Tipo escolhido no filtro; null = todos.
  String? _tipo;

  String get inventarioId => widget.inventarioId;

  void _atualizar() {
    ref.invalidate(faltasDoInventarioProvider(inventarioId));
    ref.invalidate(salasDoInventarioProvider(inventarioId));
  }

  Future<void> _resolver(SalaPainel sala, PendenciaSaida p) async {
    final mudou = await resolverPendencia(
      context,
      inventarioId: inventarioId,
      sala: sala,
      pendencia: p,
    );
    if (mudou) _atualizar();
  }

  Future<void> _abrirSala(SalaPainel sala) async {
    await context.push(
      caminhoSala((inventarioId: inventarioId, salaId: sala.id)),
    );
    _atualizar();
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final faltas = ref.watch(faltasDoInventarioProvider(inventarioId));
    final total = faltas.value?.fold<int>(
      0,
      (soma, f) => soma + f.pendencias.length,
    );
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pendências'),
            if (total != null)
              Text('$total em aberto', style: tema.textTheme.bodySmall),
          ],
        ),
      ),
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
                'Nenhuma pendência em aberto nas salas deste inventário.',
              );
            }
            final porTipo = <String, int>{};
            for (final f in lista) {
              for (final p in f.pendencias) {
                porTipo[p.tipo] = (porTipo[p.tipo] ?? 0) + 1;
              }
            }
            final tipo = porTipo.containsKey(_tipo) ? _tipo : null;
            final visiveis = [
              for (final f in lista)
                if (f.pendencias.any((p) => tipo == null || p.tipo == tipo))
                  FaltasDaSala(f.sala, [
                    for (final p in f.pendencias)
                      if (tipo == null || p.tipo == tipo) p,
                  ]),
            ];
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final (valor, rotulo) in [
                        (null, 'Todas ${total ?? 0}'),
                        for (final e in porTipo.entries)
                          (e.key, '${tipoDaPendencia(e.key)} ${e.value}'),
                      ])
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(rotulo),
                            selected: tipo == valor,
                            onSelected: (_) => setState(() => _tipo = valor),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                for (final f in visiveis)
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        InkWell(
                          onTap: () => _abrirSala(f.sala),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${f.sala.codigo} · ${f.sala.nome}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Text(
                                  f.sala.situacao ==
                                          SalaPainelSituacaoEnum.fechada
                                      ? 'Sala fechada'
                                      : 'Em andamento',
                                  style: tema.textTheme.bodySmall,
                                ),
                                const Icon(Icons.chevron_right, size: 20),
                              ],
                            ),
                          ),
                        ),
                        for (final p in f.pendencias)
                          _LinhaPendencia(
                            pendencia: p,
                            aoResolver: () => _resolver(f.sala, p),
                          ),
                        const SizedBox(height: 4),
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

class _LinhaPendencia extends StatelessWidget {
  const _LinhaPendencia({required this.pendencia, required this.aoResolver});

  final PendenciaSaida pendencia;
  final VoidCallback aoResolver;

  @override
  Widget build(BuildContext context) {
    final (icone, cor) = iconeDaPendencia(pendencia.tipo);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 12, 6),
      child: Row(
        children: [
          Icon(icone, color: cor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pendencia.mensagem),
                Text(
                  tipoDaPendencia(pendencia.tipo),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton.tonal(
            style: FilledButton.styleFrom(
              minimumSize: const Size(0, 36),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              shape: const StadiumBorder(),
            ),
            onPressed: aoResolver,
            child: const Text('Resolver'),
          ),
        ],
      ),
    );
  }
}

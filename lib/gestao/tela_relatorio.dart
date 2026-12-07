import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/baixar.dart';
import '../api/cliente_api.dart';
import '../app/rotas.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import '../inventarios/dados.dart';
import '../inventarios/tela_salas.dart';

/// Nome de cada unidade do inventário, pelo id (para agrupar as salas).
final _unidadesDoInventarioProvider = FutureProvider.autoDispose
    .family<Map<String, String>, String>((ref, inventarioId) async {
      final api = ref.watch(clienteApiProvider);
      final inv = await api
          .getInventriosApi()
          .obterV1InventariosInventarioIdGet(inventarioId: inventarioId);
      final r = await api
          .getCadastroApi()
          .listarUnidadesV1EmpresasEmpresaIdUnidadesGet(
            empresaId: inv.data!.empresaId,
          );
      return {for (final u in r.data!) u.id: '${u.codigo} · ${u.nome}'};
    });

/// Unidades já fechadas no inventário: {unidade: quando foi fechada}.
final _unidadesFechadasProvider = FutureProvider.autoDispose
    .family<Map<String, DateTime>, String>((ref, inventarioId) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getInventriosApi()
          .unidadesFechadasV1InventariosInventarioIdUnidadesFechadasGet(
            inventarioId: inventarioId,
          );
      return {for (final u in r.data!) u.unidadeId: u.assinadoEm};
    });

/// Relatório de andamento do inventário para admin e gestor: quantas salas já
/// foram verificadas (fechadas), quantas faltam e quais são.
class TelaRelatorio extends ConsumerWidget {
  const TelaRelatorio({
    super.key,
    required this.inventarioId,
    required this.nomeInventario,
  });

  final String inventarioId;
  final String nomeInventario;

  void _atualizar(WidgetRef ref) {
    ref.invalidate(salasDoInventarioProvider(inventarioId));
    ref.invalidate(_unidadesDoInventarioProvider(inventarioId));
    ref.invalidate(_unidadesFechadasProvider(inventarioId));
  }

  /// Fecha a unidade (todas as salas dela verificadas) e oferece o relatório.
  Future<void> _fecharUnidade(
    BuildContext context,
    WidgetRef ref,
    String unidadeId,
    String nome,
  ) async {
    final ok = await confirmar(
      context,
      titulo: 'Fechar a unidade?',
      texto:
          'Gera o relatório da unidade $nome, com a assinatura de todas as '
          'salas. Depois disso as salas dela não podem mais ser reabertas.',
      acao: 'Fechar unidade',
    );
    if (!ok || !context.mounted) return;
    final fechou = await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getInventriosApi()
          .fecharUnidadeV1InventariosInventarioIdUnidadesUnidadeIdFecharPost(
            inventarioId: inventarioId,
            unidadeId: unidadeId,
          ),
      sucesso: 'Unidade fechada.',
    );
    ref.invalidate(_unidadesFechadasProvider(inventarioId));
    if (fechou && context.mounted) _baixarUnidade(context, ref, unidadeId);
  }

  void _baixarUnidade(BuildContext context, WidgetRef ref, String unidadeId) =>
      baixarEAbrir(
        context,
        ref,
        caminho: '/v1/inventarios/$inventarioId/unidades/$unidadeId/relatorio',
        nomeArquivo: 'fechamento-unidade.xlsx',
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final salas = ref.watch(salasDoInventarioProvider(inventarioId));
    final unidades =
        ref.watch(_unidadesDoInventarioProvider(inventarioId)).value ??
        const <String, String>{};
    final unidadesFechadas =
        ref.watch(_unidadesFechadasProvider(inventarioId)).value ??
        const <String, DateTime>{};
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Relatório'),
            if (nomeInventario.isNotEmpty)
              Text(nomeInventario, style: tema.textTheme.bodySmall),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Baixar em Excel',
            icon: const Icon(Icons.file_download_outlined),
            onPressed: () => baixarEAbrir(
              context,
              ref,
              caminho: '/v1/inventarios/$inventarioId/exportacao',
              nomeArquivo: 'inventario.xlsx',
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _atualizar(ref);
          await ref.read(salasDoInventarioProvider(inventarioId).future);
        },
        child: ConteudoAssincrono(
          valor: salas,
          aoRepetir: () => _atualizar(ref),
          construir: (lista) {
            if (lista.isEmpty) {
              return const ListaVazia('Nenhuma sala cadastrada.');
            }
            int quantas(SalaPainelSituacaoEnum s) =>
                lista.where((x) => x.situacao == s).length;
            final total = lista.length;
            final fechadas = quantas(SalaPainelSituacaoEnum.fechada);
            final andamento = quantas(SalaPainelSituacaoEnum.emAndamento);
            final naoIniciadas = quantas(SalaPainelSituacaoEnum.naoIniciada);
            final leituras = lista.fold<int>(0, (s, x) => s + x.leituras);
            final completo = fechadas == total;
            final pendentes = lista
                .where((x) => x.situacao != SalaPainelSituacaoEnum.fechada)
                .toList();
            final idsUnidades = {for (final s in lista) s.unidadeId}.toList()
              ..sort((a, b) => (unidades[a] ?? a).compareTo(unidades[b] ?? b));

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  color: completo
                      ? tema.colorScheme.primaryContainer
                      : tema.colorScheme.surfaceContainerHighest,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              completo
                                  ? Icons.check_circle
                                  : Icons.pending_outlined,
                              color: completo
                                  ? tema.colorScheme.primary
                                  : tema.colorScheme.tertiary,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                completo
                                    ? 'Todas as salas foram verificadas'
                                    : 'Ainda há salas por verificar',
                                style: tema.textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '$fechadas de $total salas verificadas',
                          style: tema.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 12),
                        LinearProgressIndicator(
                          value: fechadas / total,
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _Numero('Verificadas', fechadas),
                    _Numero('Em andamento', andamento),
                    _Numero('Não iniciadas', naoIniciadas),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '$leituras leitura(s) de plaqueta no inventário',
                  style: tema.textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                Text('Por unidade', style: tema.textTheme.titleMedium),
                for (final id in idsUnidades)
                  _LinhaUnidade(
                    nome: unidades[id] ?? 'Unidade',
                    salas: lista.where((s) => s.unidadeId == id).toList(),
                    fechadaEm: unidadesFechadas[id],
                    aoFechar: () => _fecharUnidade(
                      context,
                      ref,
                      id,
                      unidades[id] ?? 'Unidade',
                    ),
                    aoBaixar: () => _baixarUnidade(context, ref, id),
                  ),
                const SizedBox(height: 24),
                Text(
                  completo ? 'Nenhuma sala pendente' : 'Salas que faltam',
                  style: tema.textTheme.titleMedium,
                ),
                for (final s in pendentes)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: SeloSituacaoSala(s.situacao),
                    title: Text('${s.codigo} · ${s.nome}'),
                    subtitle: Text(
                      [
                        textoSituacaoSala(s.situacao),
                        if (unidades[s.unidadeId] != null)
                          unidades[s.unidadeId]!,
                      ].join(' · '),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () async {
                      await context.push(
                        caminhoSala((inventarioId: inventarioId, salaId: s.id)),
                      );
                      _atualizar(ref);
                    },
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Numero extends StatelessWidget {
  const _Numero(this.rotulo, this.valor);

  final String rotulo;
  final int valor;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column(
            children: [
              Text('$valor', style: tema.textTheme.headlineSmall),
              Text(
                rotulo,
                style: tema.textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LinhaUnidade extends StatelessWidget {
  const _LinhaUnidade({
    required this.nome,
    required this.salas,
    required this.fechadaEm,
    required this.aoFechar,
    required this.aoBaixar,
  });

  final String nome;
  final List<SalaPainel> salas;

  /// Quando a unidade foi fechada; null = ainda aberta.
  final DateTime? fechadaEm;
  final VoidCallback aoFechar;
  final VoidCallback aoBaixar;

  @override
  Widget build(BuildContext context) {
    final fechadas = salas
        .where((s) => s.situacao == SalaPainelSituacaoEnum.fechada)
        .length;
    final completo = fechadas == salas.length;
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(nome)),
              if (completo)
                Icon(
                  Icons.check_circle,
                  size: 18,
                  color: tema.colorScheme.primary,
                ),
              const SizedBox(width: 4),
              Text('$fechadas de ${salas.length}'),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: fechadas / salas.length,
            borderRadius: BorderRadius.circular(4),
          ),
          if (fechadaEm != null)
            Row(
              children: [
                Icon(Icons.verified, size: 18, color: Colors.green.shade700),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Unidade fechada em ${_data(fechadaEm!)}',
                    style: tema.textTheme.bodySmall,
                  ),
                ),
                TextButton.icon(
                  onPressed: aoBaixar,
                  icon: const Icon(Icons.description_outlined, size: 18),
                  label: const Text('Relatório'),
                ),
              ],
            )
          else if (completo)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: aoFechar,
                icon: const Icon(Icons.lock_outline, size: 18),
                label: const Text('Fechar unidade'),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Para fechar a unidade, todas as salas dela precisam estar '
                'verificadas.',
                style: tema.textTheme.bodySmall,
              ),
            ),
        ],
      ),
    );
  }
}

String _data(DateTime d) {
  final l = d.toLocal();
  String dois(int n) => n.toString().padLeft(2, '0');
  return '${dois(l.day)}/${dois(l.month)}/${l.year}';
}

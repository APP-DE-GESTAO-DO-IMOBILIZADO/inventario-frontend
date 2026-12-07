import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/baixar.dart';
import '../api/cliente_api.dart';
import '../app/rotas.dart';
import '../app/tema.dart';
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
          TextButton.icon(
            icon: const Icon(Icons.file_download_outlined),
            label: const Text('Excel'),
            onPressed: () => baixarEAbrir(
              context,
              ref,
              caminho: '/v1/inventarios/$inventarioId/exportacao',
              nomeArquivo: 'inventario.xlsx',
            ),
          ),
          const SizedBox(width: 8),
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
            final fechadas = quantas(SalaPainelSituacaoEnum.fechada);
            final andamento = quantas(SalaPainelSituacaoEnum.emAndamento);
            final naoIniciadas = quantas(SalaPainelSituacaoEnum.naoIniciada);
            final pendentes = lista
                .where((x) => x.situacao != SalaPainelSituacaoEnum.fechada)
                .toList();
            final idsUnidades = {for (final s in lista) s.unidadeId}.toList()
              ..sort((a, b) => (unidades[a] ?? a).compareTo(unidades[b] ?? b));

            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                Row(
                  children: [
                    _Numero('Verificadas', fechadas, corVerificada),
                    const SizedBox(width: 8),
                    _Numero('Em andamento', andamento, corAndamento),
                    const SizedBox(width: 8),
                    _Numero(
                      'Não iniciadas',
                      naoIniciadas,
                      const Color(0xFF6B7682),
                    ),
                  ],
                ),
                const TituloSecao('Por unidade'),
                for (final id in idsUnidades)
                  _CartaoUnidade(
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
                TituloSecao(
                  pendentes.isEmpty
                      ? 'Nenhuma sala pendente'
                      : 'Salas que faltam',
                ),
                if (pendentes.isNotEmpty)
                  Card(
                    child: Column(
                      children: [
                        for (final (i, s) in pendentes.indexed) ...[
                          if (i > 0) const Divider(height: 1, indent: 56),
                          ListTile(
                            leading: SeloSituacaoSala(s.situacao),
                            title: Text(
                              '${s.codigo} · ${s.nome}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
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
                                caminhoSala((
                                  inventarioId: inventarioId,
                                  salaId: s.id,
                                )),
                              );
                              _atualizar(ref);
                            },
                          ),
                        ],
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

/// Quadradinho com um número grande e o nome embaixo.
class _Numero extends StatelessWidget {
  const _Numero(this.rotulo, this.valor, this.cor);

  final String rotulo;
  final int valor;
  final Color cor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
          child: Column(
            children: [
              Text(
                '$valor',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: cor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                rotulo,
                style: const TextStyle(fontSize: 12, color: Color(0xFF4A5562)),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Cartão de uma unidade: nome, "x de y", barra e o que dá para fazer.
class _CartaoUnidade extends StatelessWidget {
  const _CartaoUnidade({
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
    final cor = completo ? corVerificada : corAndamento;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    nome,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Text('$fechadas de ${salas.length}'),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: salas.isEmpty ? 0 : fechadas / salas.length,
              minHeight: 8,
              color: cor,
              backgroundColor: const Color(0xFFE3E8EE),
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 8),
            if (fechadaEm != null)
              Row(
                children: [
                  const Icon(Icons.verified, size: 18, color: corVerificada),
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
                alignment: Alignment.centerLeft,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 40)),
                  onPressed: aoFechar,
                  icon: const Icon(Icons.lock_outline, size: 18),
                  label: const Text('Fechar unidade'),
                ),
              )
            else
              Text(
                'Fecha quando as ${salas.length} salas estiverem verificadas.',
                style: tema.textTheme.bodySmall,
              ),
          ],
        ),
      ),
    );
  }
}

String _data(DateTime d) {
  final l = d.toLocal();
  String dois(int n) => n.toString().padLeft(2, '0');
  return '${dois(l.day)}/${dois(l.month)}';
}

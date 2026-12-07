import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/menu.dart';
import '../app/rotas.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import '../gestao/tela_faltas.dart';
import 'dados.dart';

/// Entrada de uma empresa: vai direto para as salas do inventário atual dela.
class TelaSalasDaEmpresa extends ConsumerWidget {
  const TelaSalasDaEmpresa({
    super.key,
    required this.empresaId,
    required this.nomeEmpresa,
    this.comMenu = false,
  });

  final String empresaId;
  final String nomeEmpresa;
  final bool comMenu;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inventario = ref.watch(inventarioAtualProvider(empresaId));
    final inv = inventario.value;
    if (inv != null) {
      return TelaSalas(
        inventarioId: inv.id,
        nomeInventario: nomeEmpresa,
        empresaId: empresaId,
        comMenu: comMenu,
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(nomeEmpresa)),
      drawer: comMenu ? const MenuApp() : null,
      body: ConteudoAssincrono(
        valor: inventario,
        aoRepetir: () => ref.invalidate(inventarioAtualProvider(empresaId)),
        construir: (_) => const ListaVazia(
          'Esta empresa ainda não tem salas. Peça ao gestor para cadastrar.',
        ),
      ),
    );
  }
}

class TelaSalas extends ConsumerWidget {
  const TelaSalas({
    super.key,
    required this.inventarioId,
    required this.nomeInventario,
    this.empresaId,
    this.comMenu = false,
  });

  final String inventarioId;
  final String nomeInventario;

  /// Com a empresa, admin e gestor ganham o botão "Nova sala".
  final String? empresaId;
  final bool comMenu;

  /// Cria a sala pedindo só o nome. O código (S01, S02...) e a unidade são
  /// resolvidos aqui: sem unidade, cria a "Geral"; com várias, pergunta qual.
  Future<void> _novaSala(BuildContext context, WidgetRef ref) async {
    final empresa = empresaId!;
    final api = ref.read(clienteApiProvider).getCadastroApi();
    List<UnidadeSaida> unidades = [];
    List<SalaSaida> existentes = [];
    final leu = await tentar(context, () async {
      unidades = (await api.listarUnidadesV1EmpresasEmpresaIdUnidadesGet(
        empresaId: empresa,
      )).data!.toList();
      existentes = (await api.listarSalasV1EmpresasEmpresaIdSalasGet(
        empresaId: empresa,
      )).data!.toList();
    });
    if (!leu || !context.mounted) return;

    String? unidadeId = unidades.length == 1 ? unidades.single.id : null;
    if (unidades.length > 1) {
      unidadeId = await showDialog<String>(
        context: context,
        builder: (context) => SimpleDialog(
          title: const Text('Em qual unidade?'),
          children: [
            for (final u in unidades)
              SimpleDialogOption(
                onPressed: () => Navigator.pop(context, u.id),
                child: Text('${u.codigo} · ${u.nome}'),
              ),
          ],
        ),
      );
      if (unidadeId == null || !context.mounted) return;
    }

    final dados = await pedirCampos(
      context,
      titulo: 'Nova sala',
      confirmar: 'Criar',
      campos: const [
        CampoTexto('nome', 'Nome da sala', ajuda: 'Ex.: Sala de reunião 1'),
      ],
    );
    if (dados == null || !context.mounted) return;

    final usados = {for (final s in existentes) s.codigo.toUpperCase()};
    var numero = existentes.length + 1;
    while (usados.contains('S${numero.toString().padLeft(2, '0')}')) {
      numero++;
    }
    final codigo = 'S${numero.toString().padLeft(2, '0')}';

    await tentar(context, () async {
      unidadeId ??= (await api.criarUnidadeV1EmpresasEmpresaIdUnidadesPost(
        empresaId: empresa,
        unidadeNova: UnidadeNova(
          (b) => b
            ..codigo = 'GERAL'
            ..nome = 'Geral',
        ),
      )).data!.id;
      await api.criarSalaV1EmpresasEmpresaIdSalasPost(
        empresaId: empresa,
        salaNova: SalaNova(
          (b) => b
            ..unidadeId = unidadeId
            ..codigo = codigo
            ..nome = dados['nome'],
        ),
      );
    }, sucesso: 'Sala criada.');
    ref.invalidate(salasDoInventarioProvider(inventarioId));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final salas = ref.watch(salasDoInventarioProvider(inventarioId));
    // A caixa de faltas é do gestor.
    final perfil = ref.watch(sessaoProvider).usuario?.perfil;
    final gestor = perfil == Perfil.gestor;
    final faltas = gestor
        ? ref
              .watch(faltasDoInventarioProvider(inventarioId))
              .value
              ?.fold<int>(0, (soma, f) => soma + f.pendencias.length)
        : null;
    final criaSala = empresaId != null && fazGestao(perfil);
    return Scaffold(
      drawer: comMenu ? const MenuApp() : null,
      floatingActionButton: criaSala
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: const Text('Nova sala'),
              onPressed: () => _novaSala(context, ref),
            )
          : null,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Salas'),
            Text(nomeInventario, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        actions: [
          if (criaSala)
            IconButton(
              tooltip: 'Unidades e salas',
              icon: const Icon(Icons.apartment),
              onPressed: () async {
                await context.push(
                  Uri(
                    path: '/empresas/$empresaId/estrutura',
                    queryParameters: {'nome': nomeInventario},
                  ).toString(),
                );
                ref.invalidate(salasDoInventarioProvider(inventarioId));
              },
            ),
          if (fazGestao(perfil))
            IconButton(
              tooltip: 'Relatório',
              icon: const Icon(Icons.assessment_outlined),
              onPressed: () async {
                await context.push(
                  Uri(
                    path: '/inventarios/$inventarioId/relatorio',
                    queryParameters: {'nome': nomeInventario},
                  ).toString(),
                );
                ref.invalidate(salasDoInventarioProvider(inventarioId));
              },
            ),
          if (gestor)
            IconButton(
              tooltip: 'Caixa de faltas',
              icon: Badge(
                isLabelVisible: (faltas ?? 0) > 0,
                label: Text('${faltas ?? 0}'),
                child: const Icon(Icons.inbox_outlined),
              ),
              onPressed: () async {
                await context.push('/inventarios/$inventarioId/faltas');
                ref.invalidate(faltasDoInventarioProvider(inventarioId));
                ref.invalidate(salasDoInventarioProvider(inventarioId));
              },
            ),
        ],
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
              return ListaVazia(
                criaSala
                    ? 'Nenhuma sala ainda. Toque em "Nova sala" para criar a '
                          'primeira.'
                    : 'Nenhuma sala cadastrada.',
              );
            }
            final fechadas = lista
                .where((s) => s.situacao == SalaPainelSituacaoEnum.fechada)
                .length;
            return ListView.separated(
              padding: EdgeInsets.only(bottom: criaSala ? 88 : 0),
              itemCount: lista.length + 1,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                if (i == 0) {
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fechadas == lista.length
                              ? 'Todas as ${lista.length} salas foram fechadas'
                              : '$fechadas de ${lista.length} salas fechadas',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: fechadas / lista.length,
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    ),
                  );
                }
                final sala = lista[i - 1];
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

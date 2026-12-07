import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/menu.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import 'dados.dart';

class TelaInventarios extends ConsumerWidget {
  const TelaInventarios({
    super.key,
    required this.empresaId,
    required this.nomeEmpresa,
    this.comMenu = false,
  });

  final String empresaId;
  final String nomeEmpresa;

  /// Verdadeiro quando esta é a primeira tela (usuário de uma empresa só).
  final bool comMenu;

  Future<void> _novoInventario(BuildContext context, WidgetRef ref) async {
    final dados = await pedirCampos(
      context,
      titulo: 'Novo inventário',
      confirmar: 'Criar',
      campos: const [
        CampoTexto('nome', 'Nome', ajuda: 'Ex.: Inventário 2026 - Matriz'),
      ],
    );
    if (dados == null || !context.mounted) return;
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getInventriosApi()
          .criarInventarioV1EmpresasEmpresaIdInventariosPost(
            empresaId: empresaId,
            inventarioNovo: InventarioNovo((b) => b..nome = dados['nome']),
          ),
      sucesso: 'Inventário criado.',
    );
    ref.invalidate(inventariosProvider(empresaId));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inventarios = ref.watch(inventariosProvider(empresaId));
    final gestao = fazGestao(ref.watch(sessaoProvider).usuario?.perfil);
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Inventários'),
            Text(nomeEmpresa, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        actions: [
          if (gestao)
            IconButton(
              tooltip: 'Unidades e salas',
              icon: const Icon(Icons.meeting_room_outlined),
              onPressed: () => context.push(
                Uri(
                  path: '/empresas/$empresaId/estrutura',
                  queryParameters: {'nome': nomeEmpresa},
                ).toString(),
              ),
            ),
        ],
      ),
      drawer: comMenu ? const MenuApp() : null,
      floatingActionButton: gestao
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: const Text('Novo inventário'),
              onPressed: () => _novoInventario(context, ref),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(inventariosProvider(empresaId).future),
        child: ConteudoAssincrono(
          valor: inventarios,
          aoRepetir: () => ref.invalidate(inventariosProvider(empresaId)),
          construir: (lista) {
            if (lista.isEmpty) {
              return ListaVazia(
                gestao
                    ? 'Esta empresa ainda não tem inventário. Cadastre as '
                          'unidades e salas (ícone da porta, no alto) e crie o '
                          'inventário.'
                    : 'Esta empresa ainda não tem inventário.',
              );
            }
            return ListView.separated(
              padding: EdgeInsets.only(bottom: gestao ? 88 : 0),
              itemCount: lista.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final inv = lista[i];
                return ListTile(
                  leading: const Icon(Icons.fact_check_outlined),
                  title: Text(inv.nome),
                  subtitle: Text(_situacao(inv.situacao)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(
                    Uri(
                      path: '/inventarios/${inv.id}/salas',
                      queryParameters: {'nome': inv.nome},
                    ).toString(),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  static String _situacao(String s) => rotuloCategoria(s);
}

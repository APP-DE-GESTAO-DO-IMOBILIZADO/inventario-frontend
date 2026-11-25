import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/menu.dart';
import '../comum/widgets.dart';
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inventarios = ref.watch(inventariosProvider(empresaId));
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Inventários'),
            Text(nomeEmpresa, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
      drawer: comMenu ? const MenuApp() : null,
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(inventariosProvider(empresaId).future),
        child: ConteudoAssincrono(
          valor: inventarios,
          aoRepetir: () => ref.invalidate(inventariosProvider(empresaId)),
          construir: (lista) {
            if (lista.isEmpty) {
              return const ListaVazia('Esta empresa ainda não tem inventário.');
            }
            return ListView.separated(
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

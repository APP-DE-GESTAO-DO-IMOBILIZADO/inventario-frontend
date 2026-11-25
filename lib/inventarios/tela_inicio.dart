import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/menu.dart';
import '../comum/widgets.dart';
import 'dados.dart';
import 'tela_inventarios.dart';

/// Primeira tela depois do login: as empresas do usuário. Quem tem uma
/// empresa só vai direto para os inventários dela.
class TelaInicio extends ConsumerWidget {
  const TelaInicio({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final empresas = ref.watch(empresasProvider);
    final unica = empresas.value?.length == 1 ? empresas.value!.single : null;
    if (unica != null) {
      return TelaInventarios(
        empresaId: unica.id,
        nomeEmpresa: unica.nome,
        comMenu: true,
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Empresas')),
      drawer: const MenuApp(),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(empresasProvider.future),
        child: ConteudoAssincrono(
          valor: empresas,
          aoRepetir: () => ref.invalidate(empresasProvider),
          construir: (lista) {
            if (lista.isEmpty) {
              return const ListaVazia(
                'Nenhuma empresa vinculada ao seu usuário.',
              );
            }
            return ListView.separated(
              itemCount: lista.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final e = lista[i];
                return ListTile(
                  leading: const Icon(Icons.business),
                  title: Text(e.nome),
                  subtitle: e.ativo ? null : const Text('Desativada'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(
                    Uri(
                      path: '/empresas/${e.id}/inventarios',
                      queryParameters: {'nome': e.nome},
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
}

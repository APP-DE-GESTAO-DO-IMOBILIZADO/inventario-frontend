import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../auth/sessao.dart';

String nomeDoPerfil(Perfil? perfil) => switch (perfil) {
  Perfil.admin => 'Administrador',
  Perfil.gestor => 'Gestor',
  Perfil.inventariante => 'Inventariante',
  _ => '',
};

/// Menu lateral: quem está logado, o perfil e a saída.
class MenuApp extends ConsumerWidget {
  const MenuApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usuario = ref.watch(sessaoProvider).usuario;
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(usuario?.nome ?? ''),
              accountEmail: Text(
                '${usuario?.email ?? ''}\n${nomeDoPerfil(usuario?.perfil)}',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.inventory_2_outlined),
              title: const Text('Inventários'),
              onTap: () {
                Navigator.pop(context);
                context.go('/');
              },
            ),
            ListTile(
              leading: const Icon(Icons.password),
              title: const Text('Trocar senha'),
              onTap: () {
                Navigator.pop(context);
                context.push('/trocar-senha');
              },
            ),
            const Spacer(),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sair'),
              onTap: () => ref.read(sessaoProvider.notifier).sair(),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../auth/sessao.dart';
import '../gestao/dados_gestao.dart';

String nomeDoPerfil(Perfil? perfil) => switch (perfil) {
  Perfil.admin => 'Administrador',
  Perfil.gestor => 'Gestor',
  Perfil.inventariante => 'Inventariante',
  Perfil.fiscal => 'Fiscal',
  _ => '',
};

/// O que cada perfil pode fazer, em uma frase (regra do backend, RF-12).
String descricaoDoPerfil(Perfil perfil) => switch (perfil) {
  Perfil.admin =>
    'Tudo: empresas, usuários de qualquer perfil e todas as empresas.',
  Perfil.gestor =>
    'Nas empresas dele: unidades, salas, inventários, inventariantes e '
        'fiscais. Também faz o trabalho de campo.',
  Perfil.inventariante =>
    'Trabalho de campo nas empresas dele: contagem, leituras, fotos e '
        'fechamento da sala.',
  Perfil.fiscal => 'Só leitura nas empresas dele. Não altera nada.',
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
              leading: const Icon(Icons.chair_outlined),
              title: const Text('Bens'),
              subtitle: const Text('Os bens de cada sala'),
              onTap: () {
                Navigator.pop(context);
                context.push('/bens');
              },
            ),
            if (fazGestao(usuario?.perfil))
              ListTile(
                leading: const Icon(Icons.group_outlined),
                title: const Text('Usuários'),
                onTap: () {
                  Navigator.pop(context);
                  context.push('/usuarios');
                },
              ),
            if (usuario?.perfil == Perfil.admin)
              ListTile(
                leading: const Icon(Icons.history),
                title: const Text('Registros'),
                subtitle: const Text('Quem fez o quê no sistema'),
                onTap: () {
                  Navigator.pop(context);
                  context.push('/registros');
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

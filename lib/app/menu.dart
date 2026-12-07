import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../auth/sessao.dart';
import '../gestao/dados_gestao.dart';
import 'tema.dart';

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

/// Abas da barra de baixo, na ordem dos ramos das rotas.
const _abas = [
  (Icons.today_outlined, Icons.today, 'Hoje'),
  (Icons.grid_view_outlined, Icons.grid_view_rounded, 'Salas'),
  (Icons.inventory_2_outlined, Icons.inventory_2, 'Bens'),
  (Icons.group_outlined, Icons.group, 'Equipe'),
  (Icons.menu, Icons.menu, 'Mais'),
];
const _abaEquipe = 3;

/// Moldura das telas principais: o conteúdo da aba e a barra fixa embaixo.
/// "Equipe" só aparece para quem faz gestão.
class MolduraComAbas extends ConsumerWidget {
  const MolduraComAbas({super.key, required this.navegacao});

  final StatefulNavigationShell navegacao;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gestao = fazGestao(ref.watch(sessaoProvider).usuario?.perfil);
    final visiveis = [
      for (var i = 0; i < _abas.length; i++)
        if (gestao || i != _abaEquipe) i,
    ];
    final atual = visiveis.indexOf(navegacao.currentIndex);
    return Scaffold(
      body: navegacao,
      bottomNavigationBar: NavigationBar(
        selectedIndex: atual < 0 ? 0 : atual,
        onDestinationSelected: (i) => navegacao.goBranch(
          visiveis[i],
          // Tocar na aba em que já está volta para o começo dela.
          initialLocation: visiveis[i] == navegacao.currentIndex,
        ),
        destinations: [
          for (final i in visiveis)
            NavigationDestination(
              icon: Icon(_abas[i].$1),
              selectedIcon: Icon(_abas[i].$2),
              label: _abas[i].$3,
            ),
        ],
      ),
    );
  }
}

/// Aba "Mais": quem está logado, o que não é do dia a dia e a saída.
class TelaMais extends ConsumerWidget {
  const TelaMais({super.key});

  Future<void> _sair(BuildContext context, WidgetRef ref) async {
    final ok = await confirmar(
      context,
      titulo: 'Sair do app?',
      texto: 'Para entrar de novo, use o seu e-mail e a sua senha.',
      acao: 'Sair',
      negar: 'Cancelar',
    );
    if (ok) await ref.read(sessaoProvider.notifier).sair();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usuario = ref.watch(sessaoProvider).usuario;
    final gestao = fazGestao(usuario?.perfil);
    final iniciais = (usuario?.nome ?? '?')
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase())
        .join();
    return Scaffold(
      appBar: AppBar(title: const Text('Mais')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              leading: CircleAvatar(
                backgroundColor: corMarca,
                foregroundColor: Colors.white,
                child: Text(iniciais),
              ),
              title: Text(
                usuario?.nome ?? '',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                '${nomeDoPerfil(usuario?.perfil)} · ${usuario?.email ?? ''}',
              ),
            ),
          ),
          if (gestao) ...[
            const TituloSecao('Gestão'),
            Card(
              child: ListTile(
                leading: const Icon(Icons.history, color: corMarca),
                title: const Text('Registros'),
                subtitle: const Text('Quem fez o quê no sistema'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/registros'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
              child: Text(
                'Relatório, pendências e unidades ficam no alto da lista de '
                'salas de cada empresa.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
          const TituloSecao('Conta'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.password, color: corMarca),
                  title: const Text('Trocar senha'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/trocar-senha'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.logout, color: corAtencao),
                  title: const Text(
                    'Sair',
                    style: TextStyle(color: corAtencao),
                  ),
                  onTap: () => _sair(context, ref),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

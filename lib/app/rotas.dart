import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../auth/sessao.dart';
import '../auth/tela_login.dart';
import '../auth/tela_trocar_senha.dart';
import '../gestao/tela_bens.dart';
import '../gestao/tela_conciliacao.dart';
import '../gestao/tela_concluir.dart';
import '../gestao/tela_planilha.dart';
import '../gestao/tela_estrutura.dart';
import '../gestao/tela_faltas.dart';
import '../gestao/tela_logs.dart';
import '../gestao/tela_relatorio.dart';
import '../gestao/tela_usuarios.dart';
import '../inventarios/dados.dart';
import '../inventarios/tela_hoje.dart';
import '../inventarios/tela_inicio.dart';
import '../inventarios/tela_inventarios.dart';
import '../inventarios/tela_salas.dart';
import '../sala/tela_contagem_manual.dart';
import '../sala/tela_gravar.dart';
import '../sala/tela_orientacoes.dart';
import '../sala/tela_processamento.dart';
import '../sala/tela_sala.dart';
import '../sala/tela_sugestoes.dart';
import 'menu.dart';

/// Navegação do app. Quem não está logado só vê o login; quem está com senha
/// provisória só vê a troca de senha.
final rotasProvider = Provider<GoRouter>((ref) {
  final aviso = ValueNotifier<int>(0);
  ref.listen(sessaoProvider, (_, _) => aviso.value++);
  ref.onDispose(aviso.dispose);

  ChaveSala chave(GoRouterState s) => (
    inventarioId: s.pathParameters['inv']!,
    salaId: s.pathParameters['sala']!,
  );

  return GoRouter(
    refreshListenable: aviso,
    redirect: (context, state) {
      final sessao = ref.read(sessaoProvider);
      final destino = state.matchedLocation;
      switch (sessao.fase) {
        case FaseSessao.carregando:
          return destino == '/abrindo' ? null : '/abrindo';
        case FaseSessao.deslogado:
          return destino == '/login' ? null : '/login';
        case FaseSessao.logado:
          if (sessao.trocarSenha) {
            return destino == '/trocar-senha' ? null : '/trocar-senha';
          }
          if (destino == '/login' || destino == '/abrindo') return '/hoje';
          return null;
      }
    },
    routes: [
      GoRoute(
        path: '/abrindo',
        builder: (_, _) =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      GoRoute(path: '/login', builder: (_, _) => const TelaLogin()),
      GoRoute(
        path: '/trocar-senha',
        builder: (_, _) => const TelaTrocarSenha(),
      ),
      // As quatro abas da barra de baixo. A lista de salas de uma empresa fica
      // dentro da aba Salas, para a barra continuar aparecendo.
      StatefulShellRoute.indexedStack(
        builder: (_, _, navegacao) => MolduraComAbas(navegacao: navegacao),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/hoje', builder: (_, _) => const TelaHoje()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (_, _) => const TelaInicio(),
                routes: [
                  GoRoute(
                    path: 'empresas/:empresa/salas',
                    builder: (_, s) => TelaSalasDaEmpresa(
                      empresaId: s.pathParameters['empresa']!,
                      nomeEmpresa: s.uri.queryParameters['nome'] ?? 'Salas',
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/bens', builder: (_, _) => const TelaBens()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/usuarios',
                builder: (_, _) => const TelaUsuarios(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/mais', builder: (_, _) => const TelaMais()),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/registros',
        builder: (_, s) {
          final q = s.uri.queryParameters;
          final dia = DateTime.tryParse(q['dia'] ?? '');
          final comFiltro = q.keys.any(
            (k) => const {'empresa', 'sala', 'usuario', 'dia'}.contains(k),
          );
          return TelaLogs(
            inicial: comFiltro
                ? (
                    empresaId: q['empresa'],
                    salaId: q['sala'],
                    usuarioId: q['usuario'],
                    acao: null,
                    dia: dia == null
                        ? null
                        : DateTime(dia.year, dia.month, dia.day),
                  )
                : null,
            salaNome: q['salaNome'],
            usuarioNome: q['usuarioNome'],
          );
        },
      ),
      GoRoute(
        path: '/empresas/:empresa/estrutura',
        builder: (_, s) => TelaEstrutura(
          empresaId: s.pathParameters['empresa']!,
          nomeEmpresa: s.uri.queryParameters['nome'] ?? '',
        ),
      ),
      GoRoute(
        path: '/empresas/:empresa/inventarios',
        builder: (_, s) => TelaInventarios(
          empresaId: s.pathParameters['empresa']!,
          nomeEmpresa: s.uri.queryParameters['nome'] ?? 'Inventários',
        ),
      ),
      GoRoute(
        path: '/inventarios/:inv/salas',
        builder: (_, s) => TelaSalas(
          inventarioId: s.pathParameters['inv']!,
          nomeInventario: s.uri.queryParameters['nome'] ?? 'Salas',
        ),
      ),
      GoRoute(
        path: '/inventarios/:inv/relatorio',
        builder: (_, s) => TelaRelatorio(
          inventarioId: s.pathParameters['inv']!,
          nomeInventario: s.uri.queryParameters['nome'] ?? '',
        ),
      ),
      GoRoute(
        path: '/inventarios/:inv/planilha',
        builder: (_, s) => TelaPlanilha(
          inventarioId: s.pathParameters['inv']!,
          nomeInventario: s.uri.queryParameters['nome'] ?? '',
        ),
      ),
      GoRoute(
        path: '/inventarios/:inv/conciliacao',
        builder: (_, s) => TelaConciliacao(
          inventarioId: s.pathParameters['inv']!,
          nomeInventario: s.uri.queryParameters['nome'] ?? '',
        ),
      ),
      GoRoute(
        path: '/inventarios/:inv/concluir',
        builder: (_, s) => TelaConcluirInventario(
          inventarioId: s.pathParameters['inv']!,
          nomeInventario: s.uri.queryParameters['nome'] ?? '',
        ),
      ),
      GoRoute(
        path: '/inventarios/:inv/faltas',
        builder: (_, s) => TelaFaltas(inventarioId: s.pathParameters['inv']!),
      ),
      GoRoute(
        path: '/inventarios/:inv/salas/:sala',
        builder: (_, s) => TelaSala(chave: chave(s)),
        routes: [
          GoRoute(
            path: 'orientacoes',
            builder: (_, s) => TelaOrientacoes(chave: chave(s)),
          ),
          GoRoute(
            path: 'gravar',
            builder: (_, s) => TelaGravar(chave: chave(s)),
          ),
          GoRoute(
            path: 'processar',
            builder: (_, s) => TelaProcessamento(
              chave: chave(s),
              video: s.extra! as VideoGravado,
            ),
          ),
          GoRoute(
            path: 'sugestoes/:analise',
            builder: (_, s) => TelaSugestoes(
              chave: chave(s),
              analiseId: s.pathParameters['analise']!,
            ),
          ),
          GoRoute(
            path: 'manual',
            builder: (_, s) => TelaContagemManual(chave: chave(s)),
          ),
        ],
      ),
    ],
  );
});

/// Caminho da tela de uma sala (e das telas dentro dela).
String caminhoSala(ChaveSala chave, [String resto = '']) =>
    '/inventarios/${chave.inventarioId}/salas/${chave.salaId}'
    '${resto.isEmpty ? '' : '/$resto'}';

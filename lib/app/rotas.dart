import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'tela_inicial.dart';

/// Navegação do app. As telas de cada perfil entram aqui nas próximas etapas.
final rotasProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const TelaInicial()),
    ],
  );
});

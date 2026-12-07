import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/rotas.dart';
import 'app/tema.dart';

void main() {
  runApp(const ProviderScope(child: AppInventario()));
}

class AppInventario extends ConsumerWidget {
  const AppInventario({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Inventário Patrimonial',
      debugShowCheckedModeBanner: false,
      theme: temaDoApp(),
      routerConfig: ref.watch(rotasProvider),
    );
  }
}

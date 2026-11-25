import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/rotas.dart';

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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1F4E79)),
      ),
      routerConfig: ref.watch(rotasProvider),
    );
  }
}

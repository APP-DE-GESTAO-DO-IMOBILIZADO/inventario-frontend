import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/cliente_api.dart';
import '../config/ambiente.dart';

/// Tela provisória da etapa 1: mostra para qual backend o app aponta e testa a
/// conexão. Na etapa 2 ela dá lugar ao login.
class TelaInicial extends ConsumerStatefulWidget {
  const TelaInicial({super.key});

  @override
  ConsumerState<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends ConsumerState<TelaInicial> {
  bool _testando = false;
  String? _resultado;
  bool _ok = false;

  Future<void> _testar() async {
    setState(() {
      _testando = true;
      _resultado = null;
    });
    try {
      final resposta = await ref
          .read(clienteApiProvider)
          .getInfraApi()
          .saudeSaudeGet();
      _ok = true;
      _resultado = 'Backend respondeu: ${resposta.data?.toMap() ?? 'ok'}';
    } on DioException catch (e) {
      _ok = false;
      _resultado = 'Sem conexão com o backend.\n${e.message ?? e.type.name}';
    } finally {
      if (mounted) setState(() => _testando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Inventário Patrimonial')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Backend', style: tema.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(
                Ambiente.apiConfigurada
                    ? Ambiente.apiUrl
                    : 'Não configurado. Gere o app com '
                          '--dart-define=API_URL=http://IP-do-computador:8000',
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: Ambiente.apiConfigurada && !_testando
                    ? _testar
                    : null,
                child: Text(_testando ? 'Testando...' : 'Testar conexão'),
              ),
              if (_resultado != null) ...[
                const SizedBox(height: 24),
                Text(
                  _resultado!,
                  style: TextStyle(
                    color: _ok
                        ? tema.colorScheme.primary
                        : tema.colorScheme.error,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

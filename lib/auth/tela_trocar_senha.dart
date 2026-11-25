import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/erros.dart';
import 'sessao.dart';

/// Troca de senha. É obrigatória no primeiro acesso (senha provisória).
class TelaTrocarSenha extends ConsumerStatefulWidget {
  const TelaTrocarSenha({super.key});

  @override
  ConsumerState<TelaTrocarSenha> createState() => _TelaTrocarSenhaState();
}

class _TelaTrocarSenhaState extends ConsumerState<TelaTrocarSenha> {
  final _form = GlobalKey<FormState>();
  final _atual = TextEditingController();
  final _nova = TextEditingController();
  final _repetida = TextEditingController();
  bool _enviando = false;
  String? _erro;

  @override
  void dispose() {
    _atual.dispose();
    _nova.dispose();
    _repetida.dispose();
    super.dispose();
  }

  Future<void> _trocar() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _enviando = true;
      _erro = null;
    });
    final mensageiro = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(sessaoProvider.notifier)
          .trocarSenha(_atual.text, _nova.text);
      mensageiro.showSnackBar(
        const SnackBar(
          content: Text('Senha trocada. Entre de novo com a senha nova.'),
        ),
      );
    } catch (e) {
      if (mounted) setState(() => _erro = mensagemErro(e));
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final obrigatoria = ref.watch(sessaoProvider).trocarSenha;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trocar senha'),
        actions: [
          if (obrigatoria)
            TextButton(
              onPressed: () => ref.read(sessaoProvider.notifier).sair(),
              child: const Text('Sair'),
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (obrigatoria)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      'Sua senha é provisória. Crie uma senha nova para '
                      'continuar.',
                      style: tema.textTheme.bodyLarge,
                    ),
                  ),
                TextFormField(
                  controller: _atual,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Senha atual',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Informe a senha atual' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nova,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Senha nova',
                    helperText: 'No mínimo 10 caracteres',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v == null || v.length < 10)
                      ? 'A senha precisa de 10 caracteres ou mais'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _repetida,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Repita a senha nova',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      v != _nova.text ? 'As senhas não são iguais' : null,
                ),
                if (_erro != null) ...[
                  const SizedBox(height: 16),
                  Text(_erro!, style: TextStyle(color: tema.colorScheme.error)),
                ],
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _enviando ? null : _trocar,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(_enviando ? 'Trocando...' : 'Trocar senha'),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Depois da troca, o app pede o login de novo.',
                  style: tema.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

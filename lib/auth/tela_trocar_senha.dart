import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/erros.dart';
import '../app/tema.dart';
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
    final sessao = ref.watch(sessaoProvider);
    final obrigatoria = sessao.trocarSenha;
    final vence = sessao.usuario?.senhaProvisoriaVenceEm?.toLocal();
    String dois(int n) => n.toString().padLeft(2, '0');
    final nova = _nova.text;
    final regras = [
      (nova.length >= 10, '10 letras ou mais'),
      (nova.isNotEmpty && nova == _repetida.text, 'igual nas duas'),
    ];
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !obrigatoria,
        title: Text(obrigatoria ? 'Criar sua senha' : 'Trocar senha'),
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
                if (obrigatoria) ...[
                  Faixa(
                    texto:
                        'Primeiro acesso: crie a sua senha.'
                        '${vence == null ? '' : ' A senha provisória vale até ${dois(vence.day)}/${dois(vence.month)}.'}',
                    icone: Icons.key_outlined,
                    cor: corMarca,
                    fundo: const Color(0xFFE8F0F8),
                  ),
                  const SizedBox(height: 20),
                ],
                TextFormField(
                  controller: _atual,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: obrigatoria
                        ? 'Senha provisória (a que você recebeu)'
                        : 'Senha atual',
                    prefixIcon: const Icon(Icons.lock_outline),
                  ),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Informe a senha atual' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nova,
                  obscureText: true,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Senha nova',
                    prefixIcon: Icon(Icons.key_outlined),
                  ),
                  validator: (v) => (v == null || v.length < 10)
                      ? 'A senha precisa de 10 caracteres ou mais'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _repetida,
                  obscureText: true,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Repita a senha nova',
                    prefixIcon: Icon(Icons.key_outlined),
                  ),
                  validator: (v) =>
                      v != _nova.text ? 'As senhas não são iguais' : null,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 14,
                  children: [
                    for (final (ok, texto) in regras)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            ok ? Icons.check_circle : Icons.circle_outlined,
                            size: 18,
                            color: ok ? corVerificada : const Color(0xFF9AA5B1),
                          ),
                          const SizedBox(width: 4),
                          Text(texto),
                        ],
                      ),
                  ],
                ),
                if (_erro != null) ...[
                  const SizedBox(height: 16),
                  Text(_erro!, style: TextStyle(color: tema.colorScheme.error)),
                ],
                const SizedBox(height: 24),
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(54),
                  ),
                  onPressed: _enviando ? null : _trocar,
                  child: Text(
                    _enviando
                        ? 'Salvando...'
                        : obrigatoria
                        ? 'Salvar senha'
                        : 'Trocar senha',
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Depois de trocar, entre de novo com a senha nova. Os outros '
                  'aparelhos saem da conta.',
                  textAlign: TextAlign.center,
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

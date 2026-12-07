import 'package:flutter/material.dart';

import '../inventarios/dados.dart';

/// Botões de menos e mais em volta da quantidade. Tocar no número abre a
/// digitação.
class SeletorQuantidade extends StatelessWidget {
  const SeletorQuantidade({
    super.key,
    required this.valor,
    required this.aoMudar,
  });

  final int valor;
  final ValueChanged<int> aoMudar;

  static const maximo = 10000;

  Future<void> _digitar(BuildContext context) async {
    final campo = TextEditingController(text: '$valor');
    final novo = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quantidade'),
        content: TextField(
          controller: campo,
          autofocus: true,
          keyboardType: TextInputType.number,
          onSubmitted: (t) => Navigator.pop(context, int.tryParse(t.trim())),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(context, int.tryParse(campo.text.trim())),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (novo != null && novo >= 0 && novo <= maximo) aoMudar(novo);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _BotaoRedondo(
          tooltip: 'Diminuir',
          icone: Icons.remove,
          aoTocar: valor > 0 ? () => aoMudar(valor - 1) : null,
        ),
        InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => _digitar(context),
          child: SizedBox(
            width: 44,
            height: 40,
            child: Center(
              child: Text(
                '$valor',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: valor == 0 ? const Color(0xFF8A94A0) : null,
                ),
              ),
            ),
          ),
        ),
        _BotaoRedondo(
          tooltip: 'Aumentar',
          icone: Icons.add,
          aoTocar: valor < maximo ? () => aoMudar(valor + 1) : null,
        ),
      ],
    );
  }
}

/// Botão redondo com contorno fino (menos e mais).
class _BotaoRedondo extends StatelessWidget {
  const _BotaoRedondo({
    required this.tooltip,
    required this.icone,
    required this.aoTocar,
  });

  final String tooltip;
  final IconData icone;
  final VoidCallback? aoTocar;

  @override
  Widget build(BuildContext context) {
    return IconButton.outlined(
      tooltip: tooltip,
      onPressed: aoTocar,
      style: IconButton.styleFrom(
        side: const BorderSide(color: Color(0xFFC9D3DD)),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F4E79),
      ),
      icon: Icon(icone, size: 20),
    );
  }
}

/// Mostra a regra do que conta como UM bem da categoria.
void mostrarRegra(BuildContext context, String titulo, Categoria? categoria) {
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(titulo),
      content: Text(
        categoria?.regra ?? 'Regra indisponível sem conexão com o servidor.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Entendi'),
        ),
      ],
    ),
  );
}

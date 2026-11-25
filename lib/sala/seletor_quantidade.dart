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
        IconButton.filledTonal(
          tooltip: 'Diminuir',
          onPressed: valor > 0 ? () => aoMudar(valor - 1) : null,
          icon: const Icon(Icons.remove),
        ),
        InkWell(
          onTap: () => _digitar(context),
          child: SizedBox(
            width: 56,
            child: Text(
              '$valor',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
        IconButton.filledTonal(
          tooltip: 'Aumentar',
          onPressed: valor < maximo ? () => aoMudar(valor + 1) : null,
          icon: const Icon(Icons.add),
        ),
      ],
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

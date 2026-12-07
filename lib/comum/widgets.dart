import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/erros.dart';

/// Mostra o carregamento, o erro (com "Tentar de novo") ou o conteúdo.
class ConteudoAssincrono<T> extends StatelessWidget {
  const ConteudoAssincrono({
    super.key,
    required this.valor,
    required this.aoRepetir,
    required this.construir,
  });

  final AsyncValue<T> valor;
  final VoidCallback aoRepetir;
  final Widget Function(T dados) construir;

  @override
  Widget build(BuildContext context) {
    return valor.when(
      skipLoadingOnRefresh: true,
      data: construir,
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (erro, _) =>
          MensagemErro(texto: mensagemErro(erro), aoRepetir: aoRepetir),
    );
  }
}

class MensagemErro extends StatelessWidget {
  const MensagemErro({super.key, required this.texto, this.aoRepetir});

  final String texto;
  final VoidCallback? aoRepetir;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 40,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(texto, textAlign: TextAlign.center),
            if (aoRepetir != null) ...[
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: aoRepetir,
                child: const Text('Tentar de novo'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ListaVazia extends StatelessWidget {
  const ListaVazia(this.texto, {super.key});

  final String texto;

  @override
  Widget build(BuildContext context) {
    // ListView para o "puxar para atualizar" funcionar mesmo sem itens.
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.all(32),
          child: Text(texto, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}

/// Categorias cujo nome na tela não sai só de trocar o sublinhado por espaço
/// (acento e sigla). Categoria nova no backend continua aparecendo, sem acento.
const _rotulosCategoria = <String, String>{
  'armario': 'Armário',
  'cpu': 'CPU',
  'projetor_tv': 'Projetor ou TV',
  'eletrodomestico': 'Eletrodoméstico',
};

/// Nome de categoria para a tela: `ar_condicionado` vira "Ar condicionado".
String rotuloCategoria(String categoria) {
  final conhecido = _rotulosCategoria[categoria.trim().toLowerCase()];
  if (conhecido != null) return conhecido;
  final texto = categoria.replaceAll('_', ' ').trim();
  if (texto.isEmpty) return categoria;
  return texto[0].toUpperCase() + texto.substring(1);
}

void avisar(BuildContext context, String texto) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
}

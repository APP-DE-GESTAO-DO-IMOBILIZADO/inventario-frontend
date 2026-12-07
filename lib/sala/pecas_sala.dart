import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/rotas.dart';
import '../app/tema.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';

/// Chave guardada no aparelho quando a pessoa marca "Não mostrar de novo" nas
/// dicas de filmagem.
const chavePularOrientacoes = 'pular_orientacoes';

/// Abre a filmagem da sala: as dicas antes, a não ser que a pessoa tenha
/// pedido para não ver mais (aí vai direto para a câmera). Volta quando a
/// pessoa sai do fluxo.
Future<void> irParaFilmar(
  BuildContext context,
  WidgetRef ref,
  ChaveSala chave,
) async {
  String? pular;
  try {
    pular = await ref
        .read(armazenamentoSeguroProvider)
        .read(key: chavePularOrientacoes);
  } catch (_) {
    // Sem acesso ao cofre do aparelho: mostra as dicas.
  }
  if (!context.mounted) return;
  await context.push(
    caminhoSala(chave, pular == '1' ? 'gravar' : 'orientacoes'),
  );
}

/// "2 × Monitor, 1 × Mesa".
String listarItens(Map<String, int> itens) => itens.entries
    .map((e) => '${e.value} × ${rotuloCategoria(e.key)}')
    .join(', ');

String _dois(int n) => n.toString().padLeft(2, '0');

/// "Hoje, 09:15", "Ontem, 16:30" ou "03/11, 10:42".
String textoDataHora(DateTime quando) {
  final local = quando.toLocal();
  final hora = '${_dois(local.hour)}:${_dois(local.minute)}';
  final dia = DateUtils.dateOnly(local);
  final hoje = DateUtils.dateOnly(DateTime.now());
  if (dia == hoje) return 'Hoje, $hora';
  if (dia == hoje.subtract(const Duration(days: 1))) return 'Ontem, $hora';
  return '${_dois(local.day)}/${_dois(local.month)}, $hora';
}

/// Tom de um cartão de situação.
enum TomCartao { verde, vermelho, amarelo, azul }

/// Cartão de situação no alto de uma tela: ícone, título, explicação e, se
/// vier, uma fileira de botões pequenos.
class CartaoSituacao extends StatelessWidget {
  const CartaoSituacao({
    super.key,
    required this.tom,
    required this.icone,
    required this.titulo,
    this.texto,
    this.acoes = const [],
    this.carregando = false,
  });

  final TomCartao tom;
  final IconData icone;
  final String titulo;
  final String? texto;
  final List<Widget> acoes;

  /// Troca o ícone por um círculo girando.
  final bool carregando;

  @override
  Widget build(BuildContext context) {
    final (cor, fundo, borda, corTitulo) = switch (tom) {
      TomCartao.verde => (
        corVerificada,
        const Color(0xFFE7F4E8),
        const Color(0xFFBFE0C2),
        const Color(0xFF1B5E20),
      ),
      TomCartao.vermelho => (
        corAtencao,
        const Color(0xFFFFF8F8),
        const Color(0xFFF2B8B8),
        const Color(0xFF1B232C),
      ),
      TomCartao.amarelo => (
        corAndamento,
        const Color(0xFFFFF8EC),
        const Color(0xFFF3D9A8),
        const Color(0xFF1B232C),
      ),
      TomCartao.azul => (
        corMarca,
        Colors.white,
        corBorda,
        const Color(0xFF1B232C),
      ),
    };
    return Card(
      color: fundo,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: borda),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (carregando)
                  const Padding(
                    padding: EdgeInsets.all(2),
                    child: SizedBox.square(
                      dimension: 22,
                      child: CircularProgressIndicator(strokeWidth: 3),
                    ),
                  )
                else
                  Icon(icone, color: cor, size: 26),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titulo,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: corTitulo,
                        ),
                      ),
                      if (texto != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          texto!,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            if (acoes.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(spacing: 8, runSpacing: 8, children: acoes),
            ],
          ],
        ),
      ),
    );
  }
}

/// Botão pequeno dos cartões de situação.
class BotaoPequeno extends StatelessWidget {
  const BotaoPequeno({
    super.key,
    required this.texto,
    required this.icone,
    required this.aoTocar,
    this.contorno = false,
  });

  final String texto;
  final IconData icone;
  final VoidCallback aoTocar;

  /// Com contorno em vez de fundo claro.
  final bool contorno;

  @override
  Widget build(BuildContext context) {
    const tamanho = Size(0, 36);
    const padding = EdgeInsets.symmetric(horizontal: 14);
    return contorno
        ? OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: tamanho,
              padding: padding,
              backgroundColor: Colors.white,
            ),
            onPressed: aoTocar,
            icon: Icon(icone, size: 18),
            label: Text(texto),
          )
        : FilledButton.tonalIcon(
            style: FilledButton.styleFrom(
              minimumSize: tamanho,
              padding: padding,
            ),
            onPressed: aoTocar,
            icon: Icon(icone, size: 18),
            label: Text(texto),
          );
  }
}

/// Área fixa embaixo da tela, branca com borda em cima, com o botão principal.
class RodapeAcoes extends StatelessWidget {
  const RodapeAcoes({super.key, required this.filhos});

  final List<Widget> filhos;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: corBorda)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, f) in filhos.indexed) ...[
                if (i > 0) const SizedBox(height: 8),
                f,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Frase no rodapé quando não há nada para fazer.
class NotaRodape extends StatelessWidget {
  const NotaRodape(this.texto, {super.key, this.icone = Icons.info_outline});

  final String texto;
  final IconData icone;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icone, size: 18, color: const Color(0xFF66717D)),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              texto,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF4A5562)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Ícone grande dentro de um círculo claro (telas vazias e de erro).
class IconeRedondo extends StatelessWidget {
  const IconeRedondo({
    super.key,
    required this.icone,
    this.cor = corMarca,
    this.fundo = const Color(0xFFE8EDF2),
    this.tamanho = 64,
  });

  final IconData icone;
  final Color cor;
  final Color fundo;
  final double tamanho;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(color: fundo, shape: BoxShape.circle),
      child: Icon(icone, color: cor, size: tamanho * .48),
    );
  }
}

/// Quadradinho no lugar da foto do bem, quando não há foto.
class IconeBem extends StatelessWidget {
  const IconeBem({super.key, required this.semPlaqueta, this.tamanho = 44});

  final bool semPlaqueta;
  final double tamanho;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(
        color: const Color(0xFFE8EDF2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        semPlaqueta ? Icons.label_off_outlined : Icons.qr_code_2,
        color: const Color(0xFF66717D),
      ),
    );
  }
}

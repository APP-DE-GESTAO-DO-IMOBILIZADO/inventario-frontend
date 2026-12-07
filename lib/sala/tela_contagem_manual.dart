import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../api/cliente_api.dart';
import '../api/conversoes.dart';
import '../api/erros.dart';
import '../app/tema.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import 'pecas_sala.dart';
import 'seletor_quantidade.dart';

/// Contagem digitada pela pessoa, sem IA.
class TelaContagemManual extends ConsumerStatefulWidget {
  const TelaContagemManual({super.key, required this.chave});

  final ChaveSala chave;

  @override
  ConsumerState<TelaContagemManual> createState() => _TelaContagemManualState();
}

class _TelaContagemManualState extends ConsumerState<TelaContagemManual> {
  final Map<String, int> _quantidades = {};
  bool _enviando = false;

  int get _total => _quantidades.values.fold(0, (a, b) => a + b);

  Future<void> _enviar() async {
    final contagem = {
      for (final e in _quantidades.entries)
        if (e.value > 0) e.key: e.value,
    };
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Registrar a contagem?'),
        content: Text(
          contagem.isEmpty
              ? 'Você vai registrar a sala SEM nenhum bem.'
              : '$_total bem(ns) em ${contagem.length} categoria(s). '
                    'Depois de registrada, mudanças viram ajustes com motivo.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Voltar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Registrar'),
          ),
        ],
      ),
    );
    if (confirmou != true || !mounted) return;

    setState(() => _enviando = true);
    try {
      await ref
          .read(clienteApiProvider)
          .getCampoApi()
          .registrarContagemV1InventariosInventarioIdSalasSalaIdContagemPost(
            inventarioId: widget.chave.inventarioId,
            salaId: widget.chave.salaId,
            dados: corpoContagemManual(contagem),
          );
      ref.invalidate(estadoSalaProvider(widget.chave));
      if (!mounted) return;
      avisar(context, 'Contagem registrada.');
      context.pop();
    } catch (e) {
      if (mounted) avisar(context, mensagemErro(e));
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categorias = ref.watch(categoriasProvider);
    final estado = ref.watch(estadoSalaProvider(widget.chave)).value;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Contar à mão'),
            if (estado != null)
              Text(
                '${estado.sala.codigo} · ${estado.sala.nome}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
          ],
        ),
      ),
      body: ConteudoAssincrono(
        valor: categorias,
        aoRepetir: () => ref.invalidate(categoriasProvider),
        construir: (lista) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            const TituloSecao('Quantos de cada tem na sala?'),
            Card(
              child: Column(
                children: [
                  for (final (i, c) in lista.indexed) ...[
                    if (i > 0) const Divider(height: 1),
                    InkWell(
                      onTap: () =>
                          mostrarRegra(context, rotuloCategoria(c.nome), c),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    rotuloCategoria(c.nome),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    c.regra,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            SeletorQuantidade(
                              valor: _quantidades[c.nome] ?? 0,
                              aoMudar: (v) =>
                                  setState(() => _quantidades[c.nome] = v),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
              child: Text(
                'Toque no nome para ver a regra inteira.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: RodapeAcoes(
        filhos: [
          FilledButton(
            onPressed: _enviando || !categorias.hasValue ? null : _enviar,
            child: Text(
              _enviando
                  ? 'Registrando...'
                  : (_total == 1
                        ? 'Registrar 1 bem'
                        : 'Registrar $_total bens'),
            ),
          ),
        ],
      ),
    );
  }
}

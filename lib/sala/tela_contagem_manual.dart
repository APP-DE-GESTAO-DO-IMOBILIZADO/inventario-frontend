import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../api/cliente_api.dart';
import '../api/conversoes.dart';
import '../api/erros.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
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
    return Scaffold(
      appBar: AppBar(title: const Text('Contagem manual')),
      body: ConteudoAssincrono(
        valor: categorias,
        aoRepetir: () => ref.invalidate(categoriasProvider),
        construir: (lista) => ListView.separated(
          padding: const EdgeInsets.only(bottom: 96),
          itemCount: lista.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, i) {
            final c = lista[i];
            return ListTile(
              title: Text(rotuloCategoria(c.nome)),
              subtitle: Text(
                c.regra,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () => mostrarRegra(context, rotuloCategoria(c.nome), c),
              trailing: SeletorQuantidade(
                valor: _quantidades[c.nome] ?? 0,
                aoMudar: (v) => setState(() => _quantidades[c.nome] = v),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: _enviando || !categorias.hasValue ? null : _enviar,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                _enviando
                    ? 'Registrando...'
                    : 'Registrar contagem ($_total bem(ns))',
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../app/tema.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import 'dados_gestao.dart';
import 'tela_conciliacao.dart';
import 'tela_faltas.dart';

/// Unidades já fechadas neste inventário.
final _unidadesFechadasProvider = FutureProvider.autoDispose
    .family<List<UnidadeFechadaInfo>, String>((ref, inventarioId) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getInventriosApi()
          .unidadesFechadasV1InventariosInventarioIdUnidadesFechadasGet(
            inventarioId: inventarioId,
          );
      return r.data!.toList();
    });

String _data(DateTime d) {
  final l = d.toLocal();
  String dois(int n) => n.toString().padLeft(2, '0');
  return '${dois(l.day)}/${dois(l.month)}/${l.year}';
}

/// Lista do que falta antes de concluir e o botão de concluir. A regra do
/// servidor: todas as salas ativas fechadas. O resto é aviso.
class TelaConcluirInventario extends ConsumerStatefulWidget {
  const TelaConcluirInventario({
    super.key,
    required this.inventarioId,
    required this.nomeInventario,
  });

  final String inventarioId;
  final String nomeInventario;

  @override
  ConsumerState<TelaConcluirInventario> createState() =>
      _TelaConcluirInventarioState();
}

class _TelaConcluirInventarioState
    extends ConsumerState<TelaConcluirInventario> {
  bool _concluindo = false;

  String get _id => widget.inventarioId;

  Future<void> _atualizar() async {
    ref.invalidate(inventarioPorIdProvider(_id));
    ref.invalidate(_unidadesFechadasProvider(_id));
    ref.invalidate(faltasDoInventarioProvider(_id));
    ref.invalidate(conciliacaoProvider(_id));
    ref.invalidate(salasDoInventarioProvider(_id));
    await ref.read(salasDoInventarioProvider(_id).future);
  }

  Future<void> _concluir() async {
    final ok = await confirmar(
      context,
      titulo: 'Concluir inventário?',
      texto:
          'Depois de concluído, nenhuma sala aceita mudança: nem leitura, '
          'nem contagem, nem reabertura. Não dá para desfazer.',
      acao: 'Concluir',
    );
    if (!ok || !mounted) return;
    setState(() => _concluindo = true);
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getInventriosApi()
          .concluirV1InventariosInventarioIdConcluirPost(inventarioId: _id),
      sucesso: 'Inventário concluído.',
    );
    if (!mounted) return;
    setState(() => _concluindo = false);
    ref.invalidate(inventarioPorIdProvider(_id));
    ref.invalidate(salasDoInventarioProvider(_id));
  }

  @override
  Widget build(BuildContext context) {
    final inventario = ref.watch(inventarioPorIdProvider(_id));
    final salas = ref.watch(salasDoInventarioProvider(_id));
    final inv = inventario.value;
    final concluido = inv?.situacao == 'concluido';
    final lista = salas.value;
    final podeConcluir =
        inv != null &&
        !concluido &&
        lista != null &&
        lista.isNotEmpty &&
        lista.every((s) => s.situacao == SalaPainelSituacaoEnum.fechada);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Concluir inventário'),
            Text(
              widget.nomeInventario,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _atualizar,
        child: ConteudoAssincrono(
          valor: inventario,
          aoRepetir: () => ref.invalidate(inventarioPorIdProvider(_id)),
          construir: (inv) => inv.situacao == 'concluido'
              ? _Concluido(inv)
              : ConteudoAssincrono(
                  valor: salas,
                  aoRepetir: () =>
                      ref.invalidate(salasDoInventarioProvider(_id)),
                  construir: (lista) => _Lista(inventario: inv, salas: lista),
                ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!concluido)
                FilledButton.icon(
                  onPressed: podeConcluir && !_concluindo ? _concluir : null,
                  icon: _concluindo
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.flag_outlined),
                  label: const Text('Concluir inventário'),
                ),
              TextButton.icon(
                onPressed: () => baixarExportacao(context, ref, _id),
                icon: const Icon(Icons.file_download_outlined),
                label: const Text('Baixar a exportação completa'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Lista extends ConsumerWidget {
  const _Lista({required this.inventario, required this.salas});

  final InventarioSaida inventario;
  final List<SalaPainel> salas;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = inventario.id;
    final total = salas.length;
    final fechadas = salas
        .where((s) => s.situacao == SalaPainelSituacaoEnum.fechada)
        .length;
    final todas = total > 0 && fechadas == total;

    final unidades = ref.watch(unidadesProvider(inventario.empresaId));
    final unidadesFechadas = ref.watch(_unidadesFechadasProvider(id));
    final faltas = ref.watch(faltasDoInventarioProvider(id));
    final temBase = inventario.baseSha256 != null;
    final conciliacao = temBase ? ref.watch(conciliacaoProvider(id)) : null;

    // Unidades: só conta as que têm sala no inventário.
    final idsComSala = {for (final s in salas) s.unidadeId};
    final totalUnidades = unidades.value
        ?.where((u) => idsComSala.contains(u.id))
        .length;
    final nFechadas = unidadesFechadas.value
        ?.where((f) => idsComSala.contains(f.unidadeId))
        .length;

    final pendencias = faltas.value?.fold<int>(
      0,
      (soma, f) => soma + f.pendencias.length,
    );

    final numeros = conciliacao?.value == null
        ? null
        : tresNumeros(conciliacao!.value!);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Center(
          child: SizedBox.square(
            dimension: 140,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: total == 0 ? 0 : fechadas / total,
                  strokeWidth: 10,
                  backgroundColor: corBorda,
                  color: todas ? corVerificada : corAndamento,
                  strokeCap: StrokeCap.round,
                ),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$fechadas/$total',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Text(
                        'salas',
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          total == 0
              ? 'Este inventário ainda não tem salas'
              : todas
              ? 'Todas as salas foram verificadas'
              : total - fechadas == 1
              ? 'Falta verificar 1 sala'
              : 'Falta verificar ${total - fechadas} salas',
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        const SizedBox(height: 6),
        const Text(
          'Concluir encerra o inventário: nenhuma sala aceita mudança depois.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black54),
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              _Item(
                ok: todas,
                texto: todas
                    ? 'Todas as salas fechadas'
                    : '$fechadas de $total salas fechadas',
                detalhe: todas ? null : 'Obrigatório para concluir',
              ),
              _Item(
                ok: totalUnidades != null && nFechadas == totalUnidades,
                carregando: totalUnidades == null || nFechadas == null,
                texto: totalUnidades == null || nFechadas == null
                    ? 'Unidades fechadas'
                    : '$nFechadas de $totalUnidades unidades fechadas',
              ),
              _Item(
                ok: pendencias == 0,
                carregando: pendencias == null && !faltas.hasError,
                texto: pendencias == null
                    ? 'Pendências em aberto'
                    : pendencias == 0
                    ? 'Nenhuma pendência em aberto'
                    : pendencias == 1
                    ? '1 pendência em aberto'
                    : '$pendencias pendências em aberto',
              ),
              _Item(
                ok: temBase && numeros != null,
                carregando:
                    temBase && numeros == null && !conciliacao!.hasError,
                texto: temBase ? 'Conciliação gerada' : 'Conciliação',
                detalhe: !temBase
                    ? 'A planilha do cliente não foi importada'
                    : numeros == null
                    ? null
                    : '${numeros.naoAchados} não achados · '
                          '${numeros.foraDaBase} fora da base',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({
    required this.ok,
    required this.texto,
    this.detalhe,
    this.carregando = false,
  });

  final bool ok;
  final bool carregando;
  final String texto;
  final String? detalhe;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: carregando
          ? const SizedBox.square(
              dimension: 22,
              child: Padding(
                padding: EdgeInsets.all(3),
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          : Icon(
              ok ? Icons.check_circle : Icons.schedule,
              color: ok ? corVerificada : corAndamento,
            ),
      title: Text(texto),
      subtitle: detalhe == null ? null : Text(detalhe!),
    );
  }
}

class _Concluido extends StatelessWidget {
  const _Concluido(this.inventario);

  final InventarioSaida inventario;

  @override
  Widget build(BuildContext context) {
    final quando = inventario.concluidoEm;
    return ListView(
      padding: const EdgeInsets.all(32),
      children: [
        const SizedBox(height: 40),
        const Icon(Icons.verified, size: 72, color: corVerificada),
        const SizedBox(height: 16),
        Text(
          'Inventário concluído',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          quando == null
              ? 'Nenhuma sala aceita mudança agora.'
              : 'Concluído em ${_data(quando)}. Nenhuma sala aceita mudança '
                    'agora.',
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

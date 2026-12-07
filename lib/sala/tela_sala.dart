import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/baixar.dart';
import '../api/cliente_api.dart';
import '../api/conversoes.dart';
import '../app/rotas.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import '../inventarios/dados.dart';
import 'bens_da_sala.dart';

/// Situação de uma sala no inventário: contagem, leituras e pendências.
/// Sem contagem ainda, oferece filmar a sala (IA) ou contar manualmente.
class TelaSala extends ConsumerWidget {
  const TelaSala({super.key, required this.chave});

  final ChaveSala chave;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estado = ref.watch(estadoSalaProvider(chave));
    return Scaffold(
      appBar: AppBar(
        title: Text(
          estado.value == null
              ? 'Sala'
              : '${estado.value!.sala.codigo} · ${estado.value!.sala.nome}',
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () {
          ref.invalidate(analisesDaSalaProvider(chave));
          return ref.refresh(estadoSalaProvider(chave).future);
        },
        child: ConteudoAssincrono(
          valor: estado,
          aoRepetir: () => ref.invalidate(estadoSalaProvider(chave)),
          construir: (e) => _Corpo(chave: chave, estado: e),
        ),
      ),
    );
  }
}

class _Corpo extends ConsumerWidget {
  const _Corpo({required this.chave, required this.estado});

  final ChaveSala chave;
  final EstadoSala estado;

  /// Fecha a sala. Bem contado e não registrado um a um não impede: a pessoa
  /// confirma e a diferença fica anotada no relatório da sala.
  Future<void> _fechar(
    BuildContext context,
    WidgetRef ref,
    List<PendenciaSaida> abertas,
  ) async {
    final exigemAcao = abertas
        .where((p) => p.tipo != 'falta_registro')
        .toList();
    if (exigemAcao.isNotEmpty) {
      avisar(context, 'Resolva antes de fechar: ${exigemAcao.first.mensagem}');
      return;
    }
    final semRegistro = abertas.fold<int>(
      0,
      (soma, p) => soma + (p.quantidade ?? 0),
    );
    final ok = await confirmar(
      context,
      titulo: 'Fechar a sala?',
      texto: semRegistro == 0
          ? 'Depois de fechada, a sala não aceita mais alterações.'
          : '$semRegistro bem(ns) foram contados, mas não registrados um a '
                'um. A sala fecha só com a contagem e isso fica anotado no '
                'relatório. Depois de fechada, ela não aceita mais '
                'alterações.',
      acao: 'Fechar sala',
    );
    if (!ok || !context.mounted) return;
    final api = ref.read(clienteApiProvider).getCampoApi();
    await tentar(context, () async {
      for (final p in abertas) {
        await api
            .justificarV1InventariosInventarioIdSalasSalaIdJustificativasPost(
              inventarioId: chave.inventarioId,
              salaId: chave.salaId,
              justificativaEntrada: JustificativaEntrada(
                (b) => b
                  ..chavePendencia = p.chave
                  ..codigo = 'outro'
                  ..texto =
                      'Conferido só pela contagem, sem registro individual '
                      'dos bens.',
              ),
            );
      }
      await api.fecharV1InventariosInventarioIdSalasSalaIdFecharPost(
        inventarioId: chave.inventarioId,
        salaId: chave.salaId,
        fecharSala: FecharSala(),
      );
    }, sucesso: 'Sala fechada.');
    ref.invalidate(estadoSalaProvider(chave));
  }

  /// Tira da contagem o que foi contado a mais (ex.: a IA viu um armário que
  /// não está na sala). A contagem da categoria desce para o que está registrado.
  Future<void> _tirarDaContagem(
    BuildContext context,
    WidgetRef ref,
    PendenciaSaida p,
  ) async {
    final categoria = p.categoria;
    final contado = estado.contagem?.contagem[categoria];
    if (categoria == null || contado == null) return;
    final sobra = p.quantidade ?? 1;
    final nome = rotuloCategoria(categoria);
    final ok = await confirmar(
      context,
      titulo: 'Tirar da contagem?',
      texto:
          'Use quando o bem foi contado mas não está na sala. A contagem de '
          '$nome passa de $contado para ${contado - sobra}. Fica guardado '
          'no registro.',
      acao: 'Tirar',
    );
    if (!ok || !context.mounted) return;
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getCampoApi()
          .ajustarV1InventariosInventarioIdSalasSalaIdContagemAjustesPost(
            inventarioId: chave.inventarioId,
            salaId: chave.salaId,
            ajusteContagem: AjusteContagem(
              (b) => b
                ..categoria = enumDoTexto<AjusteContagemCategoriaEnum>(
                  categoria,
                )
                ..quantidade = contado - sobra
                ..motivo = 'Contado a mais: o bem não está na sala.',
            ),
          ),
      sucesso: 'Contagem de $nome corrigida.',
    );
    ref.invalidate(estadoSalaProvider(chave));
  }

  /// Reabre a sala fechada (admin e gestor), com o motivo gravado no registro.
  Future<void> _reabrir(BuildContext context, WidgetRef ref) async {
    final dados = await pedirCampos(
      context,
      titulo: 'Reabrir a sala',
      confirmar: 'Reabrir',
      campos: [
        CampoTexto(
          'motivo',
          'Motivo',
          ajuda: 'Fica guardado. O relatório antigo não é apagado.',
          validar: (t) =>
              t.length < 10 ? 'Explique em pelo menos 10 letras' : null,
        ),
      ],
    );
    if (dados == null || !context.mounted) return;
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getCampoApi()
          .reabrirV1InventariosInventarioIdSalasSalaIdReabrirPost(
            inventarioId: chave.inventarioId,
            salaId: chave.salaId,
            reabrirSala: ReabrirSala((b) => b..motivo = dados['motivo']),
          ),
      sucesso: 'Sala reaberta.',
    );
    ref.invalidate(estadoSalaProvider(chave));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final contagem = estado.contagem;
    final abertas = estado.pendencias.where((p) => p.aberta).toList();
    final gestao = fazGestao(ref.watch(sessaoProvider).usuario?.perfil);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (estado.fechada)
          Card(
            color: tema.colorScheme.primaryContainer,
            child: const ListTile(
              leading: Icon(Icons.lock),
              title: Text('Sala fechada'),
              subtitle: Text('Não aceita mais alterações.'),
            ),
          ),
        for (final aviso in estado.avisos)
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(aviso),
            ),
          ),
        if (contagem == null && !estado.fechada)
          _SemContagem(chave: chave)
        else if (contagem != null)
          _CartaoContagem(contagem: contagem),
        const SizedBox(height: 8),
        CartaoBens(chave: chave, estado: estado),
        if (abertas.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text('Falta resolver', style: tema.textTheme.titleMedium),
          for (final p in abertas)
            if (p.tipo == 'falta_registro')
              Card(
                child: ListTile(
                  leading: const Icon(Icons.playlist_add),
                  title: Text(
                    'Registrar ${p.quantidade ?? 1} '
                    '${rotuloCategoria(p.categoria ?? '')}',
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Contado, mas ainda sem bem registrado'),
                      Row(
                        children: [
                          TextButton.icon(
                            icon: const Icon(Icons.add),
                            label: const Text('Adicionar'),
                            onPressed: () async {
                              final ok = await adicionarBem(
                                context,
                                chave,
                                categoria: p.categoria,
                              );
                              if (ok) {
                                ref.invalidate(estadoSalaProvider(chave));
                              }
                            },
                          ),
                          TextButton.icon(
                            icon: const Icon(Icons.remove_circle_outline),
                            label: const Text('Não existe'),
                            onPressed: () => _tirarDaContagem(context, ref, p),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            else
              Card(
                child: ListTile(
                  leading: Icon(
                    Icons.warning_amber,
                    color: tema.colorScheme.error,
                  ),
                  title: Text(p.mensagem),
                ),
              ),
        ],
        if (estado.fechada) ...[
          const SizedBox(height: 16),
          FilledButton.tonalIcon(
            onPressed: () => baixarEAbrir(
              context,
              ref,
              caminho:
                  '/v1/inventarios/${chave.inventarioId}/salas/'
                  '${chave.salaId}/relatorio',
              nomeArquivo: 'relatorio-${estado.sala.codigo}.xlsx',
            ),
            icon: const Icon(Icons.description_outlined),
            label: const Text('Baixar relatório da sala'),
          ),
        ],
        if (estado.fechada && gestao) ...[
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _reabrir(context, ref),
            icon: const Icon(Icons.lock_open),
            label: const Text('Reabrir sala'),
          ),
          const SizedBox(height: 16),
        ],
        if (contagem != null && !estado.fechada) ...[
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => _fechar(context, ref, abertas),
            icon: const Icon(Icons.lock_outline),
            label: const Text('Fechar sala'),
          ),
          const SizedBox(height: 16),
        ],
      ],
    );
  }
}

class _SemContagem extends ConsumerWidget {
  const _SemContagem({required this.chave});

  final ChaveSala chave;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final analises = ref.watch(analisesDaSalaProvider(chave)).value ?? [];
    // A análise mais recente que ainda pode virar contagem.
    final ordenadas = [...analises]
      ..sort((a, b) => b.solicitadoEm.compareTo(a.solicitadoEm));
    final pronta = ordenadas
        .where((a) => a.situacao == AnaliseSaidaSituacaoEnum.concluida)
        .firstOrNull;
    final pendente = ordenadas
        .where((a) => a.situacao == AnaliseSaidaSituacaoEnum.pendente)
        .firstOrNull;

    Future<void> ir(String resto) async {
      await context.push(caminhoSala(chave, resto));
      ref.invalidate(estadoSalaProvider(chave));
      ref.invalidate(analisesDaSalaProvider(chave));
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Esta sala ainda não tem contagem',
              style: tema.textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            if (pronta != null) ...[
              FilledButton.icon(
                onPressed: () => ir('revisao/${pronta.id}'),
                icon: const Icon(Icons.rule),
                label: const Text('Revisar a sugestão da IA'),
              ),
              const SizedBox(height: 8),
            ] else if (pendente != null) ...[
              OutlinedButton.icon(
                onPressed: () => ir('revisao/${pendente.id}'),
                icon: const Icon(Icons.hourglass_top),
                label: const Text('Análise em andamento: acompanhar'),
              ),
              const SizedBox(height: 8),
            ],
            if (pronta == null)
              FilledButton.icon(
                onPressed: () => ir('orientacoes'),
                icon: const Icon(Icons.videocam),
                label: const Text('Filmar a sala (contagem por IA)'),
              )
            else
              OutlinedButton.icon(
                onPressed: () => ir('orientacoes'),
                icon: const Icon(Icons.videocam),
                label: const Text('Filmar de novo'),
              ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => ir('manual'),
              icon: const Icon(Icons.edit_note),
              label: const Text('Contar manualmente'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartaoContagem extends StatelessWidget {
  const _CartaoContagem({required this.contagem});

  final ContagemVigente contagem;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final itens = contagem.contagem.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    final total = itens.fold<int>(0, (soma, e) => soma + e.value);
    final porIa = contagem.origem == ContagemVigenteOrigemEnum.ia;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Contagem', style: tema.textTheme.titleMedium),
            Text(
              '${porIa ? 'Sugerida pela IA e revisada' : 'Digitada'} · '
              'versão ${contagem.versao} · $total bem(ns)',
              style: tema.textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            if (itens.isEmpty) const Text('Nenhum bem na sala.'),
            for (final e in itens)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Expanded(child: Text(rotuloCategoria(e.key))),
                    Text('${e.value}', style: tema.textTheme.titleMedium),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

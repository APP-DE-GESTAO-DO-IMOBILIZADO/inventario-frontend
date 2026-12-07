import 'dart:async';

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

/// Resultado completo de uma análise (a lista de análises não traz a contagem).
final _analiseProvider = FutureProvider.autoDispose
    .family<AnaliseSaida, ({ChaveSala chave, String id})>((ref, a) async {
      final r = await ref
          .watch(clienteApiProvider)
          .getIaApi()
          .consultarAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesAnaliseIdGet(
            inventarioId: a.chave.inventarioId,
            salaId: a.chave.salaId,
            analiseId: a.id,
          );
      return r.data!;
    });

/// Algo que foi visto ou contado na sala e ainda não tem bem registrado.
/// [pendencia] vem quando a sala já tem contagem gravada no servidor.
typedef _Sugestao = ({
  String categoria,
  int quantidade,
  PendenciaSaida? pendencia,
});

const _motivoNaoRegistrada =
    'Sugestão não registrada: ficou fora do inventário da sala.';
const _motivoAlemDaSugestao = 'Bem registrado além do que foi sugerido.';

/// A sala no inventário: os bens registrados, o que a IA viu no vídeo (só
/// como sugestão, ninguém é obrigado a responder) e o fechamento.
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

  void _atualizar(WidgetRef ref) {
    ref.invalidate(estadoSalaProvider(chave));
    ref.invalidate(analisesDaSalaProvider(chave));
  }

  Map<String, int> get _registrados {
    final total = <String, int>{};
    for (final bem in estado.leituras) {
      total[bem.categoria] = (total[bem.categoria] ?? 0) + 1;
    }
    return total;
  }

  CampoApi _api(WidgetRef ref) => ref.read(clienteApiProvider).getCampoApi();

  Future<void> _ajustar(
    WidgetRef ref,
    String categoria,
    int quantidade,
    String motivo,
  ) => _api(ref).ajustarV1InventariosInventarioIdSalasSalaIdContagemAjustesPost(
    inventarioId: chave.inventarioId,
    salaId: chave.salaId,
    ajusteContagem: AjusteContagem(
      (b) => b
        ..categoria = enumDoTexto<AjusteContagemCategoriaEnum>(categoria)
        ..quantidade = quantidade
        ..motivo = motivo,
    ),
  );

  /// Dispensa uma sugestão: o bem não existe na sala.
  Future<void> _ignorar(
    BuildContext context,
    WidgetRef ref,
    PendenciaSaida p,
  ) async {
    final categoria = p.categoria;
    final contado = estado.contagem?.contagem[categoria];
    if (categoria == null || contado == null) return;
    await tentar(
      context,
      () => _ajustar(
        ref,
        categoria,
        contado - (p.quantidade ?? 1),
        'Sugestão dispensada: o bem não está na sala.',
      ),
      sucesso: 'Sugestão dispensada.',
    );
    ref.invalidate(estadoSalaProvider(chave));
  }

  /// Fecha a sala com os bens registrados. Sugestão que ninguém registrou não
  /// impede: fica fora do inventário da sala, com o motivo guardado.
  Future<void> _fechar(
    BuildContext context,
    WidgetRef ref, {
    required List<PendenciaSaida> abertas,
    required List<_Sugestao> sugestoes,
    required AnaliseSaida? analise,
  }) async {
    final bloqueios = abertas
        .where((p) => p.tipo != 'falta_registro' && p.tipo != 'contagem_abaixo')
        .toList();
    if (bloqueios.isNotEmpty) {
      avisar(context, 'Resolva antes de fechar: ${bloqueios.first.mensagem}');
      return;
    }
    final sobras = sugestoes.fold<int>(0, (soma, s) => soma + s.quantidade);
    final ok = await confirmar(
      context,
      titulo: 'Fechar a sala?',
      texto: sobras == 0
          ? 'Depois de fechada, a sala não aceita mais alterações.'
          : 'Há $sobras bem(ns) sugerido(s) que não foram registrados. Eles '
                'ficam fora do inventário desta sala. Depois de fechada, ela '
                'não aceita mais alterações.',
      acao: 'Fechar sala',
    );
    if (!ok || !context.mounted) return;

    final api = _api(ref);
    final contagem = estado.contagem;
    await tentar(context, () async {
      if (contagem == null) {
        // Primeira contagem da sala: o que foi registrado é o que vale.
        final registrados = _registrados;
        final sugerido = analise?.contagem?.toMap();
        final Dados corpo;
        if (analise != null && sugerido != null) {
          final categorias = {...sugerido.keys, ...registrados.keys};
          corpo = corpoContagemRevisada(
            analiseId: analise.id,
            contagem: {for (final c in categorias) c: registrados[c] ?? 0},
            confirmadas: categorias,
            motivos: {
              for (final c in categorias)
                if ((registrados[c] ?? 0) != (sugerido[c] ?? 0))
                  c: (registrados[c] ?? 0) > (sugerido[c] ?? 0)
                      ? _motivoAlemDaSugestao
                      : _motivoNaoRegistrada,
            },
          );
        } else {
          corpo = corpoContagemManual(registrados);
        }
        await api
            .registrarContagemV1InventariosInventarioIdSalasSalaIdContagemPost(
              inventarioId: chave.inventarioId,
              salaId: chave.salaId,
              dados: corpo,
            );
      } else {
        // A contagem desce (sugestão não registrada) ou sobe (bem a mais)
        // até ficar igual ao que está registrado.
        for (final p in abertas) {
          final categoria = p.categoria;
          if (categoria == null) continue;
          final atual = contagem.contagem[categoria] ?? 0;
          final diferenca = p.quantidade ?? 0;
          if (p.tipo == 'falta_registro') {
            await _ajustar(
              ref,
              categoria,
              atual - diferenca,
              _motivoNaoRegistrada,
            );
          } else {
            await _ajustar(
              ref,
              categoria,
              atual + diferenca,
              _motivoAlemDaSugestao,
            );
          }
        }
      }
      await api.fecharV1InventariosInventarioIdSalasSalaIdFecharPost(
        inventarioId: chave.inventarioId,
        salaId: chave.salaId,
        fecharSala: FecharSala(),
      );
    }, sucesso: 'Sala fechada.');
    _atualizar(ref);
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
      () => _api(ref).reabrirV1InventariosInventarioIdSalasSalaIdReabrirPost(
        inventarioId: chave.inventarioId,
        salaId: chave.salaId,
        reabrirSala: ReabrirSala((b) => b..motivo = dados['motivo']),
      ),
      sucesso: 'Sala reaberta.',
    );
    ref.invalidate(estadoSalaProvider(chave));
  }

  Future<void> _ir(BuildContext context, WidgetRef ref, String resto) async {
    await context.push(caminhoSala(chave, resto));
    _atualizar(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final contagem = estado.contagem;
    final abertas = estado.pendencias.where((p) => p.aberta).toList();
    final gestao = fazGestao(ref.watch(sessaoProvider).usuario?.perfil);

    // Sem contagem gravada, as sugestões vêm da análise mais recente do vídeo.
    final analises = [
      ...ref.watch(analisesDaSalaProvider(chave)).value ?? <AnaliseSaida>[],
    ]..sort((a, b) => b.solicitadoEm.compareTo(a.solicitadoEm));
    final ultima = contagem == null ? analises.firstOrNull : null;
    final pronta = contagem == null
        ? analises
              .where((a) => a.situacao == AnaliseSaidaSituacaoEnum.concluida)
              .firstOrNull
        : null;
    final analise = pronta == null
        ? null
        : ref.watch(_analiseProvider((chave: chave, id: pronta.id))).value;
    final analisando = ultima?.situacao == AnaliseSaidaSituacaoEnum.pendente;
    final falhou = ultima?.situacao == AnaliseSaidaSituacaoEnum.falhou;

    final registrados = _registrados;
    final sugestoes = <_Sugestao>[
      if (contagem != null)
        for (final p in abertas)
          if (p.tipo == 'falta_registro' && p.categoria != null)
            (
              categoria: p.categoria!,
              quantidade: p.quantidade ?? 1,
              pendencia: p,
            )
          else
            ...[]
      else
        for (final e
            in (analise?.contagem?.toMap() ?? const <String, int>{}).entries)
          if (e.value - (registrados[e.key] ?? 0) > 0)
            (
              categoria: e.key,
              quantidade: e.value - (registrados[e.key] ?? 0),
              pendencia: null,
            ),
    ]..sort((a, b) => a.categoria.compareTo(b.categoria));
    final daIa =
        contagem == null || contagem.origem == ContagemVigenteOrigemEnum.ia;
    final bloqueios = abertas
        .where((p) => p.tipo != 'falta_registro' && p.tipo != 'contagem_abaixo')
        .toList();
    final podeFechar =
        !estado.fechada && (contagem != null || estado.leituras.isNotEmpty);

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
        CartaoBens(chave: chave, estado: estado),
        if (!estado.fechada && analisando) ...[
          const SizedBox(height: 8),
          _Analisando(chave: chave),
        ],
        if (!estado.fechada && falhou && !analisando) ...[
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              leading: Icon(Icons.error_outline),
              title: Text('A IA não conseguiu analisar o vídeo'),
              subtitle: Text(
                'Filme de novo ou registre os bens direto em "Adicionar bem".',
              ),
            ),
          ),
        ],
        if (!estado.fechada && sugestoes.isNotEmpty) ...[
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        daIa ? Icons.auto_awesome : Icons.playlist_add,
                        size: 20,
                        color: tema.colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        daIa ? 'Sugestões da IA' : 'Contado e não registrado',
                        style: tema.textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      daIa
                          ? 'A IA também viu isto no vídeo. É opcional: '
                                'adicione o que existir e deixe o resto.'
                          : 'É opcional: adicione o que existir e deixe o '
                                'resto.',
                      style: tema.textTheme.bodySmall,
                    ),
                  ),
                  for (final s in sugestoes)
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${s.quantidade} × ${rotuloCategoria(s.categoria)}',
                            style: tema.textTheme.bodyLarge,
                          ),
                        ),
                        if (s.pendencia != null)
                          TextButton(
                            onPressed: () =>
                                _ignorar(context, ref, s.pendencia!),
                            child: const Text('Dispensar'),
                          ),
                        TextButton.icon(
                          icon: const Icon(Icons.add),
                          label: const Text('Adicionar'),
                          onPressed: () async {
                            final ok = await adicionarBem(
                              context,
                              chave,
                              categoria: s.categoria,
                            );
                            if (ok) ref.invalidate(estadoSalaProvider(chave));
                          },
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
        for (final p in bloqueios)
          Card(
            child: ListTile(
              leading: Icon(Icons.warning_amber, color: tema.colorScheme.error),
              title: Text(p.mensagem),
            ),
          ),
        if (!estado.fechada && contagem == null) ...[
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: analisando
                ? null
                : () => _ir(context, ref, 'orientacoes'),
            icon: const Icon(Icons.videocam),
            label: Text(
              analises.isEmpty
                  ? 'Filmar a sala para a IA sugerir os bens'
                  : 'Filmar de novo',
            ),
          ),
        ],
        if (podeFechar) ...[
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => _fechar(
              context,
              ref,
              abertas: abertas,
              sugestoes: sugestoes,
              analise: analise,
            ),
            icon: const Icon(Icons.lock_outline),
            label: const Text('Fechar sala'),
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
        ],
        const SizedBox(height: 16),
      ],
    );
  }
}

/// Aviso de análise em andamento. Enquanto está na tela, consulta o servidor
/// de tempos em tempos; quando a análise termina, as sugestões aparecem.
class _Analisando extends ConsumerStatefulWidget {
  const _Analisando({required this.chave});

  final ChaveSala chave;

  @override
  ConsumerState<_Analisando> createState() => _AnalisandoState();
}

class _AnalisandoState extends ConsumerState<_Analisando> {
  late final Timer _consulta;

  @override
  void initState() {
    super.initState();
    _consulta = Timer.periodic(
      const Duration(seconds: 4),
      (_) => ref.invalidate(analisesDaSalaProvider(widget.chave)),
    );
  }

  @override
  void dispose() {
    _consulta.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 3),
        ),
        title: Text('A IA está analisando o vídeo'),
        subtitle: Text(
          'As sugestões aparecem aqui em instantes. Você já pode ir '
          'adicionando os bens.',
        ),
      ),
    );
  }
}

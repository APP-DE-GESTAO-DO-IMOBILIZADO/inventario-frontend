import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/baixar.dart';
import '../api/cliente_api.dart';
import '../app/rotas.dart';
import '../app/tema.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import '../inventarios/dados.dart';
import '../inventarios/tela_salas.dart' show textoBens;
import 'bens_da_sala.dart';
import 'calendario_sala.dart';
import 'fechar_sala.dart';
import 'pecas_sala.dart';

/// Resultado completo de uma análise (a lista de análises não traz a contagem).
final analiseProvider = FutureProvider.autoDispose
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

/// A sala no inventário: a situação no alto, as abas "Bens" e "Histórico" e
/// um único botão principal embaixo, que muda conforme a situação.
///
/// Ciclo da sala: a pessoa abre a sala, filma e, quando todos os bens
/// registrados aparecem no vídeo, a sala fecha sozinha como verificada. No dia
/// seguinte ela pode ser aberta de novo. Admin e gestor filmam quantas vezes
/// quiserem e fecham à mão; inventariante filma uma vez por abertura; o
/// fiscal só consulta.
class TelaSala extends ConsumerWidget {
  const TelaSala({super.key, required this.chave});

  final ChaveSala chave;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estado = ref.watch(estadoSalaProvider(chave));
    final e = estado.value;
    if (e != null) return _TelaSalaPronta(chave: chave, estado: e);
    return Scaffold(
      appBar: AppBar(title: const Text('Sala')),
      body: ConteudoAssincrono(
        valor: estado,
        aoRepetir: () => ref.invalidate(estadoSalaProvider(chave)),
        construir: (_) => const SizedBox.shrink(),
      ),
    );
  }
}

/// Ação do menu ⋮ da sala.
enum _Menu { relatorio, reabrir }

class _TelaSalaPronta extends ConsumerWidget {
  const _TelaSalaPronta({required this.chave, required this.estado});

  final ChaveSala chave;
  final EstadoSala estado;

  void _atualizar(WidgetRef ref) {
    ref.invalidate(estadoSalaProvider(chave));
    ref.invalidate(analisesDaSalaProvider(chave));
  }

  /// Fechamento à mão (admin e gestor), com os bens registrados.
  Future<void> _fechar(
    BuildContext context,
    WidgetRef ref, {
    required AnaliseSaida? analise,
    required List<PendenciaSaida> bloqueios,
  }) async {
    if (bloqueios.isNotEmpty) {
      avisar(context, 'Resolva antes de fechar: ${bloqueios.first.mensagem}');
      return;
    }
    final faltaram = analise == null
        ? const <String, int>{}
        : faltaramNoVideo(estado, analise);
    final ok = await confirmar(
      context,
      titulo: 'Fechar a sala?',
      texto:
          'A sala fecha com os ${estado.leituras.length} bem(ns) '
          'registrado(s)'
          '${faltaram.isEmpty ? '' : ', mesmo com ${listarItens(faltaram)} que não apareceram no último vídeo'}'
          '. Depois de fechada, ela não aceita mais alterações.',
      acao: 'Fechar sala',
    );
    if (!ok || !context.mounted) return;
    await tentar(
      context,
      () =>
          fecharComOsBens(ref.read(clienteApiProvider), chave, estado, analise),
      sucesso: 'Sala fechada.',
    );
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
    _atualizar(ref);
  }

  /// Começa a verificação do dia: abre a sala que foi verificada antes.
  Future<void> _abrirParaHoje(BuildContext context, WidgetRef ref) async {
    await tentar(
      context,
      () => ref
          .read(clienteApiProvider)
          .getCampoApi()
          .reabrirV1InventariosInventarioIdSalasSalaIdReabrirPost(
            inventarioId: chave.inventarioId,
            salaId: chave.salaId,
            reabrirSala: ReabrirSala(
              (b) => b..motivo = 'Abertura para a verificação do dia.',
            ),
          ),
      sucesso: 'Sala aberta. Filme a sala para verificar.',
    );
    _atualizar(ref);
  }

  void _baixarRelatorio(BuildContext context, WidgetRef ref) => baixarEAbrir(
    context,
    ref,
    caminho:
        '/v1/inventarios/${chave.inventarioId}/salas/'
        '${chave.salaId}/relatorio',
    nomeArquivo: 'relatorio-${estado.sala.codigo}.xlsx',
  );

  Future<void> _ir(BuildContext context, WidgetRef ref, String resto) async {
    await context.push(caminhoSala(chave, resto));
    _atualizar(ref);
  }

  Future<void> _filmar(BuildContext context, WidgetRef ref) async {
    await irParaFilmar(context, ref, chave);
    _atualizar(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(sessaoProvider).usuario?.perfil;
    final gestao = fazGestao(perfil);
    final fiscal = perfil == Perfil.fiscal;

    // Vídeos da sala neste inventário, do mais novo para o mais antigo.
    final analises = [
      ...ref.watch(analisesDaSalaProvider(chave)).value ?? <AnaliseSaida>[],
    ]..sort((a, b) => b.solicitadoEm.compareTo(a.solicitadoEm));
    final ultima = analises.firstOrNull;
    final analisando = ultima?.situacao == AnaliseSaidaSituacaoEnum.pendente;
    final pronta = analises
        .where((a) => a.situacao == AnaliseSaidaSituacaoEnum.concluida)
        .firstOrNull;
    final analise = pronta == null
        ? null
        : ref.watch(analiseProvider((chave: chave, id: pronta.id))).value;
    // Quem não é da gestão filma uma vez por abertura da sala. Vídeo que
    // falhou não conta: pode tentar de novo.
    final abertaDesde = estado.abertaDesde;
    final jaFilmada = analises.any(
      (a) =>
          a.situacao != AnaliseSaidaSituacaoEnum.falhou &&
          (abertaDesde == null || !a.solicitadoEm.isBefore(abertaDesde)),
    );
    // A sala pode ser aberta de novo quando foi verificada num dia anterior.
    final fechadaEm = estado.fechamento?.assinadoEm.toLocal();
    final hoje = DateUtils.dateOnly(DateTime.now());
    final podeAbrirHoje =
        !fiscal &&
        fechadaEm != null &&
        DateUtils.dateOnly(fechadaEm).isBefore(hoje);
    // Vídeo desta abertura mostrou todos os bens registrados: a sala fecha
    // sozinha como verificada (o fiscal só olha, não fecha).
    final fecharSozinha =
        !estado.fechada &&
        perfil != null &&
        !fiscal &&
        analise != null &&
        (abertaDesde == null || !analise.solicitadoEm.isBefore(abertaDesde)) &&
        tudoConferido(estado, analise);
    final podeFilmar =
        !fiscal && !estado.fechada && !analisando && (gestao || !jaFilmada);
    final podeAdicionar = perfil != null && !fiscal && !estado.fechada;
    final editaBens = gestao && !estado.fechada;
    final podeFechar =
        gestao &&
        !estado.fechada &&
        (estado.contagem != null || estado.leituras.isNotEmpty);
    final faltaram = analise == null
        ? const <String, int>{}
        : faltaramNoVideo(estado, analise);
    final bloqueios = estado.pendencias
        .where(
          (p) =>
              p.aberta &&
              p.tipo != 'falta_registro' &&
              p.tipo != 'contagem_abaixo',
        )
        .toList();
    final temConferencia =
        !estado.fechada && analise != null && estado.leituras.isNotEmpty;

    final situacao = estado.fechada
        ? 'Verificada'
        : (estado.leituras.isEmpty &&
                  analises.isEmpty &&
                  estado.contagem == null
              ? 'Não iniciada'
              : 'Em andamento');
    final textoFilmar = analises.isEmpty ? 'Filmar a sala' : 'Filmar de novo';

    // Cartões de situação, no alto.
    final cartoes = <Widget>[
      if (fiscal) ...[const Faixa.somenteConsulta(), const SizedBox(height: 6)],
      if (estado.fechada)
        CartaoSituacao(
          tom: TomCartao.verde,
          icone: Icons.verified,
          titulo: 'Sala verificada',
          texto: [
            if (estado.fechamento != null)
              textoDataHora(estado.fechamento!.assinadoEm),
            textoBens(estado.leituras.length),
          ].join(' · '),
        ),
      if (fecharSozinha)
        _FecharSozinha(chave: chave, estado: estado, analise: analise),
      if (analisando && !estado.fechada)
        CartaoSituacao(
          tom: TomCartao.azul,
          icone: Icons.auto_awesome,
          carregando: true,
          titulo: 'A IA está analisando o vídeo…',
          texto: 'Leva uns segundos. O resultado aparece aqui.',
          acoes: [
            BotaoPequeno(
              texto: 'Acompanhar',
              icone: Icons.visibility_outlined,
              aoTocar: () => _ir(context, ref, 'sugestoes/${ultima!.id}'),
            ),
          ],
        )
      else if (temConferencia && faltaram.isNotEmpty)
        CartaoSituacao(
          tom: TomCartao.vermelho,
          icone: Icons.warning_amber_rounded,
          titulo: 'Faltou no último vídeo: ${listarItens(faltaram)}',
          texto:
              'Vídeo de ${textoDataHora(analise.solicitadoEm)}'
              '${fiscal ? '' : (gestao ? '. Filme de novo ou feche a sala mesmo assim.' : '. O gestor confere e fecha a sala.')}',
          acoes: [
            BotaoPequeno(
              texto: 'Ver resultado',
              icone: Icons.visibility_outlined,
              aoTocar: () => _ir(context, ref, 'sugestoes/${pronta!.id}'),
            ),
            if (podeFilmar)
              BotaoPequeno(
                texto: 'Filmar de novo',
                icone: Icons.videocam_outlined,
                contorno: true,
                aoTocar: () => _filmar(context, ref),
              ),
          ],
        )
      else if (temConferencia && !fecharSozinha)
        CartaoSituacao(
          tom: TomCartao.verde,
          icone: Icons.check_circle,
          titulo: 'Todos os bens apareceram no último vídeo',
          texto: 'Vídeo de ${textoDataHora(analise.solicitadoEm)}',
          acoes: [
            BotaoPequeno(
              texto: 'Ver resultado',
              icone: Icons.visibility_outlined,
              aoTocar: () => _ir(context, ref, 'sugestoes/${pronta!.id}'),
            ),
          ],
        )
      else if (!estado.fechada && pronta != null && !fecharSozinha)
        CartaoSituacao(
          tom: TomCartao.azul,
          icone: Icons.auto_awesome,
          titulo: 'A IA terminou de olhar o último vídeo',
          texto: 'Veja o que ela encontrou e adicione os bens.',
          acoes: [
            BotaoPequeno(
              texto: 'Ver resultado',
              icone: Icons.visibility_outlined,
              aoTocar: () => _ir(context, ref, 'sugestoes/${pronta.id}'),
            ),
          ],
        ),
      for (final p in bloqueios)
        CartaoSituacao(
          tom: TomCartao.amarelo,
          icone: Icons.report_problem_outlined,
          titulo: p.mensagem,
        ),
      for (final aviso in estado.avisos)
        CartaoSituacao(
          tom: TomCartao.azul,
          icone: Icons.info_outline,
          titulo: aviso,
        ),
    ];

    // O botão principal do rodapé, conforme a situação.
    final rodape = <Widget>[];
    if (!fiscal) {
      if (estado.fechada) {
        if (podeAbrirHoje) {
          rodape.add(
            FilledButton.icon(
              onPressed: () => _abrirParaHoje(context, ref),
              icon: const Icon(Icons.play_arrow),
              label: const Text('Abrir sala para verificar hoje'),
            ),
          );
        } else {
          rodape.add(
            NotaRodape(
              gestao
                  ? 'Verificada hoje. Amanhã ela pode ser aberta de novo. '
                        'Para corrigir: ⋮ → Reabrir.'
                  : 'Verificada hoje. Amanhã ela pode ser aberta de novo.',
              icone: Icons.verified_outlined,
            ),
          );
        }
      } else if (fecharSozinha) {
        rodape.add(const NotaRodape('Fechando a sala como verificada...'));
      } else if (analisando) {
        rodape.add(
          const NotaRodape(
            'A IA está analisando o vídeo.',
            icone: Icons.hourglass_top,
          ),
        );
      } else if (podeFechar && analise != null) {
        rodape.add(
          FilledButton.icon(
            onPressed: () =>
                _fechar(context, ref, analise: analise, bloqueios: bloqueios),
            icon: const Icon(Icons.lock_outline),
            label: Text(
              faltaram.isEmpty ? 'Fechar sala' : 'Fechar sala mesmo assim',
            ),
          ),
        );
        if (podeFilmar) {
          rodape.add(
            OutlinedButton.icon(
              onPressed: () => _filmar(context, ref),
              icon: const Icon(Icons.videocam_outlined),
              label: const Text('Filmar de novo'),
            ),
          );
        }
      } else if (podeFilmar) {
        rodape.add(
          FilledButton.icon(
            onPressed: () => _filmar(context, ref),
            icon: const Icon(Icons.videocam_outlined),
            label: Text(textoFilmar),
          ),
        );
        if (podeFechar) {
          rodape.add(
            OutlinedButton.icon(
              onPressed: () =>
                  _fechar(context, ref, analise: analise, bloqueios: bloqueios),
              icon: const Icon(Icons.lock_outline),
              label: const Text('Fechar sala'),
            ),
          );
        }
      } else if (jaFilmada && !gestao) {
        rodape.add(
          const NotaRodape(
            'Esta sala já foi filmada. O gestor confere e fecha.',
          ),
        );
      }
    }

    final menu = <PopupMenuEntry<_Menu>>[
      if (estado.fechada)
        const PopupMenuItem(
          value: _Menu.relatorio,
          child: ListTile(
            leading: Icon(Icons.description_outlined),
            title: Text('Baixar relatório da sala'),
          ),
        ),
      if (estado.fechada && gestao)
        const PopupMenuItem(
          value: _Menu.reabrir,
          child: ListTile(
            leading: Icon(Icons.lock_open),
            title: Text('Reabrir para corrigir'),
          ),
        ),
    ];

    Future<void> atualizar() {
      ref.invalidate(analisesDaSalaProvider(chave));
      return ref.refresh(estadoSalaProvider(chave).future);
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${estado.sala.codigo} · ${estado.sala.nome}'),
              Text(situacao, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
          actions: [
            if (menu.isNotEmpty)
              PopupMenuButton<_Menu>(
                tooltip: 'Mais opções',
                itemBuilder: (_) => menu,
                onSelected: (opcao) => switch (opcao) {
                  _Menu.relatorio => _baixarRelatorio(context, ref),
                  _Menu.reabrir => _reabrir(context, ref),
                },
              ),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, _) => [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: cartoes,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: corBorda)),
                ),
                child: TabBar(
                  dividerHeight: 0,
                  tabs: [
                    Tab(text: 'Bens (${estado.leituras.length})'),
                    const Tab(text: 'Histórico'),
                  ],
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              RefreshIndicator(
                onRefresh: atualizar,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  children: [
                    BensRegistrados(
                      chave: chave,
                      estado: estado,
                      podeAdicionar: podeAdicionar,
                      editaBens: editaBens,
                    ),
                  ],
                ),
              ),
              ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                children: [
                  CalendarioSala(
                    chave: chave,
                    nomeSala: '${estado.sala.codigo} · ${estado.sala.nome}',
                  ),
                ],
              ),
            ],
          ),
        ),
        bottomNavigationBar: rodape.isEmpty
            ? null
            : RodapeAcoes(filhos: rodape),
      ),
    );
  }
}

/// Fecha a sala assim que aparece: todos os bens registrados estão no vídeo.
/// Tenta uma vez por vídeo; se o servidor recusar, mostra o motivo.
class _FecharSozinha extends ConsumerStatefulWidget {
  const _FecharSozinha({
    required this.chave,
    required this.estado,
    required this.analise,
  });

  final ChaveSala chave;
  final EstadoSala estado;
  final AnaliseSaida analise;

  static final _tentados = <String>{};

  @override
  ConsumerState<_FecharSozinha> createState() => _FecharSozinhaState();
}

class _FecharSozinhaState extends ConsumerState<_FecharSozinha> {
  @override
  void initState() {
    super.initState();
    if (_FecharSozinha._tentados.add(widget.analise.id)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _fechar());
    }
  }

  Future<void> _fechar() async {
    if (!mounted) return;
    await tentar(
      context,
      () => fecharComOsBens(
        ref.read(clienteApiProvider),
        widget.chave,
        widget.estado,
        widget.analise,
      ),
      sucesso: 'Todos os bens apareceram no vídeo: sala verificada.',
    );
    ref.invalidate(estadoSalaProvider(widget.chave));
    ref.invalidate(analisesDaSalaProvider(widget.chave));
    ref.invalidate(salasDoInventarioProvider(widget.chave.inventarioId));
    ref.invalidate(andamentoProvider);
  }

  @override
  Widget build(BuildContext context) {
    return const CartaoSituacao(
      tom: TomCartao.verde,
      icone: Icons.check_circle,
      carregando: true,
      titulo: 'Todos os bens apareceram no vídeo',
      texto: 'Fechando a sala como verificada...',
    );
  }
}

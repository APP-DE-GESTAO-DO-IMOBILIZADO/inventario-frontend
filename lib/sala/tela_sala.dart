import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/baixar.dart';
import '../api/cliente_api.dart';
import '../app/rotas.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../gestao/dados_gestao.dart';
import '../inventarios/dados.dart';
import 'bens_da_sala.dart';
import 'calendario_sala.dart';
import 'fechar_sala.dart';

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

/// A sala no inventário: os bens registrados, a conferência do último vídeo,
/// o calendário de verificações e o fechamento.
///
/// Ciclo da sala: a pessoa abre a sala, filma e, quando todos os bens
/// registrados aparecem no vídeo, a sala fecha sozinha como verificada. No dia
/// seguinte ela pode ser aberta de novo. Admin e gestor filmam quantas vezes
/// quiserem e fecham à mão; os outros perfis filmam uma vez por abertura.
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

  /// Fechamento à mão (admin e gestor), com os bens registrados.
  Future<void> _fechar(
    BuildContext context,
    WidgetRef ref, {
    required AnaliseSaida? analise,
  }) async {
    final bloqueios = estado.pendencias
        .where(
          (p) =>
              p.aberta &&
              p.tipo != 'falta_registro' &&
              p.tipo != 'contagem_abaixo',
        )
        .toList();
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
          '${faltaram.isEmpty ? '' : ', mesmo com ${_listar(faltaram)} que não apareceram no último vídeo'}'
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

  Future<void> _ir(BuildContext context, WidgetRef ref, String resto) async {
    await context.push(caminhoSala(chave, resto));
    _atualizar(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tema = Theme.of(context);
    final gestao = fazGestao(ref.watch(sessaoProvider).usuario?.perfil);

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
        fechadaEm != null && DateUtils.dateOnly(fechadaEm).isBefore(hoje);
    // Vídeo desta abertura mostrou todos os bens registrados: a sala fecha
    // sozinha como verificada (o fiscal só olha, não fecha).
    final perfil = ref.watch(sessaoProvider).usuario?.perfil;
    final fecharSozinha =
        !estado.fechada &&
        perfil != null &&
        perfil != Perfil.fiscal &&
        analise != null &&
        (abertaDesde == null || !analise.solicitadoEm.isBefore(abertaDesde)) &&
        tudoConferido(estado, analise);
    final podeFilmar = !estado.fechada && !analisando && (gestao || !jaFilmada);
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

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (estado.fechada) const _SeloVerificada(),
        for (final aviso in estado.avisos)
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(aviso),
            ),
          ),
        if (fecharSozinha)
          _FecharSozinha(chave: chave, estado: estado, analise: analise),
        CartaoBens(chave: chave, estado: estado),
        for (final p in bloqueios)
          Card(
            child: ListTile(
              leading: Icon(Icons.warning_amber, color: tema.colorScheme.error),
              title: Text(p.mensagem),
            ),
          ),
        // Conferência do último vídeo com os bens registrados.
        if (!estado.fechada && analise != null && estado.leituras.isNotEmpty)
          Card(
            child: ListTile(
              leading: Icon(
                faltaram.isEmpty ? Icons.check_circle : Icons.error_outline,
                color: faltaram.isEmpty
                    ? Colors.green.shade600
                    : tema.colorScheme.error,
              ),
              title: Text(
                faltaram.isEmpty
                    ? 'Todos os bens apareceram no último vídeo'
                    : 'Não apareceram no último vídeo: ${_listar(faltaram)}',
              ),
              subtitle: faltaram.isEmpty
                  ? null
                  : Text(
                      gestao
                          ? 'Filme de novo ou feche a sala mesmo assim.'
                          : 'O gestor confere e fecha a sala.',
                    ),
            ),
          ),
        if (!estado.fechada) ...[
          const SizedBox(height: 8),
          if (ultima != null &&
              (analisando ||
                  ultima.situacao == AnaliseSaidaSituacaoEnum.concluida))
            TextButton.icon(
              onPressed: () => _ir(context, ref, 'sugestoes/${ultima.id}'),
              icon: Icon(analisando ? Icons.hourglass_top : Icons.auto_awesome),
              label: Text(
                analisando
                    ? 'A IA está analisando o vídeo: acompanhar'
                    : 'Ver o resultado do último vídeo',
              ),
            ),
          if (podeFilmar)
            OutlinedButton.icon(
              onPressed: () => _ir(context, ref, 'orientacoes'),
              icon: const Icon(Icons.videocam),
              label: Text(
                analises.isEmpty ? 'Filmar a sala' : 'Filmar de novo',
              ),
            )
          else if (!analisando && jaFilmada && !gestao)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Esta sala já foi filmada. Para filmar de novo, peça ao '
                'gestor.',
                textAlign: TextAlign.center,
                style: tema.textTheme.bodySmall,
              ),
            ),
        ],
        if (!estado.fechada &&
            gestao &&
            (estado.contagem != null || estado.leituras.isNotEmpty)) ...[
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => _fechar(context, ref, analise: analise),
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
        if (estado.fechada && podeAbrirHoje) ...[
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () => _abrirParaHoje(context, ref),
            icon: const Icon(Icons.play_arrow),
            label: const Text('Abrir sala para verificar hoje'),
          ),
        ] else if (estado.fechada && !gestao)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'Verificada hoje. Amanhã ela pode ser aberta de novo.',
              textAlign: TextAlign.center,
              style: tema.textTheme.bodySmall,
            ),
          ),
        if (estado.fechada && gestao) ...[
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _reabrir(context, ref),
            icon: const Icon(Icons.lock_open),
            label: const Text('Reabrir para corrigir'),
          ),
        ],
        const SizedBox(height: 16),
        CalendarioSala(
          chave: chave,
          nomeSala: '${estado.sala.codigo} · ${estado.sala.nome}',
        ),
        const SizedBox(height: 16),
      ],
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
    return const Card(
      child: ListTile(
        leading: SizedBox.square(
          dimension: 24,
          child: CircularProgressIndicator(strokeWidth: 3),
        ),
        title: Text('Todos os bens apareceram no vídeo'),
        subtitle: Text('Fechando a sala como verificada...'),
      ),
    );
  }
}

/// "2 × Monitor, 1 × Mesa".
String _listar(Map<String, int> itens) => itens.entries
    .map((e) => '${e.value} × ${rotuloCategoria(e.key)}')
    .join(', ');

/// Selo da sala conferida e fechada.
class _SeloVerificada extends StatelessWidget {
  const _SeloVerificada();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.green.shade50,
      child: ListTile(
        leading: Icon(Icons.verified, color: Colors.green.shade700, size: 32),
        title: Text(
          'Sala verificada',
          style: TextStyle(
            color: Colors.green.shade900,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: const Text(
          'Conferida e fechada. Não aceita mais alterações.',
        ),
      ),
    );
  }
}

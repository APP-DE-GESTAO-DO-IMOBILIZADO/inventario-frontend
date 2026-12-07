import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../api/erros.dart';
import '../app/rotas.dart';
import '../app/tema.dart';
import '../auth/sessao.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import 'bens_da_sala.dart';
import 'fechar_sala.dart';
import 'pecas_sala.dart';

/// Aparece logo depois de gravar o vídeo: espera a IA terminar, diz se todos
/// os bens registrados apareceram e sugere o que mais ela viu (cada item com
/// "Adicionar"; o resto pode ser ignorado). Ao concluir, se tudo o que está
/// registrado apareceu no vídeo, a sala fecha sozinha e ganha o selo de
/// verificada; aí o botão já leva para a próxima sala que falta.
class TelaSugestoes extends ConsumerStatefulWidget {
  const TelaSugestoes({
    super.key,
    required this.chave,
    required this.analiseId,
  });

  final ChaveSala chave;
  final String analiseId;

  @override
  ConsumerState<TelaSugestoes> createState() => _TelaSugestoesState();
}

class _TelaSugestoesState extends ConsumerState<TelaSugestoes> {
  static const _intervalo = Duration(seconds: 3);

  AnaliseSaida? _analise;
  String? _erro;
  Timer? _proxima;
  bool _concluindo = false;

  /// Depois que a sala fechou como verificada: a próxima sala que falta.
  SalaPainel? _proximaSala;

  @override
  void initState() {
    super.initState();
    _consultar();
  }

  @override
  void dispose() {
    _proxima?.cancel();
    super.dispose();
  }

  Future<void> _consultar() async {
    try {
      final r = await ref
          .read(clienteApiProvider)
          .getIaApi()
          .consultarAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesAnaliseIdGet(
            inventarioId: widget.chave.inventarioId,
            salaId: widget.chave.salaId,
            analiseId: widget.analiseId,
          );
      if (!mounted) return;
      setState(() {
        _erro = null;
        _analise = r.data;
      });
      if (r.data!.situacao == AnaliseSaidaSituacaoEnum.pendente) {
        _proxima = Timer(_intervalo, _consultar);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _erro = mensagemErro(e));
      // Queda de rede no meio da espera: continua tentando.
      if (semConexao(e)) _proxima = Timer(_intervalo, _consultar);
    }
  }

  /// A próxima sala do inventário (pelo código) que ainda não foi verificada.
  Future<SalaPainel?> _buscarProximaSala(String codigoAtual) async {
    try {
      // Direto na API: a lista pode não estar aberta em nenhuma tela.
      final salas =
          (await ref
                  .read(clienteApiProvider)
                  .getCampoApi()
                  .listarSalasV1InventariosInventarioIdSalasGet(
                    inventarioId: widget.chave.inventarioId,
                  ))
              .data!;
      final faltam =
          salas
              .where(
                (s) =>
                    s.id != widget.chave.salaId &&
                    s.situacao != SalaPainelSituacaoEnum.fechada,
              )
              .toList()
            ..sort((a, b) => a.codigo.compareTo(b.codigo));
      return faltam
              .where((s) => s.codigo.compareTo(codigoAtual) > 0)
              .firstOrNull ??
          faltam.firstOrNull;
    } catch (_) {
      return null;
    }
  }

  Future<void> _concluir() async {
    if (_proximaSala != null) {
      context.pop();
      return;
    }
    if (_concluindo) return;
    setState(() => _concluindo = true);
    final mensageiro = ScaffoldMessenger.of(context);
    final estado = ref.read(estadoSalaProvider(widget.chave)).value;
    var verificou = false;
    if (estado != null && !estado.fechada && tudoConferido(estado, _analise)) {
      try {
        await fecharComOsBens(
          ref.read(clienteApiProvider),
          widget.chave,
          estado,
          _analise,
        );
        verificou = true;
        mensageiro.showSnackBar(
          const SnackBar(content: Text('Sala verificada e fechada.')),
        );
      } catch (e) {
        mensageiro.showSnackBar(SnackBar(content: Text(mensagemErro(e))));
      }
    }
    ref.invalidate(estadoSalaProvider(widget.chave));
    ref.invalidate(analisesDaSalaProvider(widget.chave));
    ref.invalidate(salasDoInventarioProvider(widget.chave.inventarioId));
    ref.invalidate(andamentoProvider);
    if (verificou) {
      final proxima = await _buscarProximaSala(estado!.sala.codigo);
      if (!mounted) return;
      if (proxima != null) {
        setState(() {
          _proximaSala = proxima;
          _concluindo = false;
        });
        return;
      }
    }
    if (mounted) context.pop();
  }

  void _irParaProxima() {
    final proxima = _proximaSala!;
    context.pushReplacement(
      caminhoSala((
        inventarioId: widget.chave.inventarioId,
        salaId: proxima.id,
      )),
    );
  }

  /// Sai do resultado e da sala, de volta para a lista de salas.
  void _voltarParaLista() {
    var saidas = 0;
    Navigator.of(context).popUntil((_) => saidas++ >= 2);
  }

  @override
  Widget build(BuildContext context) {
    final analise = _analise;
    final estado = ref.watch(estadoSalaProvider(widget.chave)).value;
    final verifica =
        _proximaSala == null &&
        estado != null &&
        !estado.fechada &&
        tudoConferido(estado, analise);
    final List<Widget> rodape;
    if (_proximaSala case final proxima?) {
      rodape = [
        FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: corVerificada),
          onPressed: _irParaProxima,
          icon: const Icon(Icons.check),
          label: Text('Verificada! Próxima: ${proxima.codigo} ${proxima.nome}'),
        ),
        TextButton(
          onPressed: _voltarParaLista,
          child: const Text('Voltar para a lista'),
        ),
      ];
    } else {
      rodape = [
        FilledButton.icon(
          style: verifica
              ? FilledButton.styleFrom(backgroundColor: corVerificada)
              : null,
          onPressed: _concluindo ? null : _concluir,
          icon: Icon(verifica ? Icons.check : Icons.done_all),
          label: Text(
            _concluindo
                ? 'Concluindo...'
                : (verifica ? 'Concluir e verificar a sala' : 'Concluir'),
          ),
        ),
      ];
    }
    return PopScope(
      // Voltar pelo botão do celular também conclui (e fecha a sala se for o
      // caso).
      canPop: _proximaSala != null,
      onPopInvokedWithResult: (saiu, _) {
        if (!saiu) _concluir();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Fechar',
            icon: const Icon(Icons.close),
            onPressed: _concluindo ? null : _concluir,
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Resultado do vídeo'),
              if (estado != null)
                Text(
                  '${estado.sala.codigo} · ${estado.sala.nome}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
            ],
          ),
        ),
        body: switch (analise?.situacao) {
          AnaliseSaidaSituacaoEnum.concluida => _sugestoes(analise!, estado),
          AnaliseSaidaSituacaoEnum.falhou => _falhou(analise!),
          _ => _esperando(),
        },
        bottomNavigationBar: RodapeAcoes(filhos: rodape),
      ),
    );
  }

  Widget _esperando() {
    final tema = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(32, 64, 32, 32),
      children: [
        const Center(
          child: SizedBox.square(
            dimension: 56,
            child: CircularProgressIndicator(strokeWidth: 5),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'A IA está olhando o vídeo...',
          style: tema.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Leva uns segundos. Se preferir, toque em Concluir: o resultado '
          'fica guardado na sala.',
          textAlign: TextAlign.center,
          style: tema.textTheme.bodyMedium?.copyWith(
            color: const Color(0xFF4A5562),
          ),
        ),
        if (_erro != null) ...[
          const SizedBox(height: 16),
          Text(
            _erro!,
            textAlign: TextAlign.center,
            style: TextStyle(color: tema.colorScheme.error),
          ),
        ],
      ],
    );
  }

  Widget _falhou(AnaliseSaida analise) {
    final tema = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
      children: [
        const Center(
          child: IconeRedondo(
            icone: Icons.auto_awesome,
            cor: corAtencao,
            fundo: Color(0xFFFDECEC),
            tamanho: 72,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'A IA não conseguiu analisar o vídeo',
          textAlign: TextAlign.center,
          style: tema.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '${analise.erro == null ? '' : '${analise.erro}. '}Registre os '
          'bens direto na sala ou filme de novo.',
          textAlign: TextAlign.center,
          style: tema.textTheme.bodyMedium?.copyWith(
            color: const Color(0xFF4A5562),
          ),
        ),
      ],
    );
  }

  Widget _sugestoes(AnaliseSaida analise, EstadoSala? estado) {
    final tema = Theme.of(context);
    final perfil = ref.watch(sessaoProvider).usuario?.perfil;
    final podeAdicionar =
        perfil != null &&
        perfil != Perfil.fiscal &&
        estado != null &&
        !estado.fechada;
    final registrados = estado == null
        ? const <String, int>{}
        : bensPorCategoria(estado);
    final descricoes = {
      for (final b in analise.bens ?? const <BemSugerido>[])
        if ((b.descricao ?? '').isNotEmpty) b.categoria: b.descricao!,
    };
    final itens =
        (analise.contagem?.toMap() ?? const <String, int>{}).entries
            .where((e) => e.value > 0)
            .toList()
          ..sort((a, b) => a.key.compareTo(b.key));

    final faltaram = estado == null
        ? const <String, int>{}
        : faltaramNoVideo(estado, analise);
    final temBens = (estado?.leituras.length ?? 0) > 0;
    final verificada = _proximaSala != null || (estado?.fechada ?? false);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      children: [
        if (temBens)
          faltaram.isEmpty
              ? CartaoSituacao(
                  tom: TomCartao.verde,
                  icone: Icons.check_circle,
                  titulo: estado!.leituras.length == 1
                      ? 'O bem registrado apareceu'
                      : 'Todos os ${estado.leituras.length} bens registrados '
                            'apareceram',
                  texto: verificada
                      ? 'Sala verificada.'
                      : 'A sala vai ficar verificada.',
                )
              : CartaoSituacao(
                  tom: TomCartao.vermelho,
                  icone: Icons.warning_amber_rounded,
                  titulo: 'Faltou no vídeo: ${listarItens(faltaram)}',
                  texto: 'A sala continua aberta para o gestor conferir.',
                ),
        if (itens.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              'A IA não reconheceu nenhum bem no vídeo. Registre os bens '
              'direto na sala.',
              textAlign: TextAlign.center,
              style: tema.textTheme.bodyMedium,
            ),
          )
        else ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: corMarca, size: 20),
              const SizedBox(width: 8),
              Text(
                temBens ? 'A IA viu também' : 'A IA viu no vídeo',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            'Adicione o que existe na sala. O resto, é só deixar.',
            style: tema.textTheme.bodySmall,
          ),
          const SizedBox(height: 6),
          Card(
            child: Column(
              children: [
                for (final (i, e) in itens.indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  _LinhaSugestao(
                    categoria: e.key,
                    sugerido: e.value,
                    registrado: registrados[e.key] ?? 0,
                    descricao: descricoes[e.key],
                    aoAdicionar: !podeAdicionar
                        ? null
                        : () async {
                            final ok = await adicionarBem(
                              context,
                              widget.chave,
                              categoria: e.key,
                            );
                            if (ok) {
                              ref.invalidate(estadoSalaProvider(widget.chave));
                            }
                          },
                  ),
                ],
              ],
            ),
          ),
        ],
        if ((analise.observacoes ?? '').isNotEmpty) ...[
          const TituloSecao('Observação da IA'),
          Text(analise.observacoes!, style: tema.textTheme.bodySmall),
        ],
      ],
    );
  }
}

class _LinhaSugestao extends StatelessWidget {
  const _LinhaSugestao({
    required this.categoria,
    required this.sugerido,
    required this.registrado,
    required this.descricao,
    required this.aoAdicionar,
  });

  final String categoria;
  final int sugerido;
  final int registrado;
  final String? descricao;

  /// Null quando a pessoa não pode adicionar.
  final VoidCallback? aoAdicionar;

  @override
  Widget build(BuildContext context) {
    final nome = rotuloCategoria(categoria);
    final aMais = sugerido > registrado;
    final quantos = aMais && registrado > 0 ? sugerido - registrado : sugerido;
    final situacao = registrado == 0
        ? 'não está registrada'
        : aMais
        ? '$registrado registrada(s), IA viu $sugerido'
        : 'já registrado ✔';
    return ListTile(
      leading: Icon(
        aMais ? Icons.auto_awesome : Icons.check_circle,
        color: aMais ? corMarca : corVerificada,
      ),
      title: Text(
        '$quantos × $nome',
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text([?descricao, situacao].join('\n')),
      isThreeLine: descricao != null,
      trailing: aMais && aoAdicionar != null
          ? FilledButton.tonalIcon(
              style: FilledButton.styleFrom(
                minimumSize: const Size(0, 36),
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              onPressed: aoAdicionar,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Adicionar'),
            )
          : null,
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';

import '../api/cliente_api.dart';
import '../api/conversoes.dart';
import '../api/erros.dart';
import '../app/rotas.dart';
import '../comum/widgets.dart';
import '../inventarios/dados.dart';
import 'seletor_quantidade.dart';

/// Acompanha a análise da IA e, quando ela termina, mostra a sugestão para a
/// pessoa conferir. Cada categoria precisa de um toque de confirmação, e toda
/// quantidade mudada precisa de motivo.
class TelaRevisao extends ConsumerStatefulWidget {
  const TelaRevisao({super.key, required this.chave, required this.analiseId});

  final ChaveSala chave;
  final String analiseId;

  @override
  ConsumerState<TelaRevisao> createState() => _TelaRevisaoState();
}

class _TelaRevisaoState extends ConsumerState<TelaRevisao> {
  static const _intervalo = Duration(seconds: 3);

  AnaliseSaida? _analise;
  String? _erroConsulta;
  Timer? _proximaConsulta;

  // Revisão em andamento.
  Map<String, int> _sugestao = {};
  final Map<String, int> _quantidades = {};
  final Set<String> _confirmadas = {};
  final Map<String, TextEditingController> _motivos = {};
  bool _enviando = false;

  @override
  void initState() {
    super.initState();
    _consultar();
  }

  @override
  void dispose() {
    _proximaConsulta?.cancel();
    for (final c in _motivos.values) {
      c.dispose();
    }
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
      final analise = r.data!;
      setState(() {
        _erroConsulta = null;
        _analise = analise;
        if (analise.situacao == AnaliseSaidaSituacaoEnum.concluida) {
          _sugestao = analise.contagem?.toMap() ?? {};
          _quantidades
            ..clear()
            ..addAll(_sugestao);
        }
      });
      if (analise.situacao == AnaliseSaidaSituacaoEnum.pendente) {
        _proximaConsulta = Timer(_intervalo, _consultar);
      }
    } catch (e) {
      if (!mounted) return;
      // Queda de rede no meio da espera: avisa e continua tentando.
      setState(() => _erroConsulta = mensagemErro(e));
      if (semConexao(e)) _proximaConsulta = Timer(_intervalo, _consultar);
    }
  }

  // ------------------------------------------------------------ revisão

  bool _mudou(String categoria) =>
      (_quantidades[categoria] ?? 0) != (_sugestao[categoria] ?? 0);

  TextEditingController _motivo(String categoria) =>
      _motivos.putIfAbsent(categoria, TextEditingController.new);

  List<String> get _semMotivo => [
    for (final c in _quantidades.keys)
      if (_mudou(c) && _motivo(c).text.trim().length < 3) c,
  ];

  bool get _podeEnviar =>
      _confirmadas.length == _quantidades.length && _semMotivo.isEmpty;

  void _alterar(String categoria, int valor) {
    setState(() {
      _quantidades[categoria] = valor;
      // Mudou o número: precisa conferir de novo.
      _confirmadas.remove(categoria);
    });
  }

  Future<void> _adicionarCategoria(List<Categoria> todas) async {
    final faltam = todas.where((c) => !_quantidades.containsKey(c.nome));
    final escolhida = await showModalBottomSheet<Categoria>(
      context: context,
      builder: (context) => SafeArea(
        child: ListView(
          children: [
            const ListTile(title: Text('Qual categoria a IA não viu?')),
            for (final c in faltam)
              ListTile(
                title: Text(rotuloCategoria(c.nome)),
                subtitle: Text(
                  c.regra,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => Navigator.pop(context, c),
              ),
          ],
        ),
      ),
    );
    if (escolhida != null) _alterar(escolhida.nome, 1);
  }

  Future<void> _enviar() async {
    setState(() => _enviando = true);
    try {
      await ref
          .read(clienteApiProvider)
          .getCampoApi()
          .registrarContagemV1InventariosInventarioIdSalasSalaIdContagemPost(
            inventarioId: widget.chave.inventarioId,
            salaId: widget.chave.salaId,
            dados: corpoContagemRevisada(
              analiseId: widget.analiseId,
              contagem: _quantidades,
              confirmadas: _confirmadas,
              motivos: {
                for (final c in _quantidades.keys)
                  if (_mudou(c)) c: _motivo(c).text.trim(),
              },
            ),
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

  // ------------------------------------------------------------ telas

  @override
  Widget build(BuildContext context) {
    final analise = _analise;
    final situacao = analise?.situacao;
    final concluida = situacao == AnaliseSaidaSituacaoEnum.concluida;
    return Scaffold(
      appBar: AppBar(
        title: Text(concluida ? 'Conferir a contagem' : 'Contagem por IA'),
      ),
      body: SafeArea(
        child: switch (situacao) {
          AnaliseSaidaSituacaoEnum.concluida => _revisao(analise!),
          AnaliseSaidaSituacaoEnum.falhou => _falhou(analise!),
          _ => _aguardando(),
        },
      ),
      bottomNavigationBar: concluida ? _barraEnviar() : null,
    );
  }

  Widget _aguardando() {
    final tema = Theme.of(context);
    final erro = _erroConsulta;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: CircularProgressIndicator()),
          const SizedBox(height: 16),
          Text(
            _analise == null && erro == null
                ? 'Consultando a análise...'
                : 'A IA está contando os bens nas fotos.\n'
                      'Isso costuma levar menos de um minuto.',
            textAlign: TextAlign.center,
          ),
          if (erro != null) ...[
            const SizedBox(height: 12),
            Text(
              erro,
              textAlign: TextAlign.center,
              style: TextStyle(color: tema.colorScheme.error),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                _proximaConsulta?.cancel();
                _consultar();
              },
              child: const Text('Tentar de novo'),
            ),
          ],
          const SizedBox(height: 24),
          TextButton(
            onPressed: () =>
                context.pushReplacement(caminhoSala(widget.chave, 'manual')),
            child: const Text('Não esperar: contar manualmente'),
          ),
        ],
      ),
    );
  }

  Widget _falhou(AnaliseSaida analise) {
    final tema = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(Icons.error_outline, size: 40, color: tema.colorScheme.error),
          const SizedBox(height: 12),
          const Text('A contagem por IA falhou.', textAlign: TextAlign.center),
          if (analise.erro != null) ...[
            const SizedBox(height: 8),
            Text(
              analise.erro!,
              textAlign: TextAlign.center,
              style: tema.textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () =>
                context.pushReplacement(caminhoSala(widget.chave, 'manual')),
            child: const Text('Contar manualmente'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => context.pushReplacement(
              caminhoSala(widget.chave, 'orientacoes'),
            ),
            child: const Text('Filmar de novo'),
          ),
        ],
      ),
    );
  }

  Widget _revisao(AnaliseSaida analise) {
    final tema = Theme.of(context);
    final categorias = ref.watch(categoriasProvider).value ?? const [];
    final regras = {for (final c in categorias) c.nome: c};
    final nomes = _quantidades.keys.toList()..sort();
    final observacoes = analise.observacoes?.trim() ?? '';
    final inconsistencias = analise.inconsistencias?.toList() ?? const [];
    final podeAdicionar = categorias.any(
      (c) => !_quantidades.containsKey(c.nome),
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Text(
          'A IA sugeriu os números abaixo. Confira cada categoria olhando '
          'a sala e toque em "Conferi". Se mudar um número, diga o motivo.',
          style: tema.textTheme.bodyMedium,
        ),
        if (observacoes.isNotEmpty || inconsistencias.isNotEmpty)
          Card(
            color: tema.colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Observações da IA', style: tema.textTheme.titleSmall),
                  if (observacoes.isNotEmpty) Text(observacoes),
                  for (final i in inconsistencias) Text('• $i'),
                ],
              ),
            ),
          ),
        const SizedBox(height: 8),
        if (nomes.isEmpty)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'A IA não encontrou bens nas fotos. Adicione as categorias '
              'que você vê na sala.',
            ),
          ),
        for (final nome in nomes)
          _CartaoCategoria(
            nome: nome,
            regra: regras[nome],
            sugestao: _sugestao[nome] ?? 0,
            quantidade: _quantidades[nome] ?? 0,
            confirmada: _confirmadas.contains(nome),
            bens: [
              for (final b in analise.bens?.toList() ?? const <BemSugerido>[])
                if (b.categoria == nome) b,
            ],
            incertos: [
              for (final i
                  in analise.itensIncertos?.toList() ?? const <ItemIncerto>[])
                if (i.categoria == nome) i,
            ],
            motivo: _motivo(nome),
            aoMudar: (v) => _alterar(nome, v),
            aoDigitarMotivo: () => setState(() {}),
            aoConfirmar: (v) => setState(
              () => v ? _confirmadas.add(nome) : _confirmadas.remove(nome),
            ),
          ),
        if (podeAdicionar)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: OutlinedButton.icon(
              onPressed: () => _adicionarCategoria(categorias),
              icon: const Icon(Icons.add),
              label: const Text('Adicionar categoria que a IA não viu'),
            ),
          ),
      ],
    );
  }

  Widget _barraEnviar() {
    final faltam = _quantidades.length - _confirmadas.length;
    final semMotivo = _semMotivo.length;
    final aviso = faltam > 0
        ? 'Falta conferir $faltam categoria(s)'
        : semMotivo > 0
        ? 'Falta o motivo em $semMotivo ajuste(s)'
        : null;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: FilledButton(
          onPressed: _podeEnviar && !_enviando ? _enviar : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              _enviando ? 'Registrando...' : aviso ?? 'Registrar contagem',
            ),
          ),
        ),
      ),
    );
  }
}

class _CartaoCategoria extends StatelessWidget {
  const _CartaoCategoria({
    required this.nome,
    required this.regra,
    required this.sugestao,
    required this.quantidade,
    required this.confirmada,
    required this.bens,
    required this.incertos,
    required this.motivo,
    required this.aoMudar,
    required this.aoDigitarMotivo,
    required this.aoConfirmar,
  });

  final String nome;
  final Categoria? regra;
  final int sugestao;
  final int quantidade;
  final bool confirmada;
  final List<BemSugerido> bens;
  final List<ItemIncerto> incertos;
  final TextEditingController motivo;
  final ValueChanged<int> aoMudar;
  final VoidCallback aoDigitarMotivo;
  final ValueChanged<bool> aoConfirmar;

  /// A pior confiança entre os bens da categoria.
  BemSugeridoConfiancaEnum? get _confianca {
    const ordem = [
      BemSugeridoConfiancaEnum.baixa,
      BemSugeridoConfiancaEnum.media,
      BemSugeridoConfiancaEnum.alta,
    ];
    for (final nivel in ordem) {
      if (bens.any((b) => b.confianca == nivel)) return nivel;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final cores = tema.colorScheme;
    final confianca = _confianca;
    final atencao =
        incertos.isNotEmpty ||
        confianca == BemSugeridoConfiancaEnum.media ||
        confianca == BemSugeridoConfiancaEnum.baixa;
    final mudou = quantidade != sugestao;
    final descricoes = [
      for (final b in bens)
        if ((b.descricao ?? '').trim().isNotEmpty) b.descricao!.trim(),
    ];

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: confirmada
              ? cores.primary
              : atencao
              ? cores.error
              : cores.outlineVariant,
          width: confirmada || atencao ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    rotuloCategoria(nome),
                    style: tema.textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: 'O que conta como um',
                  icon: const Icon(Icons.help_outline),
                  onPressed: () =>
                      mostrarRegra(context, rotuloCategoria(nome), regra),
                ),
              ],
            ),
            Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text('IA sugeriu $sugestao', style: tema.textTheme.bodySmall),
                if (confianca != null) _SeloConfianca(confianca),
              ],
            ),
            for (final d in descricoes)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(d, style: tema.textTheme.bodySmall),
              ),
            for (final i in incertos)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.warning_amber, size: 18, color: cores.error),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Item incerto: ${i.motivo}',
                        style: TextStyle(color: cores.error),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Row(
              children: [
                SeletorQuantidade(valor: quantidade, aoMudar: aoMudar),
                const Spacer(),
                confirmada
                    ? FilledButton.icon(
                        onPressed: () => aoConfirmar(false),
                        icon: const Icon(Icons.check),
                        label: const Text('Conferido'),
                      )
                    : OutlinedButton(
                        onPressed: () => aoConfirmar(true),
                        child: const Text('Conferi'),
                      ),
              ],
            ),
            if (mudou) ...[
              const SizedBox(height: 8),
              TextField(
                controller: motivo,
                onChanged: (_) => aoDigitarMotivo(),
                maxLength: 500,
                decoration: InputDecoration(
                  labelText: 'Motivo do ajuste ($sugestao para $quantidade)',
                  hintText: 'Ex.: uma cadeira estava atrás da porta',
                  border: const OutlineInputBorder(),
                  counterText: '',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SeloConfianca extends StatelessWidget {
  const _SeloConfianca(this.confianca);

  final BemSugeridoConfiancaEnum confianca;

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    final (texto, fundo, frente) = switch (confianca) {
      BemSugeridoConfiancaEnum.baixa => (
        'Confiança baixa',
        cores.errorContainer,
        cores.onErrorContainer,
      ),
      BemSugeridoConfiancaEnum.media => (
        'Confiança média',
        cores.tertiaryContainer,
        cores.onTertiaryContainer,
      ),
      _ => (
        'Confiança alta',
        cores.surfaceContainerHighest,
        cores.onSurfaceVariant,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: fundo,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(texto, style: TextStyle(color: frente, fontSize: 12)),
    );
  }
}

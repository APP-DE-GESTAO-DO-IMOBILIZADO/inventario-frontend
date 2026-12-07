import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:inventario_api/inventario_api.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../api/cliente_api.dart';
import '../api/erros.dart';
import '../app/rotas.dart';
import '../app/tema.dart';
import '../inventarios/dados.dart';
import 'pecas_sala.dart';
import 'quadros.dart';
import 'tela_gravar.dart';

/// Depois da gravação: tira os quadros do vídeo, envia as fotos e pede a
/// contagem por IA. O vídeo e os quadros são apagados do celular.
class TelaProcessamento extends ConsumerStatefulWidget {
  const TelaProcessamento({
    super.key,
    required this.chave,
    required this.video,
  });

  final ChaveSala chave;
  final VideoGravado video;

  @override
  ConsumerState<TelaProcessamento> createState() => _TelaProcessamentoState();
}

/// Etapas do envio, na ordem.
enum _Etapa { quadros, envio, ia }

class _TelaProcessamentoState extends ConsumerState<TelaProcessamento> {
  _Etapa _etapa = _Etapa.quadros;
  int _feitos = 0;
  int _total = 0;
  String? _erro;
  bool _iaIndisponivel = false;
  bool _semQuadros = false;

  // Guardados entre tentativas, para não refazer o que já deu certo.
  Directory? _pasta;
  List<File>? _quadros;
  final List<String> _fotos = [];

  @override
  void initState() {
    super.initState();
    _executar();
  }

  @override
  void dispose() {
    _apagarArquivos();
    super.dispose();
  }

  /// Vídeo e quadros são temporários: saem do celular assim que enviados (ou
  /// quando a pessoa desiste).
  void _apagarArquivos() {
    try {
      final video = File(widget.video.caminho);
      if (video.existsSync()) video.deleteSync();
      final pasta = _pasta;
      if (pasta != null && pasta.existsSync()) {
        pasta.deleteSync(recursive: true);
      }
    } on FileSystemException {
      // Pasta temporária: o sistema limpa depois.
    }
  }

  void _mostrar(_Etapa etapa, [int feitos = 0, int total = 0]) {
    if (!mounted) return;
    setState(() {
      _etapa = etapa;
      _feitos = feitos;
      _total = total;
    });
  }

  /// Andamento geral, de 0 a 1: fotos do vídeo até 30%, envio até 90%.
  double get _progresso {
    final parte = _total == 0 ? 0.0 : _feitos / _total;
    return switch (_etapa) {
      _Etapa.quadros => .3 * parte,
      _Etapa.envio => .3 + .6 * parte,
      _Etapa.ia => .95,
    };
  }

  Future<void> _executar() async {
    setState(() {
      _erro = null;
      _iaIndisponivel = false;
    });
    final api = ref.read(clienteApiProvider);
    final chave = widget.chave;
    try {
      // 1. Quadros do vídeo (no próprio celular).
      if (_quadros == null) {
        _mostrar(_Etapa.quadros);
        final temporaria = await getTemporaryDirectory();
        _pasta = await Directory(
          p.join(
            temporaria.path,
            'quadros_${DateTime.now().millisecondsSinceEpoch}',
          ),
        ).create(recursive: true);
        _quadros = await extrairQuadros(
          video: widget.video.caminho,
          duracao: widget.video.duracao,
          pasta: _pasta!,
          aoAvancar: (feitos, total) => _mostrar(_Etapa.quadros, feitos, total),
        );
      }
      final quadros = _quadros!;
      if (quadros.isEmpty) {
        setState(() {
          _semQuadros = true;
          _erro = 'Não foi possível tirar fotos deste vídeo. Grave de novo.';
        });
        return;
      }

      // 2. Envio das fotos, na ordem do vídeo.
      for (var i = _fotos.length; i < quadros.length; i++) {
        _mostrar(_Etapa.envio, i, quadros.length);
        final resposta = await api
            .getFotosApi()
            .enviarFotoV1InventariosInventarioIdSalasSalaIdFotosPost(
              inventarioId: chave.inventarioId,
              salaId: chave.salaId,
              arquivo: await MultipartFile.fromFile(
                quadros[i].path,
                filename: p.basename(quadros[i].path),
                contentType: DioMediaType('image', 'jpeg'),
              ),
              finalidade: 'sala',
            );
        _fotos.add(resposta.data!.id);
      }
      _apagarArquivos();

      // 3. Pedido da contagem por IA.
      _mostrar(_Etapa.ia);
      final pedido = await api
          .getIaApi()
          .pedirAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesPost(
            inventarioId: chave.inventarioId,
            salaId: chave.salaId,
            pedidoAnalise: PedidoAnalise(
              (b) => b
                ..padraoCaptura = PadraoCaptura.video
                ..fotos.addAll([
                  for (final id in _fotos) FotoAnalise((f) => f..fotoId = id),
                ]),
            ),
          );
      if (!mounted) return;
      context.pushReplacement(
        caminhoSala(chave, 'sugestoes/${pedido.data!.id}'),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _iaIndisponivel = codigoHttp(e) == 503;
        _erro = _iaIndisponivel
            ? 'A IA não conseguiu contar agora'
            : mensagemErro(e);
      });
    }
  }

  void _contarAMao() =>
      context.pushReplacement(caminhoSala(widget.chave, 'manual'));

  @override
  Widget build(BuildContext context) {
    final erro = _erro;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: erro != null,
        title: Text(erro == null ? 'Enviando a sala' : 'Envio da sala'),
      ),
      body: erro == null ? _andamento() : _falha(erro),
      bottomNavigationBar: erro != null
          ? null
          : RodapeAcoes(
              filhos: [
                TextButton(
                  onPressed: _contarAMao,
                  child: const Text('Contar à mão em vez disso'),
                ),
              ],
            ),
    );
  }

  Widget _andamento() {
    final pct = (_progresso * 100).round();
    final total = _quadros?.length ?? _total;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 32, 16, 16),
      children: [
        Center(
          child: SizedBox.square(
            dimension: 132,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: _progresso,
                  strokeWidth: 10,
                  color: corMarca,
                  backgroundColor: const Color(0xFFE3E8EE),
                  strokeCap: StrokeCap.round,
                ),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$pct%',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: corMarca,
                        ),
                      ),
                      Text(switch (_etapa) {
                        _Etapa.quadros => 'preparando',
                        _Etapa.envio => 'enviando',
                        _Etapa.ia => 'quase lá',
                      }, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 28),
        Card(
          child: Column(
            children: [
              _LinhaEtapa(
                situacao: _situacao(_Etapa.quadros),
                titulo: 'Fotos tiradas do vídeo',
                detalhe: _etapa == _Etapa.quadros
                    ? (_total == 0 ? 'começando' : '$_feitos de $_total')
                    : '$total fotos',
              ),
              const Divider(height: 1, indent: 56),
              _LinhaEtapa(
                situacao: _situacao(_Etapa.envio),
                titulo: 'Enviando as fotos',
                detalhe: switch (_etapa) {
                  _Etapa.quadros => 'em seguida',
                  _Etapa.envio => '${_feitos + 1} de $_total',
                  _Etapa.ia => '$total de $total',
                },
              ),
              const Divider(height: 1, indent: 56),
              _LinhaEtapa(
                situacao: _situacao(_Etapa.ia),
                titulo: 'IA conta os bens',
                detalhe: 'leva uns segundos',
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Faixa(
          texto: 'Mantenha o app aberto até terminar.',
          icone: Icons.info_outline,
          cor: corMarca,
          fundo: Color(0xFFE6EEF6),
        ),
      ],
    );
  }

  /// 0 = ainda não, 1 = agora, 2 = feita.
  int _situacao(_Etapa etapa) => etapa.index < _etapa.index
      ? 2
      : etapa == _etapa
      ? 1
      : 0;

  Widget _falha(String erro) {
    final tema = Theme.of(context);
    final explicacao = _semQuadros
        ? 'O vídeo pode ter ficado curto ou escuro. Grave a sala de novo.'
        : _fotos.isNotEmpty
        ? 'As ${_fotos.length} fotos já foram enviadas e ficam guardadas. '
              'Escolha como continuar:'
        : 'Verifique a internet e escolha como continuar:';
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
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
          erro,
          textAlign: TextAlign.center,
          style: tema.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          explicacao,
          textAlign: TextAlign.center,
          style: tema.textTheme.bodyMedium?.copyWith(
            color: const Color(0xFF4A5562),
          ),
        ),
        const SizedBox(height: 24),
        if (_semQuadros)
          FilledButton.icon(
            onPressed: () =>
                context.pushReplacement(caminhoSala(widget.chave, 'gravar')),
            icon: const Icon(Icons.videocam_outlined),
            label: const Text('Gravar de novo'),
          )
        else
          FilledButton.icon(
            onPressed: _executar,
            icon: const Icon(Icons.refresh),
            label: const Text('Tentar de novo'),
          ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: _contarAMao,
          child: const Text('Contar à mão'),
        ),
        const SizedBox(height: 4),
        TextButton(
          onPressed: () => context.pop(),
          child: const Text('Deixar para depois'),
        ),
      ],
    );
  }
}

/// Uma etapa do envio, com o ícone da situação.
class _LinhaEtapa extends StatelessWidget {
  const _LinhaEtapa({
    required this.situacao,
    required this.titulo,
    required this.detalhe,
  });

  /// 0 = ainda não, 1 = agora, 2 = feita.
  final int situacao;
  final String titulo;
  final String detalhe;

  @override
  Widget build(BuildContext context) {
    final Widget icone = switch (situacao) {
      2 => const CircleAvatar(
        radius: 13,
        backgroundColor: corVerificada,
        child: Icon(Icons.check, size: 16, color: Colors.white),
      ),
      1 => const SizedBox.square(
        dimension: 26,
        child: Padding(
          padding: EdgeInsets.all(3),
          child: CircularProgressIndicator(strokeWidth: 3, color: corMarca),
        ),
      ),
      _ => Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFB7C0CA), width: 2),
        ),
      ),
    };
    return ListTile(
      leading: icone,
      title: Text(
        titulo,
        style: TextStyle(
          fontWeight: situacao == 1 ? FontWeight.w700 : FontWeight.w500,
          color: situacao == 0 ? const Color(0xFF8A94A0) : null,
        ),
      ),
      subtitle: Text(detalhe),
    );
  }
}

import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../app/rotas.dart';
import '../inventarios/dados.dart';

/// Vídeo que acabou de ser gravado (arquivo temporário no celular).
class VideoGravado {
  const VideoGravado(this.caminho, this.duracao);

  final String caminho;
  final Duration duracao;
}

/// Duração mínima e máxima do vídeo da sala.
const duracaoMinimaVideo = Duration(seconds: 5);
const duracaoMaximaVideo = Duration(seconds: 60);

/// Grava o vídeo da sala, sem áudio. Para sozinho na duração máxima.
class TelaGravar extends StatefulWidget {
  const TelaGravar({super.key, required this.chave});

  final ChaveSala chave;

  @override
  State<TelaGravar> createState() => _TelaGravarState();
}

class _TelaGravarState extends State<TelaGravar> with WidgetsBindingObserver {
  CameraController? _camera;
  String? _erro;
  final _relogio = Stopwatch();
  Timer? _tique;
  bool _gravando = false;
  bool _parando = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _abrirCamera();
  }

  Future<void> _abrirCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        setState(() => _erro = 'Este aparelho não tem câmera disponível.');
        return;
      }
      final traseira = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
      final camera = CameraController(
        traseira,
        ResolutionPreset.veryHigh, // 1080p: sobra para quadros de 1568 px
        enableAudio: false,
      );
      await camera.initialize();
      if (!mounted) {
        await camera.dispose();
        return;
      }
      setState(() => _camera = camera);
    } on CameraException catch (e) {
      if (!mounted) return;
      setState(
        () => _erro = e.code.contains('AccessDenied')
            ? 'O app precisa da permissão da câmera. Libere nas '
                  'configurações do celular e volte aqui.'
            : 'Não foi possível abrir a câmera (${e.code}).',
      );
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Saiu do app no meio da gravação: descarta, para não deixar vídeo parado.
    if (state == AppLifecycleState.inactive && _gravando) _parar(usar: false);
  }

  Future<void> _iniciar() async {
    final camera = _camera;
    if (camera == null || _gravando) return;
    try {
      await camera.startVideoRecording();
    } on CameraException catch (e) {
      setState(() => _erro = 'Não foi possível gravar (${e.code}).');
      return;
    }
    _relogio
      ..reset()
      ..start();
    _tique = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (_relogio.elapsed >= duracaoMaximaVideo) {
        _parar(usar: true);
      } else if (mounted) {
        setState(() {});
      }
    });
    setState(() => _gravando = true);
  }

  Future<void> _parar({required bool usar}) async {
    final camera = _camera;
    if (camera == null || !_gravando || _parando) return;
    _parando = true;
    _tique?.cancel();
    _relogio.stop();
    final duracao = _relogio.elapsed;
    try {
      final arquivo = await camera.stopVideoRecording();
      if (!mounted) return;
      if (usar) {
        context.pushReplacement(
          caminhoSala(widget.chave, 'processar'),
          extra: VideoGravado(arquivo.path, duracao),
        );
        return;
      }
      // Descartado: o vídeo não fica no celular.
      final descartado = File(arquivo.path);
      if (descartado.existsSync()) descartado.deleteSync();
    } on CameraException catch (e) {
      if (mounted) setState(() => _erro = 'A gravação falhou (${e.code}).');
    }
    _parando = false;
    if (mounted) setState(() => _gravando = false);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _tique?.cancel();
    _camera?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final camera = _camera;
    final decorrido = _relogio.elapsed;
    final podeParar = decorrido >= duracaoMinimaVideo;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('Filmar a sala'),
      ),
      body: _erro != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _erro!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            )
          : camera == null
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Column(
                children: [
                  Expanded(child: Center(child: CameraPreview(camera))),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        if (_gravando) ...[
                          LinearProgressIndicator(
                            value:
                                decorrido.inMilliseconds /
                                duracaoMaximaVideo.inMilliseconds,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            podeParar
                                ? '${decorrido.inSeconds} s · pode parar '
                                      '(máximo ${duracaoMaximaVideo.inSeconds} s)'
                                : '${decorrido.inSeconds} s · continue até '
                                      '${duracaoMinimaVideo.inSeconds} s, girando devagar',
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.white,
                                  ),
                                  onPressed: () => _parar(usar: false),
                                  child: const Text('Descartar'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: FilledButton.icon(
                                  onPressed: podeParar
                                      ? () => _parar(usar: true)
                                      : null,
                                  icon: const Icon(Icons.stop),
                                  label: const Text('Concluir'),
                                ),
                              ),
                            ],
                          ),
                        ] else ...[
                          const Text(
                            'Fique na porta e toque em gravar.',
                            style: TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: _iniciar,
                              icon: const Icon(Icons.fiber_manual_record),
                              label: const Padding(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                child: Text('Gravar'),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

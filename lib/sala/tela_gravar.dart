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
const duracaoMinimaVideo = Duration(seconds: 3);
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

  /// Dica por cima da imagem, conforme o tempo de gravação.
  String _dica(Duration decorrido) {
    if (!_gravando) return 'Fique na porta e toque no botão vermelho.';
    if (decorrido < duracaoMinimaVideo) {
      return 'Continue girando devagar, mostrando a sala inteira.';
    }
    if (decorrido < duracaoMaximaVideo - const Duration(seconds: 10)) {
      return 'Continue girando devagar… mostre embaixo das mesas. '
          'Pode concluir quando voltar à porta.';
    }
    return 'Quase no limite: a gravação para sozinha em '
        '${(duracaoMaximaVideo - decorrido).inSeconds} s.';
  }

  static String _tempo(Duration d) =>
      '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final camera = _camera;
    final decorrido = _relogio.elapsed;
    final podeParar = _gravando && decorrido >= duracaoMinimaVideo;
    const branco = TextStyle(
      color: Colors.white,
      fontSize: 15,
      fontWeight: FontWeight.w600,
    );
    return Scaffold(
      backgroundColor: Colors.black,
      body: _erro != null
          ? SafeArea(
              child: Stack(
                children: [
                  const Align(
                    alignment: Alignment.topLeft,
                    child: CloseButton(color: Colors.white),
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        _erro!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : camera == null
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              fit: StackFit.expand,
              children: [
                Center(child: CameraPreview(camera)),
                SafeArea(
                  child: Column(
                    children: [
                      // Alto: fechar e o relógio da gravação.
                      SizedBox(
                        height: 56,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            if (!_gravando)
                              const Align(
                                alignment: Alignment.centerLeft,
                                child: CloseButton(color: Colors.white),
                              ),
                            if (_gravando)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD32F2F),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '● REC ${_tempo(decorrido)}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      // Dica por cima da imagem.
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.threesixty,
                              color: Color(0xFF8FD19E),
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _dica(decorrido),
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Embaixo: Descartar, botão de gravar e Concluir.
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 0, 8, 20),
                        child: Row(
                          children: [
                            Expanded(
                              child: _gravando
                                  ? TextButton(
                                      onPressed: () => _parar(usar: false),
                                      child: const Text(
                                        'Descartar',
                                        style: branco,
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                            _BotaoGravar(
                              gravando: _gravando,
                              aoTocar: _gravando
                                  ? (podeParar
                                        ? () => _parar(usar: true)
                                        : null)
                                  : _iniciar,
                            ),
                            Expanded(
                              child: _gravando
                                  ? TextButton(
                                      onPressed: podeParar
                                          ? () => _parar(usar: true)
                                          : null,
                                      child: Text(
                                        'Concluir',
                                        style: branco.copyWith(
                                          color: podeParar
                                              ? Colors.white
                                              : Colors.white38,
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

/// Botão redondo de gravar: anel branco com círculo vermelho (parado) ou
/// quadrado vermelho arredondado (gravando).
class _BotaoGravar extends StatelessWidget {
  const _BotaoGravar({required this.gravando, required this.aoTocar});

  final bool gravando;
  final VoidCallback? aoTocar;

  @override
  Widget build(BuildContext context) {
    final tamanho = gravando ? 30.0 : 58.0;
    return Semantics(
      button: true,
      label: gravando ? 'Concluir gravação' : 'Gravar',
      child: GestureDetector(
        onTap: aoTocar,
        child: Container(
          width: 78,
          height: 78,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 5),
          ),
          alignment: Alignment.center,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: tamanho,
            height: tamanho,
            decoration: BoxDecoration(
              color: const Color(0xFFD32F2F)
                  .withValues(alpha: gravando && aoTocar == null ? .6 : 1),
              borderRadius: BorderRadius.circular(gravando ? 7 : 29),
            ),
          ),
        ),
      ),
    );
  }
}

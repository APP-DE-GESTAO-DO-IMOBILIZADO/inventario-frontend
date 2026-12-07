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
import '../inventarios/dados.dart';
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

class _TelaProcessamentoState extends ConsumerState<TelaProcessamento> {
  String _texto = 'Preparando...';
  double? _progresso;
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

  void _mostrar(String texto, [double? progresso]) {
    if (!mounted) return;
    setState(() {
      _texto = texto;
      _progresso = progresso;
    });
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
          aoAvancar: (feitos, total) => _mostrar(
            'Tirando as fotos do vídeo ($feitos de $total)...',
            total == 0 ? null : feitos / total,
          ),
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
        _mostrar(
          'Enviando as fotos (${i + 1} de ${quadros.length})...',
          i / quadros.length,
        );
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
      _mostrar('Pedindo a contagem por IA...');
      await api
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
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vídeo enviado. A IA já está analisando.'),
        ),
      );
      context.pop();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _iaIndisponivel = codigoHttp(e) == 503;
        _erro = _iaIndisponivel
            ? 'A contagem por IA está indisponível agora. As fotos já foram '
                  'enviadas; você pode contar manualmente.'
            : mensagemErro(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final erro = _erro;
    return Scaffold(
      appBar: AppBar(title: const Text('Enviando para análise')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: erro == null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    LinearProgressIndicator(value: _progresso),
                    const SizedBox(height: 16),
                    Text(_texto, textAlign: TextAlign.center),
                    const SizedBox(height: 8),
                    Text(
                      'Mantenha o app aberto.',
                      style: tema.textTheme.bodySmall,
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 40,
                      color: tema.colorScheme.error,
                    ),
                    const SizedBox(height: 12),
                    Text(erro, textAlign: TextAlign.center),
                    const SizedBox(height: 24),
                    if (_semQuadros)
                      FilledButton(
                        onPressed: () => context.pushReplacement(
                          caminhoSala(widget.chave, 'gravar'),
                        ),
                        child: const Text('Gravar de novo'),
                      )
                    else
                      FilledButton(
                        onPressed: _executar,
                        child: const Text('Tentar de novo'),
                      ),
                    const SizedBox(height: 8),
                    OutlinedButton(
                      onPressed: () => context.pushReplacement(
                        caminhoSala(widget.chave, 'manual'),
                      ),
                      child: const Text('Contar manualmente'),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

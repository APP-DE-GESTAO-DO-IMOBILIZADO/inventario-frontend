import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:get_thumbnail_video/index.dart';
import 'package:get_thumbnail_video/video_thumbnail.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

/// Lado maior de cada quadro enviado, em pixels.
const ladoMaiorQuadro = 1568;

/// Instantes (em milissegundos) dos quadros a tirar do vídeo: um a cada
/// [passo], no máximo [maximo], sempre com o primeiro e o último.
List<int> instantesDosQuadros(
  Duration duracao, {
  Duration passo = const Duration(seconds: 2),
  int maximo = 20,
}) {
  // O último quadro fica um pouco antes do fim: no fim exato pode não haver imagem.
  final fim = math.max(0, duracao.inMilliseconds - 300);
  final instantes = <int>[
    for (var t = 0; t < fim; t += passo.inMilliseconds) t,
  ];
  if (instantes.isEmpty || instantes.last != fim) instantes.add(fim);
  if (instantes.length <= maximo) return instantes;
  final ultimo = instantes.length - 1;
  return [
    for (var i = 0; i < maximo; i++)
      instantes[(i * ultimo / (maximo - 1)).round()],
  ];
}

/// Tira os quadros do vídeo e grava cada um como JPEG em [pasta].
/// Devolve os arquivos na ordem do vídeo.
Future<List<File>> extrairQuadros({
  required String video,
  required Duration duracao,
  required Directory pasta,
  void Function(int feitos, int total)? aoAvancar,
}) async {
  final instantes = instantesDosQuadros(duracao);
  final arquivos = <File>[];
  for (var i = 0; i < instantes.length; i++) {
    aoAvancar?.call(i, instantes.length);
    Uint8List bruto;
    try {
      bruto = await VideoThumbnail.thumbnailData(
        video: video,
        imageFormat: ImageFormat.JPEG,
        timeMs: instantes[i],
        quality: 90,
      );
    } catch (_) {
      // Um instante sem imagem (fim do vídeo) não impede os outros.
      continue;
    }
    if (bruto.isEmpty) continue;
    final jpeg = await compute(_ajustarTamanho, bruto);
    final arquivo = File(
      p.join(pasta.path, 'quadro_${i.toString().padLeft(2, '0')}.jpg'),
    );
    await arquivo.writeAsBytes(jpeg, flush: true);
    arquivos.add(arquivo);
  }
  aoAvancar?.call(instantes.length, instantes.length);
  return arquivos;
}

/// Reduz a imagem para o lado maior ficar em [ladoMaiorQuadro] e regrava em
/// JPEG. Regravar também descarta os metadados (como o GPS).
Uint8List _ajustarTamanho(Uint8List bytes) {
  final imagem = img.decodeImage(bytes);
  if (imagem == null) return bytes;
  final maior = math.max(imagem.width, imagem.height);
  final saida = maior <= ladoMaiorQuadro
      ? imagem
      : img.copyResize(
          imagem,
          width: imagem.width >= imagem.height ? ladoMaiorQuadro : null,
          height: imagem.height > imagem.width ? ladoMaiorQuadro : null,
          interpolation: img.Interpolation.average,
        );
  return img.encodeJpg(saida, quality: 85);
}

import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;

import '../api/cliente_api.dart';

/// Bytes de uma foto guardada no servidor (o download exige o login).
final fotoProvider = FutureProvider.autoDispose.family<Uint8List, String>((
  ref,
  fotoId,
) async {
  final r = await ref
      .watch(dioProvider)
      .get<List<int>>(
        '/v1/fotos/$fotoId',
        options: Options(responseType: ResponseType.bytes),
      );
  return Uint8List.fromList(r.data!);
});

/// Abre a câmera, envia a foto do bem para a sala e devolve o id dela.
/// Null se a pessoa desistiu. Lança erro da API se o envio falhar.
Future<String?> tirarFotoDoBem(
  WidgetRef ref, {
  required String inventarioId,
  required String salaId,
}) async {
  final foto = await ImagePicker().pickImage(
    source: ImageSource.camera,
    maxWidth: 1600,
    maxHeight: 1600,
    imageQuality: 80,
  );
  if (foto == null) return null;
  final r = await ref
      .read(clienteApiProvider)
      .getFotosApi()
      .enviarFotoV1InventariosInventarioIdSalasSalaIdFotosPost(
        inventarioId: inventarioId,
        salaId: salaId,
        arquivo: await MultipartFile.fromFile(
          foto.path,
          filename: p.basename(foto.path),
          contentType: DioMediaType('image', 'jpeg'),
        ),
        finalidade: 'bem',
      );
  return r.data!.id;
}

/// Miniatura da foto do bem. Tocar abre a foto inteira. Sem acesso à foto
/// (ex.: perfil fiscal), mostra só o ícone de foto.
class MiniaturaFoto extends ConsumerWidget {
  const MiniaturaFoto(this.fotoId, {super.key, this.tamanho = 44});

  final String fotoId;
  final double tamanho;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final foto = ref.watch(fotoProvider(fotoId));
    final cores = Theme.of(context).colorScheme;
    return SizedBox.square(
      dimension: tamanho,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: foto.when(
          data: (bytes) => InkWell(
            onTap: () => showDialog<void>(
              context: context,
              builder: (context) => Dialog(
                insetPadding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InteractiveViewer(child: Image.memory(bytes)),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Fechar'),
                    ),
                  ],
                ),
              ),
            ),
            child: Image.memory(bytes, fit: BoxFit.cover),
          ),
          loading: () => ColoredBox(color: cores.surfaceContainerHighest),
          error: (_, _) => ColoredBox(
            color: cores.surfaceContainerHighest,
            child: Icon(Icons.photo_outlined, color: cores.outline),
          ),
        ),
      ),
    );
  }
}

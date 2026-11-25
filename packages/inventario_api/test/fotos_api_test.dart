import 'package:test/test.dart';
import 'package:inventario_api/inventario_api.dart';


/// tests for FotosApi
void main() {
  final instance = InventarioApi().getFotosApi();

  group(FotosApi, () {
    // Baixar Foto
    //
    //Future<JsonObject> baixarFotoV1FotosFotoIdGet(String fotoId) async
    test('test baixarFotoV1FotosFotoIdGet', () async {
      // TODO
    });

    // Enviar Foto
    //
    //Future<FotoEnviada> enviarFotoV1InventariosInventarioIdSalasSalaIdFotosPost(String inventarioId, String salaId, MultipartFile arquivo, String finalidade) async
    test('test enviarFotoV1InventariosInventarioIdSalasSalaIdFotosPost', () async {
      // TODO
    });

  });
}

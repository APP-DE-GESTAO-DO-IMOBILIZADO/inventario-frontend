import 'package:test/test.dart';
import 'package:inventario_api/inventario_api.dart';


/// tests for AuditoriaApi
void main() {
  final instance = InventarioApi().getAuditoriaApi();

  group(AuditoriaApi, () {
    // Consultar
    //
    //Future<BuiltList<RegistroAuditoriaSaida>> consultarV1AuditoriaGet({ String empresaId, String acao, String usuarioId, DateTime desde, int limite }) async
    test('test consultarV1AuditoriaGet', () async {
      // TODO
    });

  });
}

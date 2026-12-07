import 'package:test/test.dart';
import 'package:inventario_api/inventario_api.dart';


/// tests for AuditoriaApi
void main() {
  final instance = InventarioApi().getAuditoriaApi();

  group(AuditoriaApi, () {
    // Consultar
    //
    //Future<BuiltList<RegistroAuditoriaSaida>> consultarV1AuditoriaGet({ String empresaId, String salaId, String acao, String usuarioId, DateTime desde, DateTime ate, int limite }) async
    test('test consultarV1AuditoriaGet', () async {
      // TODO
    });

    // Quem Mais Mudou
    //
    // Quantos registros de alteração cada usuário tem, do maior para o menor. Sem o filtro de ação, entradas no sistema e downloads não contam.
    //
    //Future<BuiltList<AtividadeUsuario>> quemMaisMudouV1AuditoriaUsuariosGet({ String empresaId, String salaId, String acao, DateTime desde, DateTime ate }) async
    test('test quemMaisMudouV1AuditoriaUsuariosGet', () async {
      // TODO
    });

  });
}

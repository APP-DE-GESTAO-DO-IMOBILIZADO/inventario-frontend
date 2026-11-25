import 'package:test/test.dart';
import 'package:inventario_api/inventario_api.dart';


/// tests for IaApi
void main() {
  final instance = InventarioApi().getIaApi();

  group(IaApi, () {
    // Consultar Analise
    //
    //Future<AnaliseSaida> consultarAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesAnaliseIdGet(String inventarioId, String salaId, String analiseId) async
    test('test consultarAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesAnaliseIdGet', () async {
      // TODO
    });

    // Listar Analises
    //
    //Future<BuiltList<AnaliseSaida>> listarAnalisesV1InventariosInventarioIdSalasSalaIdAnalisesGet(String inventarioId, String salaId) async
    test('test listarAnalisesV1InventariosInventarioIdSalasSalaIdAnalisesGet', () async {
      // TODO
    });

    // Pedir Analise
    //
    // Pede a contagem por IA. Responde na hora; o resultado sai em GET .../analises/{id}.
    //
    //Future<AnalisePedida> pedirAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesPost(String inventarioId, String salaId, PedidoAnalise pedidoAnalise) async
    test('test pedirAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesPost', () async {
      // TODO
    });

  });
}

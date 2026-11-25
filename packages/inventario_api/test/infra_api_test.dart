import 'package:test/test.dart';
import 'package:inventario_api/inventario_api.dart';


/// tests for InfraApi
void main() {
  final instance = InventarioApi().getInfraApi();

  group(InfraApi, () {
    // Saude
    //
    //Future<BuiltMap<String, String>> saudeSaudeGet() async
    test('test saudeSaudeGet', () async {
      // TODO
    });

  });
}

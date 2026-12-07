import 'package:test/test.dart';
import 'package:inventario_api/inventario_api.dart';


/// tests for UsuriosApi
void main() {
  final instance = InventarioApi().getUsuriosApi();

  group(UsuriosApi, () {
    // Alterar Usuario
    //
    //Future<UsuarioSaida> alterarUsuarioV1UsuariosUsuarioIdPatch(String usuarioId, UsuarioAlteracao usuarioAlteracao) async
    test('test alterarUsuarioV1UsuariosUsuarioIdPatch', () async {
      // TODO
    });

    // Criar Usuario
    //
    //Future<UsuarioCriado> criarUsuarioV1UsuariosPost(UsuarioNovo usuarioNovo) async
    test('test criarUsuarioV1UsuariosPost', () async {
      // TODO
    });

    // Listar Usuarios
    //
    //Future<BuiltList<UsuarioSaida>> listarUsuariosV1UsuariosGet() async
    test('test listarUsuariosV1UsuariosGet', () async {
      // TODO
    });

    // Nova Senha Provisoria
    //
    // Usuário esqueceu a senha ou a provisória venceu: gera outra (com novo prazo) e derruba as sessões abertas.
    //
    //Future<UsuarioCriado> novaSenhaProvisoriaV1UsuariosUsuarioIdSenhaProvisoriaPost(String usuarioId) async
    test('test novaSenhaProvisoriaV1UsuariosUsuarioIdSenhaProvisoriaPost', () async {
      // TODO
    });

  });
}

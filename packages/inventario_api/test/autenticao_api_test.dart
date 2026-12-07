import 'package:test/test.dart';
import 'package:inventario_api/inventario_api.dart';


/// tests for AutenticaoApi
void main() {
  final instance = InventarioApi().getAutenticaoApi();

  group(AutenticaoApi, () {
    // Eu
    //
    //Future<UsuarioSaida> euV1AuthEuGet() async
    test('test euV1AuthEuGet', () async {
      // TODO
    });

    // Login
    //
    // Toda falha tem a mesma resposta (e o mesmo custo de tempo): e-mail inexistente, senha errada, usuário desativado ou bloqueado. Assim não dá para descobrir quais e-mails estão cadastrados.  Senha provisória vencida (com a senha certa): 403, até o gestor gerar outra em POST /usuarios/{id}/senha-provisoria.
    //
    //Future<Tokens> loginV1AuthLoginPost(LoginEntrada loginEntrada) async
    test('test loginV1AuthLoginPost', () async {
      // TODO
    });

    // Renovar
    //
    //Future<Tokens> renovarV1AuthRenovarPost(RenovarEntrada renovarEntrada) async
    test('test renovarV1AuthRenovarPost', () async {
      // TODO
    });

    // Sair
    //
    //Future sairV1AuthSairPost(RenovarEntrada renovarEntrada) async
    test('test sairV1AuthSairPost', () async {
      // TODO
    });

    // Trocar Senha
    //
    // Troca a senha. Depois disso todos os tokens anteriores deixam de valer: o app precisa entrar de novo com a senha nova.
    //
    //Future trocarSenhaV1AuthTrocarSenhaPost(TrocarSenhaEntrada trocarSenhaEntrada) async
    test('test trocarSenhaV1AuthTrocarSenhaPost', () async {
      // TODO
    });

  });
}

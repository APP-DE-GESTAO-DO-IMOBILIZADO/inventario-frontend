import 'package:test/test.dart';
import 'package:inventario_api/inventario_api.dart';


/// tests for CadastroApi
void main() {
  final instance = InventarioApi().getCadastroApi();

  group(CadastroApi, () {
    // Alterar Empresa
    //
    //Future<EmpresaSaida> alterarEmpresaV1EmpresasEmpresaIdPatch(String empresaId, EmpresaAlteracao empresaAlteracao) async
    test('test alterarEmpresaV1EmpresasEmpresaIdPatch', () async {
      // TODO
    });

    // Alterar Sala
    //
    //Future<SalaSaida> alterarSalaV1SalasSalaIdPatch(String salaId, SalaAlteracao salaAlteracao) async
    test('test alterarSalaV1SalasSalaIdPatch', () async {
      // TODO
    });

    // Andamento
    //
    // Quantas salas já foram fechadas em cada empresa do usuário. Contam os inventários abertos; se todos já foram concluídos, o mais recente.
    //
    //Future<BuiltList<AndamentoEmpresa>> andamentoV1AndamentoGet() async
    test('test andamentoV1AndamentoGet', () async {
      // TODO
    });

    // Criar Empresa
    //
    //Future<EmpresaSaida> criarEmpresaV1EmpresasPost(EmpresaNova empresaNova) async
    test('test criarEmpresaV1EmpresasPost', () async {
      // TODO
    });

    // Criar Sala
    //
    //Future<SalaSaida> criarSalaV1EmpresasEmpresaIdSalasPost(String empresaId, SalaNova salaNova) async
    test('test criarSalaV1EmpresasEmpresaIdSalasPost', () async {
      // TODO
    });

    // Criar Unidade
    //
    //Future<UnidadeSaida> criarUnidadeV1EmpresasEmpresaIdUnidadesPost(String empresaId, UnidadeNova unidadeNova) async
    test('test criarUnidadeV1EmpresasEmpresaIdUnidadesPost', () async {
      // TODO
    });

    // Listar Categorias
    //
    // As categorias de bens e o que conta como UM bem em cada uma (ajuda da revisão).
    //
    //Future<BuiltList<CategoriaInfo>> listarCategoriasV1CategoriasGet() async
    test('test listarCategoriasV1CategoriasGet', () async {
      // TODO
    });

    // Listar Empresas
    //
    //Future<BuiltList<EmpresaSaida>> listarEmpresasV1EmpresasGet() async
    test('test listarEmpresasV1EmpresasGet', () async {
      // TODO
    });

    // Listar Salas
    //
    //Future<BuiltList<SalaSaida>> listarSalasV1EmpresasEmpresaIdSalasGet(String empresaId, { String unidadeId }) async
    test('test listarSalasV1EmpresasEmpresaIdSalasGet', () async {
      // TODO
    });

    // Listar Unidades
    //
    //Future<BuiltList<UnidadeSaida>> listarUnidadesV1EmpresasEmpresaIdUnidadesGet(String empresaId) async
    test('test listarUnidadesV1EmpresasEmpresaIdUnidadesGet', () async {
      // TODO
    });

    // Obter
    //
    //Future<EmpresaSaida> obterV1EmpresasEmpresaIdGet(String empresaId) async
    test('test obterV1EmpresasEmpresaIdGet', () async {
      // TODO
    });

  });
}

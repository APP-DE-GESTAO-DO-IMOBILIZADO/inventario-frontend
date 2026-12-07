import 'package:test/test.dart';
import 'package:inventario_api/inventario_api.dart';


/// tests for InventriosApi
void main() {
  final instance = InventarioApi().getInventriosApi();

  group(InventriosApi, () {
    // Assistente Importacao
    //
    // Passo 1 (sem mapeamento): cabeçalhos e sugestão de colunas. Passo 2 (com mapeamento): textos de categoria e sugestão de de-para (seção 10.2).
    //
    //Future<AssistenteImportacao> assistenteImportacaoV1InventariosInventarioIdBaseAssistentePost(String inventarioId, MultipartFile arquivo, { String mapeamento }) async
    test('test assistenteImportacaoV1InventariosInventarioIdBaseAssistentePost', () async {
      // TODO
    });

    // Baixar Relatorio Unidade
    //
    //Future<JsonObject> baixarRelatorioUnidadeV1InventariosInventarioIdUnidadesUnidadeIdRelatorioGet(String inventarioId, String unidadeId) async
    test('test baixarRelatorioUnidadeV1InventariosInventarioIdUnidadesUnidadeIdRelatorioGet', () async {
      // TODO
    });

    // Conciliacao
    //
    // Seção 9.2: resumo das três listas, alertas e salas sem inventário.
    //
    //Future<ConciliacaoInventario> conciliacaoV1InventariosInventarioIdConciliacaoGet(String inventarioId) async
    test('test conciliacaoV1InventariosInventarioIdConciliacaoGet', () async {
      // TODO
    });

    // Concluir
    //
    // Encerra o inventário. Exige todas as salas ativas da empresa fechadas.
    //
    //Future<InventarioSaida> concluirV1InventariosInventarioIdConcluirPost(String inventarioId) async
    test('test concluirV1InventariosInventarioIdConcluirPost', () async {
      // TODO
    });

    // Criar Inventario
    //
    //Future<InventarioSaida> criarInventarioV1EmpresasEmpresaIdInventariosPost(String empresaId, InventarioNovo inventarioNovo) async
    test('test criarInventarioV1EmpresasEmpresaIdInventariosPost', () async {
      // TODO
    });

    // Exportacao
    //
    //Future<JsonObject> exportacaoV1InventariosInventarioIdExportacaoGet(String inventarioId) async
    test('test exportacaoV1InventariosInventarioIdExportacaoGet', () async {
      // TODO
    });

    // Fechar Unidade
    //
    // Relatório da unidade (RF-20). Só com todas as salas ativas da unidade fechadas.
    //
    //Future<UnidadeFechada> fecharUnidadeV1InventariosInventarioIdUnidadesUnidadeIdFecharPost(String inventarioId, String unidadeId) async
    test('test fecharUnidadeV1InventariosInventarioIdUnidadesUnidadeIdFecharPost', () async {
      // TODO
    });

    // Importar
    //
    // Importa e congela a base de abertura. Com qualquer erro, nada é gravado (422).
    //
    //Future<BaseImportada> importarV1InventariosInventarioIdBasePost(String inventarioId, MultipartFile arquivo, String configuracao) async
    test('test importarV1InventariosInventarioIdBasePost', () async {
      // TODO
    });

    // Listar Inventarios
    //
    //Future<BuiltList<InventarioSaida>> listarInventariosV1EmpresasEmpresaIdInventariosGet(String empresaId) async
    test('test listarInventariosV1EmpresasEmpresaIdInventariosGet', () async {
      // TODO
    });

    // Obter
    //
    //Future<InventarioSaida> obterV1InventariosInventarioIdGet(String inventarioId) async
    test('test obterV1InventariosInventarioIdGet', () async {
      // TODO
    });

    // Relatorio Erros
    //
    // Os mesmos erros da importação, em Excel, para o cliente corrigir a planilha.
    //
    //Future<JsonObject> relatorioErrosV1InventariosInventarioIdBaseRelatorioErrosPost(String inventarioId, MultipartFile arquivo, String configuracao) async
    test('test relatorioErrosV1InventariosInventarioIdBaseRelatorioErrosPost', () async {
      // TODO
    });

    // Unidades Fechadas
    //
    // Unidades já fechadas neste inventário (relatório em .../unidades/{id}/relatorio).
    //
    //Future<BuiltList<UnidadeFechadaInfo>> unidadesFechadasV1InventariosInventarioIdUnidadesFechadasGet(String inventarioId) async
    test('test unidadesFechadasV1InventariosInventarioIdUnidadesFechadasGet', () async {
      // TODO
    });

  });
}

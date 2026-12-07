import 'package:test/test.dart';
import 'package:inventario_api/inventario_api.dart';


/// tests for CampoApi
void main() {
  final instance = InventarioApi().getCampoApi();

  group(CampoApi, () {
    // Ajustar
    //
    // Ajuste com motivo (seção 9.1, RF-18). Gera versão nova; a anterior fica guardada.
    //
    //Future<ContagemRegistrada> ajustarV1InventariosInventarioIdSalasSalaIdContagemAjustesPost(String inventarioId, String salaId, AjusteContagem ajusteContagem) async
    test('test ajustarV1InventariosInventarioIdSalasSalaIdContagemAjustesPost', () async {
      // TODO
    });

    // Alterar Bem
    //
    // Corrige um bem registrado (categoria, plaqueta, estado, descrição). Sala fechada não aceita: reabra antes. O que mudou fica na trilha, com o valor anterior.
    //
    //Future<BemDaSala> alterarBemV1InventariosInventarioIdLeiturasLeituraIdPatch(String inventarioId, String leituraId, LeituraAlteracao leituraAlteracao) async
    test('test alterarBemV1InventariosInventarioIdLeiturasLeituraIdPatch', () async {
      // TODO
    });

    // Atividade Da Sala
    //
    // Calendário da sala: em quais dias do mês ela foi verificada (trabalho de campo: contagem, bem, foto, fechamento...). Todos os perfis veem os dias; quem mexeu, só admin e gestor.
    //
    //Future<AtividadeSala> atividadeDaSalaV1InventariosInventarioIdSalasSalaIdAtividadeGet(String inventarioId, String salaId, String mes, { int fusoMin }) async
    test('test atividadeDaSalaV1InventariosInventarioIdSalasSalaIdAtividadeGet', () async {
      // TODO
    });

    // Baixar Relatorio
    //
    //Future<JsonObject> baixarRelatorioV1InventariosInventarioIdSalasSalaIdRelatorioGet(String inventarioId, String salaId) async
    test('test baixarRelatorioV1InventariosInventarioIdSalasSalaIdRelatorioGet', () async {
      // TODO
    });

    // Cancelar Leitura
    //
    // Registro feito por engano. Não é apagado: fica cancelado, com o motivo na trilha.
    //
    //Future cancelarLeituraV1InventariosInventarioIdLeiturasLeituraIdCancelarPost(String inventarioId, String leituraId, CancelarLeitura cancelarLeitura) async
    test('test cancelarLeituraV1InventariosInventarioIdLeiturasLeituraIdCancelarPost', () async {
      // TODO
    });

    // Confirmar Local
    //
    // Conflito de localização (seção 9.1): o bem está nesta sala; as leituras do mesmo código em outras salas abertas viram 'movida'.
    //
    //Future<LocalConfirmado> confirmarLocalV1InventariosInventarioIdSalasSalaIdConfirmarLocalPost(String inventarioId, String salaId, ConfirmarLocal confirmarLocal) async
    test('test confirmarLocalV1InventariosInventarioIdSalasSalaIdConfirmarLocalPost', () async {
      // TODO
    });

    // Fechar
    //
    // Fecha a sala: gera o relatório (RF-20), guarda como evidência e trava a sala.
    //
    //Future<SalaFechada> fecharV1InventariosInventarioIdSalasSalaIdFecharPost(String inventarioId, String salaId, FecharSala fecharSala) async
    test('test fecharV1InventariosInventarioIdSalasSalaIdFecharPost', () async {
      // TODO
    });

    // Justificar
    //
    // Justificativa padronizada (RF-17). Só vale para uma pendência que existe agora.
    //
    //Future<EstadoSala> justificarV1InventariosInventarioIdSalasSalaIdJustificativasPost(String inventarioId, String salaId, JustificativaEntrada justificativaEntrada) async
    test('test justificarV1InventariosInventarioIdSalasSalaIdJustificativasPost', () async {
      // TODO
    });

    // Listar Bens
    //
    // Todos os bens registrados no inventário, com a sala de cada um.
    //
    //Future<BuiltList<BemDaSala>> listarBensV1InventariosInventarioIdLeiturasGet(String inventarioId) async
    test('test listarBensV1InventariosInventarioIdLeiturasGet', () async {
      // TODO
    });

    // Listar Salas
    //
    // Painel do inventário: situação de cada sala (base do RF-23).
    //
    //Future<BuiltList<SalaPainel>> listarSalasV1InventariosInventarioIdSalasGet(String inventarioId) async
    test('test listarSalasV1InventariosInventarioIdSalasGet', () async {
      // TODO
    });

    // Obter Estado
    //
    //Future<EstadoSala> obterEstadoV1InventariosInventarioIdSalasSalaIdGet(String inventarioId, String salaId) async
    test('test obterEstadoV1InventariosInventarioIdSalasSalaIdGet', () async {
      // TODO
    });

    // Reabrir
    //
    // Reabre uma sala fechada, com motivo. O fechamento e o relatório anteriores ficam guardados; a sala volta a aceitar alterações e precisa ser fechada de novo.  Admin e gestor reabrem a qualquer hora (correção). Os outros perfis abrem a sala para a verificação de um novo dia: só quando ela foi fechada num dia anterior.
    //
    //Future<EstadoSala> reabrirV1InventariosInventarioIdSalasSalaIdReabrirPost(String inventarioId, String salaId, ReabrirSala reabrirSala) async
    test('test reabrirV1InventariosInventarioIdSalasSalaIdReabrirPost', () async {
      // TODO
    });

    // Receber Leituras
    //
    // Sincronização do app offline (RNF-02). Idempotente: o id vem do celular, então reenviar o mesmo lote não duplica. Cada leitura recebe um resultado próprio.  O resultado só chega ao app depois do commit: \"aceita\" significa gravada de fato.
    //
    //Future<BuiltList<ResultadoLeitura>> receberLeiturasV1InventariosInventarioIdLeiturasLotePost(String inventarioId, LoteLeituras loteLeituras) async
    test('test receberLeiturasV1InventariosInventarioIdLeiturasLotePost', () async {
      // TODO
    });

    // Registrar Contagem
    //
    // Primeira contagem da sala: digitada (sem IA) ou revisão da sugestão da IA. Mudanças depois disso são ajustes com motivo (/contagem/ajustes).
    //
    //Future<ContagemRegistrada> registrarContagemV1InventariosInventarioIdSalasSalaIdContagemPost(String inventarioId, String salaId, Dados dados) async
    test('test registrarContagemV1InventariosInventarioIdSalasSalaIdContagemPost', () async {
      // TODO
    });

  });
}

# inventario_api.api.CampoApi

## Load the API package
```dart
import 'package:inventario_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ajustarV1InventariosInventarioIdSalasSalaIdContagemAjustesPost**](CampoApi.md#ajustarv1inventariosinventarioidsalassalaidcontagemajustespost) | **POST** /v1/inventarios/{inventario_id}/salas/{sala_id}/contagem/ajustes | Ajustar
[**alterarBemV1InventariosInventarioIdLeiturasLeituraIdPatch**](CampoApi.md#alterarbemv1inventariosinventarioidleiturasleituraidpatch) | **PATCH** /v1/inventarios/{inventario_id}/leituras/{leitura_id} | Alterar Bem
[**atividadeDaSalaV1InventariosInventarioIdSalasSalaIdAtividadeGet**](CampoApi.md#atividadedasalav1inventariosinventarioidsalassalaidatividadeget) | **GET** /v1/inventarios/{inventario_id}/salas/{sala_id}/atividade | Atividade Da Sala
[**baixarRelatorioV1InventariosInventarioIdSalasSalaIdRelatorioGet**](CampoApi.md#baixarrelatoriov1inventariosinventarioidsalassalaidrelatorioget) | **GET** /v1/inventarios/{inventario_id}/salas/{sala_id}/relatorio | Baixar Relatorio
[**cancelarLeituraV1InventariosInventarioIdLeiturasLeituraIdCancelarPost**](CampoApi.md#cancelarleiturav1inventariosinventarioidleiturasleituraidcancelarpost) | **POST** /v1/inventarios/{inventario_id}/leituras/{leitura_id}/cancelar | Cancelar Leitura
[**confirmarLocalV1InventariosInventarioIdSalasSalaIdConfirmarLocalPost**](CampoApi.md#confirmarlocalv1inventariosinventarioidsalassalaidconfirmarlocalpost) | **POST** /v1/inventarios/{inventario_id}/salas/{sala_id}/confirmar-local | Confirmar Local
[**fecharV1InventariosInventarioIdSalasSalaIdFecharPost**](CampoApi.md#fecharv1inventariosinventarioidsalassalaidfecharpost) | **POST** /v1/inventarios/{inventario_id}/salas/{sala_id}/fechar | Fechar
[**justificarV1InventariosInventarioIdSalasSalaIdJustificativasPost**](CampoApi.md#justificarv1inventariosinventarioidsalassalaidjustificativaspost) | **POST** /v1/inventarios/{inventario_id}/salas/{sala_id}/justificativas | Justificar
[**listarBensV1InventariosInventarioIdLeiturasGet**](CampoApi.md#listarbensv1inventariosinventarioidleiturasget) | **GET** /v1/inventarios/{inventario_id}/leituras | Listar Bens
[**listarSalasV1InventariosInventarioIdSalasGet**](CampoApi.md#listarsalasv1inventariosinventarioidsalasget) | **GET** /v1/inventarios/{inventario_id}/salas | Listar Salas
[**obterEstadoV1InventariosInventarioIdSalasSalaIdGet**](CampoApi.md#obterestadov1inventariosinventarioidsalassalaidget) | **GET** /v1/inventarios/{inventario_id}/salas/{sala_id} | Obter Estado
[**reabrirV1InventariosInventarioIdSalasSalaIdReabrirPost**](CampoApi.md#reabrirv1inventariosinventarioidsalassalaidreabrirpost) | **POST** /v1/inventarios/{inventario_id}/salas/{sala_id}/reabrir | Reabrir
[**receberLeiturasV1InventariosInventarioIdLeiturasLotePost**](CampoApi.md#receberleiturasv1inventariosinventarioidleituraslotepost) | **POST** /v1/inventarios/{inventario_id}/leituras/lote | Receber Leituras
[**registrarContagemV1InventariosInventarioIdSalasSalaIdContagemPost**](CampoApi.md#registrarcontagemv1inventariosinventarioidsalassalaidcontagempost) | **POST** /v1/inventarios/{inventario_id}/salas/{sala_id}/contagem | Registrar Contagem


# **ajustarV1InventariosInventarioIdSalasSalaIdContagemAjustesPost**
> ContagemRegistrada ajustarV1InventariosInventarioIdSalasSalaIdContagemAjustesPost(inventarioId, salaId, ajusteContagem)

Ajustar

Ajuste com motivo (seção 9.1, RF-18). Gera versão nova; a anterior fica guardada.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 
final AjusteContagem ajusteContagem = ; // AjusteContagem | 

try {
    final response = api.ajustarV1InventariosInventarioIdSalasSalaIdContagemAjustesPost(inventarioId, salaId, ajusteContagem);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->ajustarV1InventariosInventarioIdSalasSalaIdContagemAjustesPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 
 **ajusteContagem** | [**AjusteContagem**](AjusteContagem.md)|  | 

### Return type

[**ContagemRegistrada**](ContagemRegistrada.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **alterarBemV1InventariosInventarioIdLeiturasLeituraIdPatch**
> BemDaSala alterarBemV1InventariosInventarioIdLeiturasLeituraIdPatch(inventarioId, leituraId, leituraAlteracao)

Alterar Bem

Corrige um bem registrado (categoria, plaqueta, estado, descrição). Sala fechada não aceita: reabra antes. O que mudou fica na trilha, com o valor anterior.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final String leituraId = leituraId_example; // String | 
final LeituraAlteracao leituraAlteracao = ; // LeituraAlteracao | 

try {
    final response = api.alterarBemV1InventariosInventarioIdLeiturasLeituraIdPatch(inventarioId, leituraId, leituraAlteracao);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->alterarBemV1InventariosInventarioIdLeiturasLeituraIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **leituraId** | **String**|  | 
 **leituraAlteracao** | [**LeituraAlteracao**](LeituraAlteracao.md)|  | 

### Return type

[**BemDaSala**](BemDaSala.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **atividadeDaSalaV1InventariosInventarioIdSalasSalaIdAtividadeGet**
> AtividadeSala atividadeDaSalaV1InventariosInventarioIdSalasSalaIdAtividadeGet(inventarioId, salaId, mes, fusoMin)

Atividade Da Sala

Calendário da sala: em quais dias do mês ela foi verificada (trabalho de campo: contagem, bem, foto, fechamento...). Todos os perfis veem os dias; quem mexeu, só admin e gestor.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 
final String mes = mes_example; // String | AAAA-MM
final int fusoMin = 56; // int | Fuso do aparelho, em minutos

try {
    final response = api.atividadeDaSalaV1InventariosInventarioIdSalasSalaIdAtividadeGet(inventarioId, salaId, mes, fusoMin);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->atividadeDaSalaV1InventariosInventarioIdSalasSalaIdAtividadeGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 
 **mes** | **String**| AAAA-MM | 
 **fusoMin** | **int**| Fuso do aparelho, em minutos | [optional] [default to -180]

### Return type

[**AtividadeSala**](AtividadeSala.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **baixarRelatorioV1InventariosInventarioIdSalasSalaIdRelatorioGet**
> JsonObject baixarRelatorioV1InventariosInventarioIdSalasSalaIdRelatorioGet(inventarioId, salaId)

Baixar Relatorio

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 

try {
    final response = api.baixarRelatorioV1InventariosInventarioIdSalasSalaIdRelatorioGet(inventarioId, salaId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->baixarRelatorioV1InventariosInventarioIdSalasSalaIdRelatorioGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 

### Return type

[**JsonObject**](JsonObject.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **cancelarLeituraV1InventariosInventarioIdLeiturasLeituraIdCancelarPost**
> cancelarLeituraV1InventariosInventarioIdLeiturasLeituraIdCancelarPost(inventarioId, leituraId, cancelarLeitura)

Cancelar Leitura

Registro feito por engano. Não é apagado: fica cancelado, com o motivo na trilha.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final String leituraId = leituraId_example; // String | 
final CancelarLeitura cancelarLeitura = ; // CancelarLeitura | 

try {
    api.cancelarLeituraV1InventariosInventarioIdLeiturasLeituraIdCancelarPost(inventarioId, leituraId, cancelarLeitura);
} catch on DioException (e) {
    print('Exception when calling CampoApi->cancelarLeituraV1InventariosInventarioIdLeiturasLeituraIdCancelarPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **leituraId** | **String**|  | 
 **cancelarLeitura** | [**CancelarLeitura**](CancelarLeitura.md)|  | 

### Return type

void (empty response body)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **confirmarLocalV1InventariosInventarioIdSalasSalaIdConfirmarLocalPost**
> LocalConfirmado confirmarLocalV1InventariosInventarioIdSalasSalaIdConfirmarLocalPost(inventarioId, salaId, confirmarLocal)

Confirmar Local

Conflito de localização (seção 9.1): o bem está nesta sala; as leituras do mesmo código em outras salas abertas viram 'movida'.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 
final ConfirmarLocal confirmarLocal = ; // ConfirmarLocal | 

try {
    final response = api.confirmarLocalV1InventariosInventarioIdSalasSalaIdConfirmarLocalPost(inventarioId, salaId, confirmarLocal);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->confirmarLocalV1InventariosInventarioIdSalasSalaIdConfirmarLocalPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 
 **confirmarLocal** | [**ConfirmarLocal**](ConfirmarLocal.md)|  | 

### Return type

[**LocalConfirmado**](LocalConfirmado.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **fecharV1InventariosInventarioIdSalasSalaIdFecharPost**
> SalaFechada fecharV1InventariosInventarioIdSalasSalaIdFecharPost(inventarioId, salaId, fecharSala)

Fechar

Fecha a sala: gera o relatório (RF-20), guarda como evidência e trava a sala.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 
final FecharSala fecharSala = ; // FecharSala | 

try {
    final response = api.fecharV1InventariosInventarioIdSalasSalaIdFecharPost(inventarioId, salaId, fecharSala);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->fecharV1InventariosInventarioIdSalasSalaIdFecharPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 
 **fecharSala** | [**FecharSala**](FecharSala.md)|  | 

### Return type

[**SalaFechada**](SalaFechada.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **justificarV1InventariosInventarioIdSalasSalaIdJustificativasPost**
> EstadoSala justificarV1InventariosInventarioIdSalasSalaIdJustificativasPost(inventarioId, salaId, justificativaEntrada)

Justificar

Justificativa padronizada (RF-17). Só vale para uma pendência que existe agora.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 
final JustificativaEntrada justificativaEntrada = ; // JustificativaEntrada | 

try {
    final response = api.justificarV1InventariosInventarioIdSalasSalaIdJustificativasPost(inventarioId, salaId, justificativaEntrada);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->justificarV1InventariosInventarioIdSalasSalaIdJustificativasPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 
 **justificativaEntrada** | [**JustificativaEntrada**](JustificativaEntrada.md)|  | 

### Return type

[**EstadoSala**](EstadoSala.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listarBensV1InventariosInventarioIdLeiturasGet**
> BuiltList<BemDaSala> listarBensV1InventariosInventarioIdLeiturasGet(inventarioId)

Listar Bens

Todos os bens registrados no inventário, com a sala de cada um.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 

try {
    final response = api.listarBensV1InventariosInventarioIdLeiturasGet(inventarioId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->listarBensV1InventariosInventarioIdLeiturasGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 

### Return type

[**BuiltList&lt;BemDaSala&gt;**](BemDaSala.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listarSalasV1InventariosInventarioIdSalasGet**
> BuiltList<SalaPainel> listarSalasV1InventariosInventarioIdSalasGet(inventarioId)

Listar Salas

Painel do inventário: situação de cada sala (base do RF-23).

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 

try {
    final response = api.listarSalasV1InventariosInventarioIdSalasGet(inventarioId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->listarSalasV1InventariosInventarioIdSalasGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 

### Return type

[**BuiltList&lt;SalaPainel&gt;**](SalaPainel.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **obterEstadoV1InventariosInventarioIdSalasSalaIdGet**
> EstadoSala obterEstadoV1InventariosInventarioIdSalasSalaIdGet(inventarioId, salaId)

Obter Estado

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 

try {
    final response = api.obterEstadoV1InventariosInventarioIdSalasSalaIdGet(inventarioId, salaId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->obterEstadoV1InventariosInventarioIdSalasSalaIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 

### Return type

[**EstadoSala**](EstadoSala.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reabrirV1InventariosInventarioIdSalasSalaIdReabrirPost**
> EstadoSala reabrirV1InventariosInventarioIdSalasSalaIdReabrirPost(inventarioId, salaId, reabrirSala)

Reabrir

Reabre uma sala fechada, com motivo. O fechamento e o relatório anteriores ficam guardados; a sala volta a aceitar alterações e precisa ser fechada de novo.  Admin e gestor reabrem a qualquer hora (correção). Os outros perfis abrem a sala para a verificação de um novo dia: só quando ela foi fechada num dia anterior.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 
final ReabrirSala reabrirSala = ; // ReabrirSala | 

try {
    final response = api.reabrirV1InventariosInventarioIdSalasSalaIdReabrirPost(inventarioId, salaId, reabrirSala);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->reabrirV1InventariosInventarioIdSalasSalaIdReabrirPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 
 **reabrirSala** | [**ReabrirSala**](ReabrirSala.md)|  | 

### Return type

[**EstadoSala**](EstadoSala.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **receberLeiturasV1InventariosInventarioIdLeiturasLotePost**
> BuiltList<ResultadoLeitura> receberLeiturasV1InventariosInventarioIdLeiturasLotePost(inventarioId, loteLeituras)

Receber Leituras

Sincronização do app offline (RNF-02). Idempotente: o id vem do celular, então reenviar o mesmo lote não duplica. Cada leitura recebe um resultado próprio.  O resultado só chega ao app depois do commit: \"aceita\" significa gravada de fato.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final LoteLeituras loteLeituras = ; // LoteLeituras | 

try {
    final response = api.receberLeiturasV1InventariosInventarioIdLeiturasLotePost(inventarioId, loteLeituras);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->receberLeiturasV1InventariosInventarioIdLeiturasLotePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **loteLeituras** | [**LoteLeituras**](LoteLeituras.md)|  | 

### Return type

[**BuiltList&lt;ResultadoLeitura&gt;**](ResultadoLeitura.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **registrarContagemV1InventariosInventarioIdSalasSalaIdContagemPost**
> ContagemRegistrada registrarContagemV1InventariosInventarioIdSalasSalaIdContagemPost(inventarioId, salaId, dados)

Registrar Contagem

Primeira contagem da sala: digitada (sem IA) ou revisão da sugestão da IA. Mudanças depois disso são ajustes com motivo (/contagem/ajustes).

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCampoApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 
final Dados dados = ; // Dados | 

try {
    final response = api.registrarContagemV1InventariosInventarioIdSalasSalaIdContagemPost(inventarioId, salaId, dados);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CampoApi->registrarContagemV1InventariosInventarioIdSalasSalaIdContagemPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 
 **dados** | [**Dados**](Dados.md)|  | 

### Return type

[**ContagemRegistrada**](ContagemRegistrada.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


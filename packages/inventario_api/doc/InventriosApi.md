# inventario_api.api.InventriosApi

## Load the API package
```dart
import 'package:inventario_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**assistenteImportacaoV1InventariosInventarioIdBaseAssistentePost**](InventriosApi.md#assistenteimportacaov1inventariosinventarioidbaseassistentepost) | **POST** /v1/inventarios/{inventario_id}/base/assistente | Assistente Importacao
[**baixarRelatorioUnidadeV1InventariosInventarioIdUnidadesUnidadeIdRelatorioGet**](InventriosApi.md#baixarrelatoriounidadev1inventariosinventarioidunidadesunidadeidrelatorioget) | **GET** /v1/inventarios/{inventario_id}/unidades/{unidade_id}/relatorio | Baixar Relatorio Unidade
[**conciliacaoV1InventariosInventarioIdConciliacaoGet**](InventriosApi.md#conciliacaov1inventariosinventarioidconciliacaoget) | **GET** /v1/inventarios/{inventario_id}/conciliacao | Conciliacao
[**concluirV1InventariosInventarioIdConcluirPost**](InventriosApi.md#concluirv1inventariosinventarioidconcluirpost) | **POST** /v1/inventarios/{inventario_id}/concluir | Concluir
[**criarInventarioV1EmpresasEmpresaIdInventariosPost**](InventriosApi.md#criarinventariov1empresasempresaidinventariospost) | **POST** /v1/empresas/{empresa_id}/inventarios | Criar Inventario
[**exportacaoV1InventariosInventarioIdExportacaoGet**](InventriosApi.md#exportacaov1inventariosinventarioidexportacaoget) | **GET** /v1/inventarios/{inventario_id}/exportacao | Exportacao
[**fecharUnidadeV1InventariosInventarioIdUnidadesUnidadeIdFecharPost**](InventriosApi.md#fecharunidadev1inventariosinventarioidunidadesunidadeidfecharpost) | **POST** /v1/inventarios/{inventario_id}/unidades/{unidade_id}/fechar | Fechar Unidade
[**importarV1InventariosInventarioIdBasePost**](InventriosApi.md#importarv1inventariosinventarioidbasepost) | **POST** /v1/inventarios/{inventario_id}/base | Importar
[**listarInventariosV1EmpresasEmpresaIdInventariosGet**](InventriosApi.md#listarinventariosv1empresasempresaidinventariosget) | **GET** /v1/empresas/{empresa_id}/inventarios | Listar Inventarios
[**obterV1InventariosInventarioIdGet**](InventriosApi.md#obterv1inventariosinventarioidget) | **GET** /v1/inventarios/{inventario_id} | Obter
[**relatorioErrosV1InventariosInventarioIdBaseRelatorioErrosPost**](InventriosApi.md#relatorioerrosv1inventariosinventarioidbaserelatorioerrospost) | **POST** /v1/inventarios/{inventario_id}/base/relatorio-erros | Relatorio Erros
[**unidadesFechadasV1InventariosInventarioIdUnidadesFechadasGet**](InventriosApi.md#unidadesfechadasv1inventariosinventarioidunidadesfechadasget) | **GET** /v1/inventarios/{inventario_id}/unidades/fechadas | Unidades Fechadas


# **assistenteImportacaoV1InventariosInventarioIdBaseAssistentePost**
> AssistenteImportacao assistenteImportacaoV1InventariosInventarioIdBaseAssistentePost(inventarioId, arquivo, mapeamento)

Assistente Importacao

Passo 1 (sem mapeamento): cabeçalhos e sugestão de colunas. Passo 2 (com mapeamento): textos de categoria e sugestão de de-para (seção 10.2).

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String inventarioId = inventarioId_example; // String | 
final MultipartFile arquivo = BINARY_DATA_HERE; // MultipartFile | 
final String mapeamento = mapeamento_example; // String | 

try {
    final response = api.assistenteImportacaoV1InventariosInventarioIdBaseAssistentePost(inventarioId, arquivo, mapeamento);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->assistenteImportacaoV1InventariosInventarioIdBaseAssistentePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **arquivo** | **MultipartFile**|  | 
 **mapeamento** | **String**|  | [optional] 

### Return type

[**AssistenteImportacao**](AssistenteImportacao.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **baixarRelatorioUnidadeV1InventariosInventarioIdUnidadesUnidadeIdRelatorioGet**
> JsonObject baixarRelatorioUnidadeV1InventariosInventarioIdUnidadesUnidadeIdRelatorioGet(inventarioId, unidadeId)

Baixar Relatorio Unidade

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String inventarioId = inventarioId_example; // String | 
final String unidadeId = unidadeId_example; // String | 

try {
    final response = api.baixarRelatorioUnidadeV1InventariosInventarioIdUnidadesUnidadeIdRelatorioGet(inventarioId, unidadeId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->baixarRelatorioUnidadeV1InventariosInventarioIdUnidadesUnidadeIdRelatorioGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **unidadeId** | **String**|  | 

### Return type

[**JsonObject**](JsonObject.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **conciliacaoV1InventariosInventarioIdConciliacaoGet**
> ConciliacaoInventario conciliacaoV1InventariosInventarioIdConciliacaoGet(inventarioId)

Conciliacao

Seção 9.2: resumo das três listas, alertas e salas sem inventário.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String inventarioId = inventarioId_example; // String | 

try {
    final response = api.conciliacaoV1InventariosInventarioIdConciliacaoGet(inventarioId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->conciliacaoV1InventariosInventarioIdConciliacaoGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 

### Return type

[**ConciliacaoInventario**](ConciliacaoInventario.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **concluirV1InventariosInventarioIdConcluirPost**
> InventarioSaida concluirV1InventariosInventarioIdConcluirPost(inventarioId)

Concluir

Encerra o inventário. Exige todas as salas ativas da empresa fechadas.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String inventarioId = inventarioId_example; // String | 

try {
    final response = api.concluirV1InventariosInventarioIdConcluirPost(inventarioId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->concluirV1InventariosInventarioIdConcluirPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 

### Return type

[**InventarioSaida**](InventarioSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **criarInventarioV1EmpresasEmpresaIdInventariosPost**
> InventarioSaida criarInventarioV1EmpresasEmpresaIdInventariosPost(empresaId, inventarioNovo)

Criar Inventario

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String empresaId = empresaId_example; // String | 
final InventarioNovo inventarioNovo = ; // InventarioNovo | 

try {
    final response = api.criarInventarioV1EmpresasEmpresaIdInventariosPost(empresaId, inventarioNovo);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->criarInventarioV1EmpresasEmpresaIdInventariosPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **empresaId** | **String**|  | 
 **inventarioNovo** | [**InventarioNovo**](InventarioNovo.md)|  | 

### Return type

[**InventarioSaida**](InventarioSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **exportacaoV1InventariosInventarioIdExportacaoGet**
> JsonObject exportacaoV1InventariosInventarioIdExportacaoGet(inventarioId)

Exportacao

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String inventarioId = inventarioId_example; // String | 

try {
    final response = api.exportacaoV1InventariosInventarioIdExportacaoGet(inventarioId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->exportacaoV1InventariosInventarioIdExportacaoGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 

### Return type

[**JsonObject**](JsonObject.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **fecharUnidadeV1InventariosInventarioIdUnidadesUnidadeIdFecharPost**
> UnidadeFechada fecharUnidadeV1InventariosInventarioIdUnidadesUnidadeIdFecharPost(inventarioId, unidadeId)

Fechar Unidade

Relatório da unidade (RF-20). Só com todas as salas ativas da unidade fechadas.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String inventarioId = inventarioId_example; // String | 
final String unidadeId = unidadeId_example; // String | 

try {
    final response = api.fecharUnidadeV1InventariosInventarioIdUnidadesUnidadeIdFecharPost(inventarioId, unidadeId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->fecharUnidadeV1InventariosInventarioIdUnidadesUnidadeIdFecharPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **unidadeId** | **String**|  | 

### Return type

[**UnidadeFechada**](UnidadeFechada.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **importarV1InventariosInventarioIdBasePost**
> BaseImportada importarV1InventariosInventarioIdBasePost(inventarioId, arquivo, configuracao)

Importar

Importa e congela a base de abertura. Com qualquer erro, nada é gravado (422).

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String inventarioId = inventarioId_example; // String | 
final MultipartFile arquivo = BINARY_DATA_HERE; // MultipartFile | 
final String configuracao = configuracao_example; // String | ConfiguracaoImportacao em JSON

try {
    final response = api.importarV1InventariosInventarioIdBasePost(inventarioId, arquivo, configuracao);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->importarV1InventariosInventarioIdBasePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **arquivo** | **MultipartFile**|  | 
 **configuracao** | **String**| ConfiguracaoImportacao em JSON | 

### Return type

[**BaseImportada**](BaseImportada.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listarInventariosV1EmpresasEmpresaIdInventariosGet**
> BuiltList<InventarioSaida> listarInventariosV1EmpresasEmpresaIdInventariosGet(empresaId)

Listar Inventarios

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String empresaId = empresaId_example; // String | 

try {
    final response = api.listarInventariosV1EmpresasEmpresaIdInventariosGet(empresaId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->listarInventariosV1EmpresasEmpresaIdInventariosGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **empresaId** | **String**|  | 

### Return type

[**BuiltList&lt;InventarioSaida&gt;**](InventarioSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **obterV1InventariosInventarioIdGet**
> InventarioSaida obterV1InventariosInventarioIdGet(inventarioId)

Obter

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String inventarioId = inventarioId_example; // String | 

try {
    final response = api.obterV1InventariosInventarioIdGet(inventarioId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->obterV1InventariosInventarioIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 

### Return type

[**InventarioSaida**](InventarioSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **relatorioErrosV1InventariosInventarioIdBaseRelatorioErrosPost**
> JsonObject relatorioErrosV1InventariosInventarioIdBaseRelatorioErrosPost(inventarioId, arquivo, configuracao)

Relatorio Erros

Os mesmos erros da importação, em Excel, para o cliente corrigir a planilha.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String inventarioId = inventarioId_example; // String | 
final MultipartFile arquivo = BINARY_DATA_HERE; // MultipartFile | 
final String configuracao = configuracao_example; // String | 

try {
    final response = api.relatorioErrosV1InventariosInventarioIdBaseRelatorioErrosPost(inventarioId, arquivo, configuracao);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->relatorioErrosV1InventariosInventarioIdBaseRelatorioErrosPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **arquivo** | **MultipartFile**|  | 
 **configuracao** | **String**|  | 

### Return type

[**JsonObject**](JsonObject.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **unidadesFechadasV1InventariosInventarioIdUnidadesFechadasGet**
> BuiltList<UnidadeFechadaInfo> unidadesFechadasV1InventariosInventarioIdUnidadesFechadasGet(inventarioId)

Unidades Fechadas

Unidades já fechadas neste inventário (relatório em .../unidades/{id}/relatorio).

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInventriosApi();
final String inventarioId = inventarioId_example; // String | 

try {
    final response = api.unidadesFechadasV1InventariosInventarioIdUnidadesFechadasGet(inventarioId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling InventriosApi->unidadesFechadasV1InventariosInventarioIdUnidadesFechadasGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 

### Return type

[**BuiltList&lt;UnidadeFechadaInfo&gt;**](UnidadeFechadaInfo.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


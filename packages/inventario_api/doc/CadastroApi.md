# inventario_api.api.CadastroApi

## Load the API package
```dart
import 'package:inventario_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**alterarEmpresaV1EmpresasEmpresaIdPatch**](CadastroApi.md#alterarempresav1empresasempresaidpatch) | **PATCH** /v1/empresas/{empresa_id} | Alterar Empresa
[**alterarSalaV1SalasSalaIdPatch**](CadastroApi.md#alterarsalav1salassalaidpatch) | **PATCH** /v1/salas/{sala_id} | Alterar Sala
[**andamentoV1AndamentoGet**](CadastroApi.md#andamentov1andamentoget) | **GET** /v1/andamento | Andamento
[**criarEmpresaV1EmpresasPost**](CadastroApi.md#criarempresav1empresaspost) | **POST** /v1/empresas | Criar Empresa
[**criarSalaV1EmpresasEmpresaIdSalasPost**](CadastroApi.md#criarsalav1empresasempresaidsalaspost) | **POST** /v1/empresas/{empresa_id}/salas | Criar Sala
[**criarUnidadeV1EmpresasEmpresaIdUnidadesPost**](CadastroApi.md#criarunidadev1empresasempresaidunidadespost) | **POST** /v1/empresas/{empresa_id}/unidades | Criar Unidade
[**listarCategoriasV1CategoriasGet**](CadastroApi.md#listarcategoriasv1categoriasget) | **GET** /v1/categorias | Listar Categorias
[**listarEmpresasV1EmpresasGet**](CadastroApi.md#listarempresasv1empresasget) | **GET** /v1/empresas | Listar Empresas
[**listarSalasV1EmpresasEmpresaIdSalasGet**](CadastroApi.md#listarsalasv1empresasempresaidsalasget) | **GET** /v1/empresas/{empresa_id}/salas | Listar Salas
[**listarUnidadesV1EmpresasEmpresaIdUnidadesGet**](CadastroApi.md#listarunidadesv1empresasempresaidunidadesget) | **GET** /v1/empresas/{empresa_id}/unidades | Listar Unidades
[**obterV1EmpresasEmpresaIdGet**](CadastroApi.md#obterv1empresasempresaidget) | **GET** /v1/empresas/{empresa_id} | Obter


# **alterarEmpresaV1EmpresasEmpresaIdPatch**
> EmpresaSaida alterarEmpresaV1EmpresasEmpresaIdPatch(empresaId, empresaAlteracao)

Alterar Empresa

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCadastroApi();
final String empresaId = empresaId_example; // String | 
final EmpresaAlteracao empresaAlteracao = ; // EmpresaAlteracao | 

try {
    final response = api.alterarEmpresaV1EmpresasEmpresaIdPatch(empresaId, empresaAlteracao);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CadastroApi->alterarEmpresaV1EmpresasEmpresaIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **empresaId** | **String**|  | 
 **empresaAlteracao** | [**EmpresaAlteracao**](EmpresaAlteracao.md)|  | 

### Return type

[**EmpresaSaida**](EmpresaSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **alterarSalaV1SalasSalaIdPatch**
> SalaSaida alterarSalaV1SalasSalaIdPatch(salaId, salaAlteracao)

Alterar Sala

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCadastroApi();
final String salaId = salaId_example; // String | 
final SalaAlteracao salaAlteracao = ; // SalaAlteracao | 

try {
    final response = api.alterarSalaV1SalasSalaIdPatch(salaId, salaAlteracao);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CadastroApi->alterarSalaV1SalasSalaIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **salaId** | **String**|  | 
 **salaAlteracao** | [**SalaAlteracao**](SalaAlteracao.md)|  | 

### Return type

[**SalaSaida**](SalaSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **andamentoV1AndamentoGet**
> BuiltList<AndamentoEmpresa> andamentoV1AndamentoGet()

Andamento

Quantas salas já foram fechadas em cada empresa do usuário. Contam os inventários abertos; se todos já foram concluídos, o mais recente.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCadastroApi();

try {
    final response = api.andamentoV1AndamentoGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling CadastroApi->andamentoV1AndamentoGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;AndamentoEmpresa&gt;**](AndamentoEmpresa.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **criarEmpresaV1EmpresasPost**
> EmpresaSaida criarEmpresaV1EmpresasPost(empresaNova)

Criar Empresa

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCadastroApi();
final EmpresaNova empresaNova = ; // EmpresaNova | 

try {
    final response = api.criarEmpresaV1EmpresasPost(empresaNova);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CadastroApi->criarEmpresaV1EmpresasPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **empresaNova** | [**EmpresaNova**](EmpresaNova.md)|  | 

### Return type

[**EmpresaSaida**](EmpresaSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **criarSalaV1EmpresasEmpresaIdSalasPost**
> SalaSaida criarSalaV1EmpresasEmpresaIdSalasPost(empresaId, salaNova)

Criar Sala

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCadastroApi();
final String empresaId = empresaId_example; // String | 
final SalaNova salaNova = ; // SalaNova | 

try {
    final response = api.criarSalaV1EmpresasEmpresaIdSalasPost(empresaId, salaNova);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CadastroApi->criarSalaV1EmpresasEmpresaIdSalasPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **empresaId** | **String**|  | 
 **salaNova** | [**SalaNova**](SalaNova.md)|  | 

### Return type

[**SalaSaida**](SalaSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **criarUnidadeV1EmpresasEmpresaIdUnidadesPost**
> UnidadeSaida criarUnidadeV1EmpresasEmpresaIdUnidadesPost(empresaId, unidadeNova)

Criar Unidade

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCadastroApi();
final String empresaId = empresaId_example; // String | 
final UnidadeNova unidadeNova = ; // UnidadeNova | 

try {
    final response = api.criarUnidadeV1EmpresasEmpresaIdUnidadesPost(empresaId, unidadeNova);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CadastroApi->criarUnidadeV1EmpresasEmpresaIdUnidadesPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **empresaId** | **String**|  | 
 **unidadeNova** | [**UnidadeNova**](UnidadeNova.md)|  | 

### Return type

[**UnidadeSaida**](UnidadeSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listarCategoriasV1CategoriasGet**
> BuiltList<CategoriaInfo> listarCategoriasV1CategoriasGet()

Listar Categorias

As categorias de bens e o que conta como UM bem em cada uma (ajuda da revisão).

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCadastroApi();

try {
    final response = api.listarCategoriasV1CategoriasGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling CadastroApi->listarCategoriasV1CategoriasGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;CategoriaInfo&gt;**](CategoriaInfo.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listarEmpresasV1EmpresasGet**
> BuiltList<EmpresaSaida> listarEmpresasV1EmpresasGet()

Listar Empresas

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCadastroApi();

try {
    final response = api.listarEmpresasV1EmpresasGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling CadastroApi->listarEmpresasV1EmpresasGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;EmpresaSaida&gt;**](EmpresaSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listarSalasV1EmpresasEmpresaIdSalasGet**
> BuiltList<SalaSaida> listarSalasV1EmpresasEmpresaIdSalasGet(empresaId, unidadeId)

Listar Salas

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCadastroApi();
final String empresaId = empresaId_example; // String | 
final String unidadeId = unidadeId_example; // String | 

try {
    final response = api.listarSalasV1EmpresasEmpresaIdSalasGet(empresaId, unidadeId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CadastroApi->listarSalasV1EmpresasEmpresaIdSalasGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **empresaId** | **String**|  | 
 **unidadeId** | **String**|  | [optional] 

### Return type

[**BuiltList&lt;SalaSaida&gt;**](SalaSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listarUnidadesV1EmpresasEmpresaIdUnidadesGet**
> BuiltList<UnidadeSaida> listarUnidadesV1EmpresasEmpresaIdUnidadesGet(empresaId)

Listar Unidades

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCadastroApi();
final String empresaId = empresaId_example; // String | 

try {
    final response = api.listarUnidadesV1EmpresasEmpresaIdUnidadesGet(empresaId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CadastroApi->listarUnidadesV1EmpresasEmpresaIdUnidadesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **empresaId** | **String**|  | 

### Return type

[**BuiltList&lt;UnidadeSaida&gt;**](UnidadeSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **obterV1EmpresasEmpresaIdGet**
> EmpresaSaida obterV1EmpresasEmpresaIdGet(empresaId)

Obter

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getCadastroApi();
final String empresaId = empresaId_example; // String | 

try {
    final response = api.obterV1EmpresasEmpresaIdGet(empresaId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling CadastroApi->obterV1EmpresasEmpresaIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **empresaId** | **String**|  | 

### Return type

[**EmpresaSaida**](EmpresaSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


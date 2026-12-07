# inventario_api.api.AuditoriaApi

## Load the API package
```dart
import 'package:inventario_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**consultarV1AuditoriaGet**](AuditoriaApi.md#consultarv1auditoriaget) | **GET** /v1/auditoria | Consultar
[**quemMaisMudouV1AuditoriaUsuariosGet**](AuditoriaApi.md#quemmaismudouv1auditoriausuariosget) | **GET** /v1/auditoria/usuarios | Quem Mais Mudou


# **consultarV1AuditoriaGet**
> BuiltList<RegistroAuditoriaSaida> consultarV1AuditoriaGet(empresaId, salaId, acao, usuarioId, desde, ate, limite)

Consultar

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getAuditoriaApi();
final String empresaId = empresaId_example; // String | 
final String salaId = salaId_example; // String | 
final String acao = acao_example; // String | 
final String usuarioId = usuarioId_example; // String | 
final DateTime desde = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime ate = 2013-10-20T19:20:30+01:00; // DateTime | 
final int limite = 56; // int | 

try {
    final response = api.consultarV1AuditoriaGet(empresaId, salaId, acao, usuarioId, desde, ate, limite);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuditoriaApi->consultarV1AuditoriaGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **empresaId** | **String**|  | [optional] 
 **salaId** | **String**|  | [optional] 
 **acao** | **String**|  | [optional] 
 **usuarioId** | **String**|  | [optional] 
 **desde** | **DateTime**|  | [optional] 
 **ate** | **DateTime**|  | [optional] 
 **limite** | **int**|  | [optional] [default to 200]

### Return type

[**BuiltList&lt;RegistroAuditoriaSaida&gt;**](RegistroAuditoriaSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **quemMaisMudouV1AuditoriaUsuariosGet**
> BuiltList<AtividadeUsuario> quemMaisMudouV1AuditoriaUsuariosGet(empresaId, salaId, acao, desde, ate)

Quem Mais Mudou

Quantos registros de alteração cada usuário tem, do maior para o menor. Sem o filtro de ação, entradas no sistema e downloads não contam.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getAuditoriaApi();
final String empresaId = empresaId_example; // String | 
final String salaId = salaId_example; // String | 
final String acao = acao_example; // String | 
final DateTime desde = 2013-10-20T19:20:30+01:00; // DateTime | 
final DateTime ate = 2013-10-20T19:20:30+01:00; // DateTime | 

try {
    final response = api.quemMaisMudouV1AuditoriaUsuariosGet(empresaId, salaId, acao, desde, ate);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuditoriaApi->quemMaisMudouV1AuditoriaUsuariosGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **empresaId** | **String**|  | [optional] 
 **salaId** | **String**|  | [optional] 
 **acao** | **String**|  | [optional] 
 **desde** | **DateTime**|  | [optional] 
 **ate** | **DateTime**|  | [optional] 

### Return type

[**BuiltList&lt;AtividadeUsuario&gt;**](AtividadeUsuario.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


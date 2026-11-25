# inventario_api.api.IaApi

## Load the API package
```dart
import 'package:inventario_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**consultarAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesAnaliseIdGet**](IaApi.md#consultaranalisev1inventariosinventarioidsalassalaidanalisesanaliseidget) | **GET** /v1/inventarios/{inventario_id}/salas/{sala_id}/analises/{analise_id} | Consultar Analise
[**listarAnalisesV1InventariosInventarioIdSalasSalaIdAnalisesGet**](IaApi.md#listaranalisesv1inventariosinventarioidsalassalaidanalisesget) | **GET** /v1/inventarios/{inventario_id}/salas/{sala_id}/analises | Listar Analises
[**pedirAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesPost**](IaApi.md#pediranalisev1inventariosinventarioidsalassalaidanalisespost) | **POST** /v1/inventarios/{inventario_id}/salas/{sala_id}/analises | Pedir Analise


# **consultarAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesAnaliseIdGet**
> AnaliseSaida consultarAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesAnaliseIdGet(inventarioId, salaId, analiseId)

Consultar Analise

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getIaApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 
final String analiseId = analiseId_example; // String | 

try {
    final response = api.consultarAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesAnaliseIdGet(inventarioId, salaId, analiseId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling IaApi->consultarAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesAnaliseIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 
 **analiseId** | **String**|  | 

### Return type

[**AnaliseSaida**](AnaliseSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listarAnalisesV1InventariosInventarioIdSalasSalaIdAnalisesGet**
> BuiltList<AnaliseSaida> listarAnalisesV1InventariosInventarioIdSalasSalaIdAnalisesGet(inventarioId, salaId)

Listar Analises

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getIaApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 

try {
    final response = api.listarAnalisesV1InventariosInventarioIdSalasSalaIdAnalisesGet(inventarioId, salaId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling IaApi->listarAnalisesV1InventariosInventarioIdSalasSalaIdAnalisesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 

### Return type

[**BuiltList&lt;AnaliseSaida&gt;**](AnaliseSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pedirAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesPost**
> AnalisePedida pedirAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesPost(inventarioId, salaId, pedidoAnalise)

Pedir Analise

Pede a contagem por IA. Responde na hora; o resultado sai em GET .../analises/{id}.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getIaApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 
final PedidoAnalise pedidoAnalise = ; // PedidoAnalise | 

try {
    final response = api.pedirAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesPost(inventarioId, salaId, pedidoAnalise);
    print(response);
} catch on DioException (e) {
    print('Exception when calling IaApi->pedirAnaliseV1InventariosInventarioIdSalasSalaIdAnalisesPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 
 **pedidoAnalise** | [**PedidoAnalise**](PedidoAnalise.md)|  | 

### Return type

[**AnalisePedida**](AnalisePedida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


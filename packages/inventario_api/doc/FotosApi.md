# inventario_api.api.FotosApi

## Load the API package
```dart
import 'package:inventario_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**baixarFotoV1FotosFotoIdGet**](FotosApi.md#baixarfotov1fotosfotoidget) | **GET** /v1/fotos/{foto_id} | Baixar Foto
[**enviarFotoV1InventariosInventarioIdSalasSalaIdFotosPost**](FotosApi.md#enviarfotov1inventariosinventarioidsalassalaidfotospost) | **POST** /v1/inventarios/{inventario_id}/salas/{sala_id}/fotos | Enviar Foto


# **baixarFotoV1FotosFotoIdGet**
> JsonObject baixarFotoV1FotosFotoIdGet(fotoId)

Baixar Foto

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getFotosApi();
final String fotoId = fotoId_example; // String | 

try {
    final response = api.baixarFotoV1FotosFotoIdGet(fotoId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling FotosApi->baixarFotoV1FotosFotoIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fotoId** | **String**|  | 

### Return type

[**JsonObject**](JsonObject.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **enviarFotoV1InventariosInventarioIdSalasSalaIdFotosPost**
> FotoEnviada enviarFotoV1InventariosInventarioIdSalasSalaIdFotosPost(inventarioId, salaId, arquivo, finalidade)

Enviar Foto

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getFotosApi();
final String inventarioId = inventarioId_example; // String | 
final String salaId = salaId_example; // String | 
final MultipartFile arquivo = BINARY_DATA_HERE; // MultipartFile | 
final String finalidade = finalidade_example; // String | 

try {
    final response = api.enviarFotoV1InventariosInventarioIdSalasSalaIdFotosPost(inventarioId, salaId, arquivo, finalidade);
    print(response);
} catch on DioException (e) {
    print('Exception when calling FotosApi->enviarFotoV1InventariosInventarioIdSalasSalaIdFotosPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inventarioId** | **String**|  | 
 **salaId** | **String**|  | 
 **arquivo** | **MultipartFile**|  | 
 **finalidade** | **String**|  | 

### Return type

[**FotoEnviada**](FotoEnviada.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


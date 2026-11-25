# inventario_api.api.InfraApi

## Load the API package
```dart
import 'package:inventario_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**saudeSaudeGet**](InfraApi.md#saudesaudeget) | **GET** /saude | Saude


# **saudeSaudeGet**
> BuiltMap<String, String> saudeSaudeGet()

Saude

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getInfraApi();

try {
    final response = api.saudeSaudeGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling InfraApi->saudeSaudeGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**BuiltMap&lt;String, String&gt;**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


# inventario_api.api.UsuriosApi

## Load the API package
```dart
import 'package:inventario_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**alterarUsuarioV1UsuariosUsuarioIdPatch**](UsuriosApi.md#alterarusuariov1usuariosusuarioidpatch) | **PATCH** /v1/usuarios/{usuario_id} | Alterar Usuario
[**criarUsuarioV1UsuariosPost**](UsuriosApi.md#criarusuariov1usuariospost) | **POST** /v1/usuarios | Criar Usuario
[**listarUsuariosV1UsuariosGet**](UsuriosApi.md#listarusuariosv1usuariosget) | **GET** /v1/usuarios | Listar Usuarios
[**novaSenhaProvisoriaV1UsuariosUsuarioIdSenhaProvisoriaPost**](UsuriosApi.md#novasenhaprovisoriav1usuariosusuarioidsenhaprovisoriapost) | **POST** /v1/usuarios/{usuario_id}/senha-provisoria | Nova Senha Provisoria


# **alterarUsuarioV1UsuariosUsuarioIdPatch**
> UsuarioSaida alterarUsuarioV1UsuariosUsuarioIdPatch(usuarioId, usuarioAlteracao)

Alterar Usuario

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getUsuriosApi();
final String usuarioId = usuarioId_example; // String | 
final UsuarioAlteracao usuarioAlteracao = ; // UsuarioAlteracao | 

try {
    final response = api.alterarUsuarioV1UsuariosUsuarioIdPatch(usuarioId, usuarioAlteracao);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UsuriosApi->alterarUsuarioV1UsuariosUsuarioIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **usuarioId** | **String**|  | 
 **usuarioAlteracao** | [**UsuarioAlteracao**](UsuarioAlteracao.md)|  | 

### Return type

[**UsuarioSaida**](UsuarioSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **criarUsuarioV1UsuariosPost**
> UsuarioCriado criarUsuarioV1UsuariosPost(usuarioNovo)

Criar Usuario

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getUsuriosApi();
final UsuarioNovo usuarioNovo = ; // UsuarioNovo | 

try {
    final response = api.criarUsuarioV1UsuariosPost(usuarioNovo);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UsuriosApi->criarUsuarioV1UsuariosPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **usuarioNovo** | [**UsuarioNovo**](UsuarioNovo.md)|  | 

### Return type

[**UsuarioCriado**](UsuarioCriado.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listarUsuariosV1UsuariosGet**
> BuiltList<UsuarioSaida> listarUsuariosV1UsuariosGet()

Listar Usuarios

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getUsuriosApi();

try {
    final response = api.listarUsuariosV1UsuariosGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling UsuriosApi->listarUsuariosV1UsuariosGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;UsuarioSaida&gt;**](UsuarioSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **novaSenhaProvisoriaV1UsuariosUsuarioIdSenhaProvisoriaPost**
> UsuarioCriado novaSenhaProvisoriaV1UsuariosUsuarioIdSenhaProvisoriaPost(usuarioId)

Nova Senha Provisoria

Usuário esqueceu a senha ou a provisória venceu: gera outra (com novo prazo) e derruba as sessões abertas.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getUsuriosApi();
final String usuarioId = usuarioId_example; // String | 

try {
    final response = api.novaSenhaProvisoriaV1UsuariosUsuarioIdSenhaProvisoriaPost(usuarioId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling UsuriosApi->novaSenhaProvisoriaV1UsuariosUsuarioIdSenhaProvisoriaPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **usuarioId** | **String**|  | 

### Return type

[**UsuarioCriado**](UsuarioCriado.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


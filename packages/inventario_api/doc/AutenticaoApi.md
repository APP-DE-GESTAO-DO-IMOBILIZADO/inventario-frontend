# inventario_api.api.AutenticaoApi

## Load the API package
```dart
import 'package:inventario_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**euV1AuthEuGet**](AutenticaoApi.md#euv1autheuget) | **GET** /v1/auth/eu | Eu
[**loginV1AuthLoginPost**](AutenticaoApi.md#loginv1authloginpost) | **POST** /v1/auth/login | Login
[**renovarV1AuthRenovarPost**](AutenticaoApi.md#renovarv1authrenovarpost) | **POST** /v1/auth/renovar | Renovar
[**sairV1AuthSairPost**](AutenticaoApi.md#sairv1authsairpost) | **POST** /v1/auth/sair | Sair
[**trocarSenhaV1AuthTrocarSenhaPost**](AutenticaoApi.md#trocarsenhav1authtrocarsenhapost) | **POST** /v1/auth/trocar-senha | Trocar Senha


# **euV1AuthEuGet**
> UsuarioSaida euV1AuthEuGet()

Eu

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getAutenticaoApi();

try {
    final response = api.euV1AuthEuGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AutenticaoApi->euV1AuthEuGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**UsuarioSaida**](UsuarioSaida.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **loginV1AuthLoginPost**
> Tokens loginV1AuthLoginPost(loginEntrada)

Login

Toda falha tem a mesma resposta (e o mesmo custo de tempo): e-mail inexistente, senha errada, usuário desativado ou bloqueado. Assim não dá para descobrir quais e-mails estão cadastrados.  Senha provisória vencida (com a senha certa): 403, até o gestor gerar outra em POST /usuarios/{id}/senha-provisoria.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getAutenticaoApi();
final LoginEntrada loginEntrada = ; // LoginEntrada | 

try {
    final response = api.loginV1AuthLoginPost(loginEntrada);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AutenticaoApi->loginV1AuthLoginPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **loginEntrada** | [**LoginEntrada**](LoginEntrada.md)|  | 

### Return type

[**Tokens**](Tokens.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **renovarV1AuthRenovarPost**
> Tokens renovarV1AuthRenovarPost(renovarEntrada)

Renovar

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getAutenticaoApi();
final RenovarEntrada renovarEntrada = ; // RenovarEntrada | 

try {
    final response = api.renovarV1AuthRenovarPost(renovarEntrada);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AutenticaoApi->renovarV1AuthRenovarPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **renovarEntrada** | [**RenovarEntrada**](RenovarEntrada.md)|  | 

### Return type

[**Tokens**](Tokens.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sairV1AuthSairPost**
> sairV1AuthSairPost(renovarEntrada)

Sair

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getAutenticaoApi();
final RenovarEntrada renovarEntrada = ; // RenovarEntrada | 

try {
    api.sairV1AuthSairPost(renovarEntrada);
} catch on DioException (e) {
    print('Exception when calling AutenticaoApi->sairV1AuthSairPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **renovarEntrada** | [**RenovarEntrada**](RenovarEntrada.md)|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **trocarSenhaV1AuthTrocarSenhaPost**
> trocarSenhaV1AuthTrocarSenhaPost(trocarSenhaEntrada)

Trocar Senha

Troca a senha. Depois disso todos os tokens anteriores deixam de valer: o app precisa entrar de novo com a senha nova.

### Example
```dart
import 'package:inventario_api/api.dart';

final api = InventarioApi().getAutenticaoApi();
final TrocarSenhaEntrada trocarSenhaEntrada = ; // TrocarSenhaEntrada | 

try {
    api.trocarSenhaV1AuthTrocarSenhaPost(trocarSenhaEntrada);
} catch on DioException (e) {
    print('Exception when calling AutenticaoApi->trocarSenhaV1AuthTrocarSenhaPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **trocarSenhaEntrada** | [**TrocarSenhaEntrada**](TrocarSenhaEntrada.md)|  | 

### Return type

void (empty response body)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


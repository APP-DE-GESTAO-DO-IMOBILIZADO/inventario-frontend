# inventario_api.model.AnaliseSaida

## Load the model package
```dart
import 'package:inventario_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**situacao** | **String** |  | 
**padraoCaptura** | **String** |  | 
**modelo** | **String** |  | 
**solicitadoEm** | [**DateTime**](DateTime.md) |  | 
**concluidoEm** | [**DateTime**](DateTime.md) |  | 
**erro** | **String** |  | 
**contagem** | **BuiltMap&lt;String, int&gt;** |  | [optional] 
**bens** | [**BuiltList&lt;BemSugerido&gt;**](BemSugerido.md) |  | [optional] 
**itensIncertos** | [**BuiltList&lt;ItemIncerto&gt;**](ItemIncerto.md) |  | [optional] 
**observacoes** | **String** |  | [optional] 
**inconsistencias** | **BuiltList&lt;String&gt;** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)



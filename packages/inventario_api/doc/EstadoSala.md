# inventario_api.model.EstadoSala

## Load the model package
```dart
import 'package:inventario_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**sala** | [**SalaResumo**](SalaResumo.md) |  | 
**fechada** | **bool** |  | 
**fechamento** | [**FechamentoInfo**](FechamentoInfo.md) |  | 
**abertaDesde** | [**DateTime**](DateTime.md) |  | [optional] 
**contagem** | [**ContagemVigente**](ContagemVigente.md) |  | 
**leituras** | [**BuiltList&lt;LeituraSaida&gt;**](LeituraSaida.md) |  | 
**conciliacao** | [**BuiltList&lt;LinhaConciliacaoSala&gt;**](LinhaConciliacaoSala.md) |  | 
**pendencias** | [**BuiltList&lt;PendenciaSaida&gt;**](PendenciaSaida.md) |  | 
**avisos** | **BuiltList&lt;String&gt;** |  | 
**podeFechar** | **bool** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)



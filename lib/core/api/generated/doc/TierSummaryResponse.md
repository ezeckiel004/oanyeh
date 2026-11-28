# oanyeh_api.model.TierSummaryResponse

## Load the model package
```dart
import 'package:oanyeh_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**journeyId** | **String** |  | 
**tierNumber** | **int** |  | 
**status** | [**SummaryStatus**](SummaryStatus.md) |  | 
**source_** | [**SummarySource**](SummarySource.md) |  | 
**headline** | **String** |  | [optional] 
**summaryText** | **String** |  | [optional] 
**sharedPoints** | **List&lt;String&gt;** |  | 
**topicsToExplore** | **List&lt;String&gt;** |  | 
**suggestedIcebreakers** | **List&lt;String&gt;** |  | 
**convergencePercentage** | **int** | Indice thématique de points communs affiché à la révélation (D3 : systématiquement renseigné de 0 à 100 dès que status = READY ; null uniquement pendant PENDING/FAILED ; jamais une note morale — R5)  | [optional] 
**generatedAt** | [**DateTime**](DateTime.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)



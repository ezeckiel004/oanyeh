# oanyeh_api.model.JourneyDetailResponse

## Load the model package
```dart
import 'package:oanyeh_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**journeyId** | **String** |  | 
**matchId** | **String** |  | 
**mode** | [**MatchMode**](MatchMode.md) |  | 
**faithMode** | [**FaithPreference**](FaithPreference.md) |  | 
**status** | [**JourneyStatus**](JourneyStatus.md) |  | 
**currentTierNumber** | **int** |  | 
**totalTiers** | **int** |  | 
**partner** | [**PublicPartnerProfileSummary**](PublicPartnerProfileSummary.md) |  | 
**tiers** | [**List&lt;JourneyTierSummaryBadge&gt;**](JourneyTierSummaryBadge.md) |  | 
**startedAt** | [**DateTime**](DateTime.md) |  | 
**completedAt** | [**DateTime**](DateTime.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)



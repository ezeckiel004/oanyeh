# oanyeh_api.model.PublicPartnerProfileSummary

## Load the model package
```dart
import 'package:oanyeh_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**userId** | **String** |  | 
**displayName** | **String** |  | 
**age** | **int** |  | 
**city** | **String** |  | [optional] 
**countryCode** | **String** |  | 
**distanceKm** | **int** | Distance approximative arrondie au km si les deux profils ont activé la géolocalisation (jamais lat/lng exactes — D7/R7) | [optional] 
**bio** | **String** |  | [optional] 
**avatarUrl** | **String** |  | [optional] 
**relationshipMode** | [**RelationshipMode**](RelationshipMode.md) |  | 
**faithPreference** | [**FaithPreference**](FaithPreference.md) |  | 
**intentions** | **List&lt;String&gt;** |  | 
**values** | **List&lt;String&gt;** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)



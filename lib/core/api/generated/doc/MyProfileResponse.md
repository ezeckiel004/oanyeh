# oanyeh_api.model.MyProfileResponse

## Load the model package
```dart
import 'package:oanyeh_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**userId** | **String** |  | 
**displayName** | **String** |  | 
**bio** | **String** |  | [optional] 
**city** | **String** |  | [optional] 
**countryCode** | **String** |  | 
**hasCoordinates** | **bool** | Indique si des coordonnées géographiques optionnelles sont enregistrées (D7) | 
**searchRadiusKm** | **int** | Rayon de recherche géographique optionnel en km (null = filtrage par pays par défaut) | [optional] 
**avatarUrl** | **String** |  | [optional] 
**age** | **int** |  | 
**gender** | [**Gender**](Gender.md) |  | 
**seekingGenders** | [**List&lt;Gender&gt;**](Gender.md) |  | 
**relationshipMode** | [**RelationshipMode**](RelationshipMode.md) |  | 
**faithPreference** | [**FaithPreference**](FaithPreference.md) |  | 
**intentions** | **List&lt;String&gt;** |  | 
**values** | **List&lt;String&gt;** |  | 
**ageRangeMin** | **int** |  | 
**ageRangeMax** | **int** |  | 
**isDiscoverable** | **bool** |  | 
**updatedAt** | [**DateTime**](DateTime.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)



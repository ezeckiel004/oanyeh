# oanyeh_api.model.UpsertProfileRequest

## Load the model package
```dart
import 'package:oanyeh_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**displayName** | **String** |  | 
**bio** | **String** |  | [optional] 
**city** | **String** |  | [optional] 
**countryCode** | **String** |  | [optional] [default to 'FR']
**latitude** | **double** | Coordonnée GPS optionnelle pour le filtrage par rayon (D7 — jamais exposée aux autres utilisateurs) | [optional] 
**longitude** | **double** | Coordonnée GPS optionnelle pour le filtrage par rayon (D7 — jamais exposée aux autres utilisateurs) | [optional] 
**searchRadiusKm** | **int** | Rayon de recherche optionnel en km ; null conserve le filtrage par pays par défaut (D7) | [optional] 
**avatarUrl** | **String** |  | [optional] 
**gender** | [**Gender**](Gender.md) |  | 
**seekingGenders** | [**List&lt;Gender&gt;**](Gender.md) |  | [optional] 
**relationshipMode** | [**RelationshipMode**](RelationshipMode.md) |  | 
**faithPreference** | [**FaithPreference**](FaithPreference.md) |  | 
**intentions** | **List&lt;String&gt;** |  | 
**values** | **List&lt;String&gt;** |  | 
**ageRangeMin** | **int** |  | [optional] [default to 18]
**ageRangeMax** | **int** |  | [optional] [default to 99]
**isDiscoverable** | **bool** |  | [optional] [default to true]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)



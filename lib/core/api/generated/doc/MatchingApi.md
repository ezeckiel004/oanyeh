# oanyeh_api.api.MatchingApi

## Load the API package
```dart
import 'package:oanyeh_api/api.dart';
```

All URIs are relative to *http://localhost:3000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**matchingGetDailySuggestions**](MatchingApi.md#matchinggetdailysuggestions) | **GET** /api/v1/matching/suggestions | Retourne les suggestions quotidiennes dans la limite du quota journalier. D7 : filtrage par pays (&#x60;COUNTRY&#x60;) par défaut, avec support optionnel par rayon (&#x60;RADIUS&#x60;) si lat/lng renseignés. 
[**matchingListMatches**](MatchingApi.md#matchinglistmatches) | **GET** /api/v1/matching/matches | Liste paginée des matchs actifs de l&#39;utilisateur
[**matchingSubmitDecision**](MatchingApi.md#matchingsubmitdecision) | **POST** /api/v1/matching/decisions | Enregistre une décision INTERESTED ou PASS sur une suggestion active
[**matchingUnmatch**](MatchingApi.md#matchingunmatch) | **POST** /api/v1/matching/matches/{matchId}/unmatch | Met fin à un match et clôture le parcours + conversation associés


# **matchingGetDailySuggestions**
> DailySuggestionsResponse matchingGetDailySuggestions(page, limit, locationMode, radiusKm)

Retourne les suggestions quotidiennes dans la limite du quota journalier. D7 : filtrage par pays (`COUNTRY`) par défaut, avec support optionnel par rayon (`RADIUS`) si lat/lng renseignés. 

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getMatchingApi();
final int page = 56; // int | 
final int limit = 56; // int | 
final LocationFilterMode locationMode = ; // LocationFilterMode | 
final int radiusKm = 56; // int | 

try {
    final response = api.matchingGetDailySuggestions(page, limit, locationMode, radiusKm);
    print(response);
} on DioException catch (e) {
    print('Exception when calling MatchingApi->matchingGetDailySuggestions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**|  | [optional] [default to 1]
 **limit** | **int**|  | [optional] [default to 20]
 **locationMode** | [**LocationFilterMode**](.md)|  | [optional] 
 **radiusKm** | **int**|  | [optional] 

### Return type

[**DailySuggestionsResponse**](DailySuggestionsResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **matchingListMatches**
> MatchListResponse matchingListMatches(page, limit)

Liste paginée des matchs actifs de l'utilisateur

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getMatchingApi();
final int page = 56; // int | 
final int limit = 56; // int | 

try {
    final response = api.matchingListMatches(page, limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling MatchingApi->matchingListMatches: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**|  | [optional] [default to 1]
 **limit** | **int**|  | [optional] [default to 20]

### Return type

[**MatchListResponse**](MatchListResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **matchingSubmitDecision**
> SubmitDecisionResponse matchingSubmitDecision(submitDecisionRequest)

Enregistre une décision INTERESTED ou PASS sur une suggestion active

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getMatchingApi();
final SubmitDecisionRequest submitDecisionRequest = ; // SubmitDecisionRequest | 

try {
    final response = api.matchingSubmitDecision(submitDecisionRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling MatchingApi->matchingSubmitDecision: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **submitDecisionRequest** | [**SubmitDecisionRequest**](SubmitDecisionRequest.md)|  | 

### Return type

[**SubmitDecisionResponse**](SubmitDecisionResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **matchingUnmatch**
> matchingUnmatch(matchId)

Met fin à un match et clôture le parcours + conversation associés

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getMatchingApi();
final String matchId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.matchingUnmatch(matchId);
} on DioException catch (e) {
    print('Exception when calling MatchingApi->matchingUnmatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **matchId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


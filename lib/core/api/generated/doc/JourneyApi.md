# oanyeh_api.api.JourneyApi

## Load the API package
```dart
import 'package:oanyeh_api/api.dart';
```

All URIs are relative to *http://localhost:3000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**journeyGetJourneyByMatch**](JourneyApi.md#journeygetjourneybymatch) | **GET** /api/v1/journeys/by-match/{matchId} | Récupère le parcours associé à un match
[**journeyGetJourneyDetail**](JourneyApi.md#journeygetjourneydetail) | **GET** /api/v1/journeys/{journeyId} | Récupère la vue d&#39;ensemble d&#39;un parcours et l&#39;état de ses paliers
[**journeyGetTierDetail**](JourneyApi.md#journeygettierdetail) | **GET** /api/v1/journeys/{journeyId}/tiers/{tierNumber} | Récupère les questions d&#39;un palier et l&#39;avancement. R1 : n&#39;expose JAMAIS les réponses du partenaire (même après révélation, utiliser /revelation). R2 : retourne 403 TIER_LOCKED si le palier est encore verrouillé. 
[**journeyListMyJourneys**](JourneyApi.md#journeylistmyjourneys) | **GET** /api/v1/journeys | Liste les parcours à deux de l&#39;utilisateur


# **journeyGetJourneyByMatch**
> JourneyDetailResponse journeyGetJourneyByMatch(matchId)

Récupère le parcours associé à un match

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getJourneyApi();
final String matchId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.journeyGetJourneyByMatch(matchId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling JourneyApi->journeyGetJourneyByMatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **matchId** | **String**|  | 

### Return type

[**JourneyDetailResponse**](JourneyDetailResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **journeyGetJourneyDetail**
> JourneyDetailResponse journeyGetJourneyDetail(journeyId)

Récupère la vue d'ensemble d'un parcours et l'état de ses paliers

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getJourneyApi();
final String journeyId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.journeyGetJourneyDetail(journeyId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling JourneyApi->journeyGetJourneyDetail: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **journeyId** | **String**|  | 

### Return type

[**JourneyDetailResponse**](JourneyDetailResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **journeyGetTierDetail**
> TierDetailResponse journeyGetTierDetail(journeyId, tierNumber)

Récupère les questions d'un palier et l'avancement. R1 : n'expose JAMAIS les réponses du partenaire (même après révélation, utiliser /revelation). R2 : retourne 403 TIER_LOCKED si le palier est encore verrouillé. 

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getJourneyApi();
final String journeyId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int tierNumber = 56; // int | 

try {
    final response = api.journeyGetTierDetail(journeyId, tierNumber);
    print(response);
} on DioException catch (e) {
    print('Exception when calling JourneyApi->journeyGetTierDetail: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **journeyId** | **String**|  | 
 **tierNumber** | **int**|  | 

### Return type

[**TierDetailResponse**](TierDetailResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **journeyListMyJourneys**
> JourneyListResponse journeyListMyJourneys(page, limit)

Liste les parcours à deux de l'utilisateur

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getJourneyApi();
final int page = 56; // int | 
final int limit = 56; // int | 

try {
    final response = api.journeyListMyJourneys(page, limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling JourneyApi->journeyListMyJourneys: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**|  | [optional] [default to 1]
 **limit** | **int**|  | [optional] [default to 20]

### Return type

[**JourneyListResponse**](JourneyListResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


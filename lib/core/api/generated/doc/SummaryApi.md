# oanyeh_api.api.SummaryApi

## Load the API package
```dart
import 'package:oanyeh_api/api.dart';
```

All URIs are relative to *http://localhost:3000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**summaryGetTierSummary**](SummaryApi.md#summarygettiersummary) | **GET** /api/v1/journeys/{journeyId}/tiers/{tierNumber}/summary | Récupère le résumé de compatibilité descriptif (R5) du palier. R1 : retourne 403 TIER_NOT_REVEALED tant que le palier n&#39;est pas complété par les deux. 


# **summaryGetTierSummary**
> TierSummaryResponse summaryGetTierSummary(journeyId, tierNumber)

Récupère le résumé de compatibilité descriptif (R5) du palier. R1 : retourne 403 TIER_NOT_REVEALED tant que le palier n'est pas complété par les deux. 

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getSummaryApi();
final String journeyId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int tierNumber = 56; // int | 

try {
    final response = api.summaryGetTierSummary(journeyId, tierNumber);
    print(response);
} on DioException catch (e) {
    print('Exception when calling SummaryApi->summaryGetTierSummary: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **journeyId** | **String**|  | 
 **tierNumber** | **int**|  | 

### Return type

[**TierSummaryResponse**](TierSummaryResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


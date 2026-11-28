# oanyeh_api.api.AnswersApi

## Load the API package
```dart
import 'package:oanyeh_api/api.dart';
```

All URIs are relative to *http://localhost:3000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**answersGetTierRevelation**](AnswersApi.md#answersgettierrevelation) | **GET** /api/v1/journeys/{journeyId}/tiers/{tierNumber}/revelation | UNIQUE route retournant les réponses du partenaire (R1). Retourne impérativement 403 TIER_NOT_REVEALED tant que les DEUX participants n&#39;ont pas répondu à toutes les questions du palier. 
[**answersSubmitAnswer**](AnswersApi.md#answerssubmitanswer) | **POST** /api/v1/journeys/{journeyId}/tiers/{tierNumber}/questions/{journeyQuestionId}/answer | Soumet la réponse de l&#39;utilisateur à une question du palier actif. R1 : ne retourne jamais la réponse du partenaire. R2 : débloque le palier suivant atomiquement si cette réponse clôt le palier pour les deux. 


# **answersGetTierRevelation**
> TierRevelationResponse answersGetTierRevelation(journeyId, tierNumber)

UNIQUE route retournant les réponses du partenaire (R1). Retourne impérativement 403 TIER_NOT_REVEALED tant que les DEUX participants n'ont pas répondu à toutes les questions du palier. 

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAnswersApi();
final String journeyId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int tierNumber = 56; // int | 

try {
    final response = api.answersGetTierRevelation(journeyId, tierNumber);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AnswersApi->answersGetTierRevelation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **journeyId** | **String**|  | 
 **tierNumber** | **int**|  | 

### Return type

[**TierRevelationResponse**](TierRevelationResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **answersSubmitAnswer**
> SubmitAnswerResponse answersSubmitAnswer(journeyId, tierNumber, journeyQuestionId, submitAnswerRequest)

Soumet la réponse de l'utilisateur à une question du palier actif. R1 : ne retourne jamais la réponse du partenaire. R2 : débloque le palier suivant atomiquement si cette réponse clôt le palier pour les deux. 

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAnswersApi();
final String journeyId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final int tierNumber = 56; // int | 
final String journeyQuestionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final SubmitAnswerRequest submitAnswerRequest = ; // SubmitAnswerRequest | 

try {
    final response = api.answersSubmitAnswer(journeyId, tierNumber, journeyQuestionId, submitAnswerRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AnswersApi->answersSubmitAnswer: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **journeyId** | **String**|  | 
 **tierNumber** | **int**|  | 
 **journeyQuestionId** | **String**|  | 
 **submitAnswerRequest** | [**SubmitAnswerRequest**](SubmitAnswerRequest.md)|  | 

### Return type

[**SubmitAnswerResponse**](SubmitAnswerResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


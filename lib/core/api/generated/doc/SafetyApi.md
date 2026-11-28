# oanyeh_api.api.SafetyApi

## Load the API package
```dart
import 'package:oanyeh_api/api.dart';
```

All URIs are relative to *http://localhost:3000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**safetyCreateReport**](SafetyApi.md#safetycreatereport) | **POST** /api/v1/safety/reports | Signale un profil, un message ou une réponse révélée
[**safetyDeleteMyAccount**](SafetyApi.md#safetydeletemyaccount) | **POST** /api/v1/safety/account/delete | Supprime et anonymise immédiatement le compte (droit à l&#39;effacement — R4)
[**safetyExportMyData**](SafetyApi.md#safetyexportmydata) | **GET** /api/v1/safety/account/export | Export RGPD JSON des données personnelles propres à l&#39;utilisateur (R4). R1 : n&#39;exporte jamais les réponses d&#39;un partenaire. 


# **safetyCreateReport**
> ReportCreatedResponse safetyCreateReport(createReportRequest)

Signale un profil, un message ou une réponse révélée

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getSafetyApi();
final CreateReportRequest createReportRequest = ; // CreateReportRequest | 

try {
    final response = api.safetyCreateReport(createReportRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling SafetyApi->safetyCreateReport: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createReportRequest** | [**CreateReportRequest**](CreateReportRequest.md)|  | 

### Return type

[**ReportCreatedResponse**](ReportCreatedResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **safetyDeleteMyAccount**
> safetyDeleteMyAccount(deleteAccountRequest)

Supprime et anonymise immédiatement le compte (droit à l'effacement — R4)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getSafetyApi();
final DeleteAccountRequest deleteAccountRequest = ; // DeleteAccountRequest | 

try {
    api.safetyDeleteMyAccount(deleteAccountRequest);
} on DioException catch (e) {
    print('Exception when calling SafetyApi->safetyDeleteMyAccount: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **deleteAccountRequest** | [**DeleteAccountRequest**](DeleteAccountRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **safetyExportMyData**
> UserDataExportResponse safetyExportMyData()

Export RGPD JSON des données personnelles propres à l'utilisateur (R4). R1 : n'exporte jamais les réponses d'un partenaire. 

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getSafetyApi();

try {
    final response = api.safetyExportMyData();
    print(response);
} on DioException catch (e) {
    print('Exception when calling SafetyApi->safetyExportMyData: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**UserDataExportResponse**](UserDataExportResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


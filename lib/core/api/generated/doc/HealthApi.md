# oanyeh_api.api.HealthApi

## Load the API package
```dart
import 'package:oanyeh_api/api.dart';
```

All URIs are relative to *http://localhost:3000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**healthGetStatus**](HealthApi.md#healthgetstatus) | **GET** /api/v1/health | Vérification de santé de l&#39;API, PostgreSQL et Redis


# **healthGetStatus**
> HealthResponse healthGetStatus()

Vérification de santé de l'API, PostgreSQL et Redis

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getHealthApi();

try {
    final response = api.healthGetStatus();
    print(response);
} on DioException catch (e) {
    print('Exception when calling HealthApi->healthGetStatus: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**HealthResponse**](HealthResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


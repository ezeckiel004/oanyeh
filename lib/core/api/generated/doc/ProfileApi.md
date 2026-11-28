# oanyeh_api.api.ProfileApi

## Load the API package
```dart
import 'package:oanyeh_api/api.dart';
```

All URIs are relative to *http://localhost:3000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**profileGetMyProfile**](ProfileApi.md#profilegetmyprofile) | **GET** /api/v1/profile/me | Récupère le profil complet de l&#39;utilisateur connecté
[**profileGetReferenceData**](ProfileApi.md#profilegetreferencedata) | **GET** /api/v1/profile/reference-data | Référentiel des valeurs, intentions et modes disponibles en français
[**profileListConsents**](ProfileApi.md#profilelistconsents) | **GET** /api/v1/profile/consents | Liste l&#39;état des consentements RGPD de l&#39;utilisateur (R4)
[**profileRecordConsent**](ProfileApi.md#profilerecordconsent) | **POST** /api/v1/profile/consents | Accorde ou révoque un consentement explicite (R4)
[**profileUpsertMyProfile**](ProfileApi.md#profileupsertmyprofile) | **PUT** /api/v1/profile/me | Crée ou met à jour le profil (exige consentement si WITH_FAITH — R3/R4)


# **profileGetMyProfile**
> MyProfileResponse profileGetMyProfile()

Récupère le profil complet de l'utilisateur connecté

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getProfileApi();

try {
    final response = api.profileGetMyProfile();
    print(response);
} on DioException catch (e) {
    print('Exception when calling ProfileApi->profileGetMyProfile: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**MyProfileResponse**](MyProfileResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **profileGetReferenceData**
> ProfileReferenceDataResponse profileGetReferenceData()

Référentiel des valeurs, intentions et modes disponibles en français

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getProfileApi();

try {
    final response = api.profileGetReferenceData();
    print(response);
} on DioException catch (e) {
    print('Exception when calling ProfileApi->profileGetReferenceData: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ProfileReferenceDataResponse**](ProfileReferenceDataResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **profileListConsents**
> ConsentListResponse profileListConsents()

Liste l'état des consentements RGPD de l'utilisateur (R4)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getProfileApi();

try {
    final response = api.profileListConsents();
    print(response);
} on DioException catch (e) {
    print('Exception when calling ProfileApi->profileListConsents: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ConsentListResponse**](ConsentListResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **profileRecordConsent**
> UserConsentView profileRecordConsent(recordConsentRequest)

Accorde ou révoque un consentement explicite (R4)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getProfileApi();
final RecordConsentRequest recordConsentRequest = ; // RecordConsentRequest | 

try {
    final response = api.profileRecordConsent(recordConsentRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ProfileApi->profileRecordConsent: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **recordConsentRequest** | [**RecordConsentRequest**](RecordConsentRequest.md)|  | 

### Return type

[**UserConsentView**](UserConsentView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **profileUpsertMyProfile**
> MyProfileResponse profileUpsertMyProfile(upsertProfileRequest)

Crée ou met à jour le profil (exige consentement si WITH_FAITH — R3/R4)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getProfileApi();
final UpsertProfileRequest upsertProfileRequest = ; // UpsertProfileRequest | 

try {
    final response = api.profileUpsertMyProfile(upsertProfileRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ProfileApi->profileUpsertMyProfile: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **upsertProfileRequest** | [**UpsertProfileRequest**](UpsertProfileRequest.md)|  | 

### Return type

[**MyProfileResponse**](MyProfileResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


# oanyeh_api.api.AuthApi

## Load the API package
```dart
import 'package:oanyeh_api/api.dart';
```

All URIs are relative to *http://localhost:3000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**authGetMe**](AuthApi.md#authgetme) | **GET** /api/v1/auth/me | Retourne les informations du compte authentifié
[**authLogin**](AuthApi.md#authlogin) | **POST** /api/v1/auth/login | Connexion par email et mot de passe
[**authLogout**](AuthApi.md#authlogout) | **POST** /api/v1/auth/logout | Révoque la session courante (famille du refresh token)
[**authLogoutAll**](AuthApi.md#authlogoutall) | **POST** /api/v1/auth/logout-all | Révoque toutes les sessions actives de l&#39;utilisateur
[**authRefresh**](AuthApi.md#authrefresh) | **POST** /api/v1/auth/refresh | Renouvellement avec rotation stricte du refresh token
[**authRegister**](AuthApi.md#authregister) | **POST** /api/v1/auth/register | Inscription d&#39;un nouvel utilisateur (18+ obligatoire — R4)
[**authResendVerification**](AuthApi.md#authresendverification) | **POST** /api/v1/auth/resend-verification | Renvoie le code OTP de vérification par email (D4)
[**authVerifyContact**](AuthApi.md#authverifycontact) | **POST** /api/v1/auth/verify-contact | Vérifie le code OTP email obligatoire et active le compte (D4)


# **authGetMe**
> AuthUserView authGetMe()

Retourne les informations du compte authentifié

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAuthApi();

try {
    final response = api.authGetMe();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthApi->authGetMe: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**AuthUserView**](AuthUserView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authLogin**
> AuthTokensResponse authLogin(loginRequest)

Connexion par email et mot de passe

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAuthApi();
final LoginRequest loginRequest = ; // LoginRequest | 

try {
    final response = api.authLogin(loginRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthApi->authLogin: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **loginRequest** | [**LoginRequest**](LoginRequest.md)|  | 

### Return type

[**AuthTokensResponse**](AuthTokensResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authLogout**
> authLogout(refreshTokenRequest)

Révoque la session courante (famille du refresh token)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAuthApi();
final RefreshTokenRequest refreshTokenRequest = ; // RefreshTokenRequest | 

try {
    api.authLogout(refreshTokenRequest);
} on DioException catch (e) {
    print('Exception when calling AuthApi->authLogout: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **refreshTokenRequest** | [**RefreshTokenRequest**](RefreshTokenRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authLogoutAll**
> authLogoutAll()

Révoque toutes les sessions actives de l'utilisateur

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAuthApi();

try {
    api.authLogoutAll();
} on DioException catch (e) {
    print('Exception when calling AuthApi->authLogoutAll: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authRefresh**
> AuthTokensResponse authRefresh(refreshTokenRequest)

Renouvellement avec rotation stricte du refresh token

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAuthApi();
final RefreshTokenRequest refreshTokenRequest = ; // RefreshTokenRequest | 

try {
    final response = api.authRefresh(refreshTokenRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthApi->authRefresh: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **refreshTokenRequest** | [**RefreshTokenRequest**](RefreshTokenRequest.md)|  | 

### Return type

[**AuthTokensResponse**](AuthTokensResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authRegister**
> RegisterResponse authRegister(registerRequest)

Inscription d'un nouvel utilisateur (18+ obligatoire — R4)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAuthApi();
final RegisterRequest registerRequest = ; // RegisterRequest | 

try {
    final response = api.authRegister(registerRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthApi->authRegister: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **registerRequest** | [**RegisterRequest**](RegisterRequest.md)|  | 

### Return type

[**RegisterResponse**](RegisterResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authResendVerification**
> authResendVerification(resendVerificationRequest)

Renvoie le code OTP de vérification par email (D4)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAuthApi();
final ResendVerificationRequest resendVerificationRequest = ; // ResendVerificationRequest | 

try {
    api.authResendVerification(resendVerificationRequest);
} on DioException catch (e) {
    print('Exception when calling AuthApi->authResendVerification: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **resendVerificationRequest** | [**ResendVerificationRequest**](ResendVerificationRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **authVerifyContact**
> AuthTokensResponse authVerifyContact(verifyContactRequest)

Vérifie le code OTP email obligatoire et active le compte (D4)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAuthApi();
final VerifyContactRequest verifyContactRequest = ; // VerifyContactRequest | 

try {
    final response = api.authVerifyContact(verifyContactRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AuthApi->authVerifyContact: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **verifyContactRequest** | [**VerifyContactRequest**](VerifyContactRequest.md)|  | 

### Return type

[**AuthTokensResponse**](AuthTokensResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


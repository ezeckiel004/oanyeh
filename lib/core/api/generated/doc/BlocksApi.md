# oanyeh_api.api.BlocksApi

## Load the API package
```dart
import 'package:oanyeh_api/api.dart';
```

All URIs are relative to *http://localhost:3000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**blocksBlockUser**](BlocksApi.md#blocksblockuser) | **POST** /api/v1/blocks | Bloque un utilisateur et ferme immédiatement tout match/duo/chat commun
[**blocksListBlockedUsers**](BlocksApi.md#blockslistblockedusers) | **GET** /api/v1/blocks | Liste des utilisateurs bloqués par le compte courant
[**blocksUnblockUser**](BlocksApi.md#blocksunblockuser) | **DELETE** /api/v1/blocks/{blockedUserId} | Lève un blocage existant (ne réactive pas automatiquement les anciens matchs)


# **blocksBlockUser**
> BlockItemView blocksBlockUser(blockUserRequest)

Bloque un utilisateur et ferme immédiatement tout match/duo/chat commun

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getBlocksApi();
final BlockUserRequest blockUserRequest = ; // BlockUserRequest | 

try {
    final response = api.blocksBlockUser(blockUserRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling BlocksApi->blocksBlockUser: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **blockUserRequest** | [**BlockUserRequest**](BlockUserRequest.md)|  | 

### Return type

[**BlockItemView**](BlockItemView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **blocksListBlockedUsers**
> BlockListResponse blocksListBlockedUsers()

Liste des utilisateurs bloqués par le compte courant

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getBlocksApi();

try {
    final response = api.blocksListBlockedUsers();
    print(response);
} on DioException catch (e) {
    print('Exception when calling BlocksApi->blocksListBlockedUsers: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BlockListResponse**](BlockListResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **blocksUnblockUser**
> blocksUnblockUser(blockedUserId)

Lève un blocage existant (ne réactive pas automatiquement les anciens matchs)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getBlocksApi();
final String blockedUserId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    api.blocksUnblockUser(blockedUserId);
} on DioException catch (e) {
    print('Exception when calling BlocksApi->blocksUnblockUser: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **blockedUserId** | **String**|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


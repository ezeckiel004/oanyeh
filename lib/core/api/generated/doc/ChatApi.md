# oanyeh_api.api.ChatApi

## Load the API package
```dart
import 'package:oanyeh_api/api.dart';
```

All URIs are relative to *http://localhost:3000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**chatListConversations**](ChatApi.md#chatlistconversations) | **GET** /api/v1/conversations | Liste paginée des conversations actives de l&#39;utilisateur
[**chatListMessages**](ChatApi.md#chatlistmessages) | **GET** /api/v1/conversations/{conversationId}/messages | Historique des messages avec pagination par curseur
[**chatMarkRead**](ChatApi.md#chatmarkread) | **POST** /api/v1/conversations/{conversationId}/read | Marque les messages reçus comme lus jusqu&#39;à lastReadMessageId
[**chatSendMessage**](ChatApi.md#chatsendmessage) | **POST** /api/v1/conversations/{conversationId}/messages | Envoie un message texte dans la conversation (fallback REST du WebSocket)


# **chatListConversations**
> ConversationListResponse chatListConversations(page, limit)

Liste paginée des conversations actives de l'utilisateur

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getChatApi();
final int page = 56; // int | 
final int limit = 56; // int | 

try {
    final response = api.chatListConversations(page, limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ChatApi->chatListConversations: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**|  | [optional] [default to 1]
 **limit** | **int**|  | [optional] [default to 20]

### Return type

[**ConversationListResponse**](ConversationListResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatListMessages**
> MessageCursorResponse chatListMessages(conversationId, cursor, limit)

Historique des messages avec pagination par curseur

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getChatApi();
final String conversationId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final String cursor = cursor_example; // String | 
final int limit = 56; // int | 

try {
    final response = api.chatListMessages(conversationId, cursor, limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ChatApi->chatListMessages: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **conversationId** | **String**|  | 
 **cursor** | **String**|  | [optional] 
 **limit** | **int**|  | [optional] [default to 30]

### Return type

[**MessageCursorResponse**](MessageCursorResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatMarkRead**
> chatMarkRead(conversationId, markReadRequest)

Marque les messages reçus comme lus jusqu'à lastReadMessageId

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getChatApi();
final String conversationId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final MarkReadRequest markReadRequest = ; // MarkReadRequest | 

try {
    api.chatMarkRead(conversationId, markReadRequest);
} on DioException catch (e) {
    print('Exception when calling ChatApi->chatMarkRead: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **conversationId** | **String**|  | 
 **markReadRequest** | [**MarkReadRequest**](MarkReadRequest.md)|  | 

### Return type

void (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatSendMessage**
> MessageView chatSendMessage(conversationId, sendMessageRequest)

Envoie un message texte dans la conversation (fallback REST du WebSocket)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getChatApi();
final String conversationId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final SendMessageRequest sendMessageRequest = ; // SendMessageRequest | 

try {
    final response = api.chatSendMessage(conversationId, sendMessageRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ChatApi->chatSendMessage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **conversationId** | **String**|  | 
 **sendMessageRequest** | [**SendMessageRequest**](SendMessageRequest.md)|  | 

### Return type

[**MessageView**](MessageView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


# oanyeh_api.api.AdminApi

## Load the API package
```dart
import 'package:oanyeh_api/api.dart';
```

All URIs are relative to *http://localhost:3000*

Method | HTTP request | Description
------------- | ------------- | -------------
[**adminCreateQuestion**](AdminApi.md#admincreatequestion) | **POST** /api/v1/admin/questions | Crée une question avec obligatoirement ses variantes WITH_FAITH et WITHOUT_FAITH (R3)
[**adminGetReportDetail**](AdminApi.md#admingetreportdetail) | **GET** /api/v1/admin/reports/{reportId} | Détail d&#39;un signalement (uniquement le contexte signalé, jamais les réponses non révélées)
[**adminListQuestions**](AdminApi.md#adminlistquestions) | **GET** /api/v1/admin/questions | Liste paginée des questions et de leurs deux variantes (ADMIN)
[**adminListReports**](AdminApi.md#adminlistreports) | **GET** /api/v1/admin/reports | Liste paginée des signalements pour modération (MODERATOR / ADMIN)
[**adminResolveReport**](AdminApi.md#adminresolvereport) | **PATCH** /api/v1/admin/reports/{reportId} | Traite un signalement et applique une action de modération tracée
[**adminUpdateQuestion**](AdminApi.md#adminupdatequestion) | **PATCH** /api/v1/admin/questions/{questionId} | Met à jour une question ou ses variantes (ADMIN)
[**adminUpdateQuestionStatus**](AdminApi.md#adminupdatequestionstatus) | **PATCH** /api/v1/admin/questions/{questionId}/status | Publie ou archive une question (publication bloquée si les 2 variantes R3 manquent)


# **adminCreateQuestion**
> AdminQuestionView adminCreateQuestion(adminCreateQuestionRequest)

Crée une question avec obligatoirement ses variantes WITH_FAITH et WITHOUT_FAITH (R3)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAdminApi();
final AdminCreateQuestionRequest adminCreateQuestionRequest = ; // AdminCreateQuestionRequest | 

try {
    final response = api.adminCreateQuestion(adminCreateQuestionRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->adminCreateQuestion: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **adminCreateQuestionRequest** | [**AdminCreateQuestionRequest**](AdminCreateQuestionRequest.md)|  | 

### Return type

[**AdminQuestionView**](AdminQuestionView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **adminGetReportDetail**
> AdminReportDetailResponse adminGetReportDetail(reportId)

Détail d'un signalement (uniquement le contexte signalé, jamais les réponses non révélées)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAdminApi();
final String reportId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.adminGetReportDetail(reportId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->adminGetReportDetail: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **reportId** | **String**|  | 

### Return type

[**AdminReportDetailResponse**](AdminReportDetailResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **adminListQuestions**
> AdminQuestionListResponse adminListQuestions(page, limit, tierNumber, status)

Liste paginée des questions et de leurs deux variantes (ADMIN)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAdminApi();
final int page = 56; // int | 
final int limit = 56; // int | 
final int tierNumber = 56; // int | 
final QuestionStatus status = ; // QuestionStatus | 

try {
    final response = api.adminListQuestions(page, limit, tierNumber, status);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->adminListQuestions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**|  | [optional] [default to 1]
 **limit** | **int**|  | [optional] [default to 20]
 **tierNumber** | **int**|  | [optional] 
 **status** | [**QuestionStatus**](.md)|  | [optional] 

### Return type

[**AdminQuestionListResponse**](AdminQuestionListResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **adminListReports**
> AdminReportListResponse adminListReports(page, limit, status)

Liste paginée des signalements pour modération (MODERATOR / ADMIN)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAdminApi();
final int page = 56; // int | 
final int limit = 56; // int | 
final ReportStatus status = ; // ReportStatus | 

try {
    final response = api.adminListReports(page, limit, status);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->adminListReports: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**|  | [optional] [default to 1]
 **limit** | **int**|  | [optional] [default to 20]
 **status** | [**ReportStatus**](.md)|  | [optional] 

### Return type

[**AdminReportListResponse**](AdminReportListResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **adminResolveReport**
> AdminReportDetailResponse adminResolveReport(reportId, adminResolveReportRequest)

Traite un signalement et applique une action de modération tracée

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAdminApi();
final String reportId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final AdminResolveReportRequest adminResolveReportRequest = ; // AdminResolveReportRequest | 

try {
    final response = api.adminResolveReport(reportId, adminResolveReportRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->adminResolveReport: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **reportId** | **String**|  | 
 **adminResolveReportRequest** | [**AdminResolveReportRequest**](AdminResolveReportRequest.md)|  | 

### Return type

[**AdminReportDetailResponse**](AdminReportDetailResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **adminUpdateQuestion**
> AdminQuestionView adminUpdateQuestion(questionId, adminUpdateQuestionRequest)

Met à jour une question ou ses variantes (ADMIN)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAdminApi();
final String questionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final AdminUpdateQuestionRequest adminUpdateQuestionRequest = ; // AdminUpdateQuestionRequest | 

try {
    final response = api.adminUpdateQuestion(questionId, adminUpdateQuestionRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->adminUpdateQuestion: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **questionId** | **String**|  | 
 **adminUpdateQuestionRequest** | [**AdminUpdateQuestionRequest**](AdminUpdateQuestionRequest.md)|  | 

### Return type

[**AdminQuestionView**](AdminQuestionView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **adminUpdateQuestionStatus**
> AdminQuestionView adminUpdateQuestionStatus(questionId, adminUpdateQuestionStatusRequest)

Publie ou archive une question (publication bloquée si les 2 variantes R3 manquent)

### Example
```dart
import 'package:oanyeh_api/api.dart';

final api = OanyehApi().getAdminApi();
final String questionId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final AdminUpdateQuestionStatusRequest adminUpdateQuestionStatusRequest = ; // AdminUpdateQuestionStatusRequest | 

try {
    final response = api.adminUpdateQuestionStatus(questionId, adminUpdateQuestionStatusRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->adminUpdateQuestionStatus: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **questionId** | **String**|  | 
 **adminUpdateQuestionStatusRequest** | [**AdminUpdateQuestionStatusRequest**](AdminUpdateQuestionStatusRequest.md)|  | 

### Return type

[**AdminQuestionView**](AdminQuestionView.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


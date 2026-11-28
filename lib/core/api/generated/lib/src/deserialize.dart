import 'package:oanyeh_api/src/model/admin_create_question_request.dart';
import 'package:oanyeh_api/src/model/admin_question_list_response.dart';
import 'package:oanyeh_api/src/model/admin_question_option_input.dart';
import 'package:oanyeh_api/src/model/admin_question_variant_input.dart';
import 'package:oanyeh_api/src/model/admin_question_view.dart';
import 'package:oanyeh_api/src/model/admin_report_detail_response.dart';
import 'package:oanyeh_api/src/model/admin_report_list_response.dart';
import 'package:oanyeh_api/src/model/admin_report_summary_view.dart';
import 'package:oanyeh_api/src/model/admin_resolve_report_request.dart';
import 'package:oanyeh_api/src/model/admin_update_question_request.dart';
import 'package:oanyeh_api/src/model/admin_update_question_status_request.dart';
import 'package:oanyeh_api/src/model/answer_public_view.dart';
import 'package:oanyeh_api/src/model/api_error_response.dart';
import 'package:oanyeh_api/src/model/auth_tokens_response.dart';
import 'package:oanyeh_api/src/model/auth_user_view.dart';
import 'package:oanyeh_api/src/model/block_item_view.dart';
import 'package:oanyeh_api/src/model/block_list_response.dart';
import 'package:oanyeh_api/src/model/block_user_request.dart';
import 'package:oanyeh_api/src/model/consent_list_response.dart';
import 'package:oanyeh_api/src/model/conversation_list_item_view.dart';
import 'package:oanyeh_api/src/model/conversation_list_response.dart';
import 'package:oanyeh_api/src/model/create_report_request.dart';
import 'package:oanyeh_api/src/model/daily_suggestion_item.dart';
import 'package:oanyeh_api/src/model/daily_suggestions_response.dart';
import 'package:oanyeh_api/src/model/delete_account_request.dart';
import 'package:oanyeh_api/src/model/exported_own_answer_view.dart';
import 'package:oanyeh_api/src/model/exported_own_message_view.dart';
import 'package:oanyeh_api/src/model/health_response.dart';
import 'package:oanyeh_api/src/model/journey_detail_response.dart';
import 'package:oanyeh_api/src/model/journey_list_item_view.dart';
import 'package:oanyeh_api/src/model/journey_list_response.dart';
import 'package:oanyeh_api/src/model/journey_tier_summary_badge.dart';
import 'package:oanyeh_api/src/model/login_request.dart';
import 'package:oanyeh_api/src/model/mark_read_request.dart';
import 'package:oanyeh_api/src/model/match_item_view.dart';
import 'package:oanyeh_api/src/model/match_list_response.dart';
import 'package:oanyeh_api/src/model/message_cursor_response.dart';
import 'package:oanyeh_api/src/model/message_view.dart';
import 'package:oanyeh_api/src/model/my_profile_response.dart';
import 'package:oanyeh_api/src/model/page_pagination_meta.dart';
import 'package:oanyeh_api/src/model/profile_reference_data_response.dart';
import 'package:oanyeh_api/src/model/public_partner_profile_summary.dart';
import 'package:oanyeh_api/src/model/question_option_view.dart';
import 'package:oanyeh_api/src/model/record_consent_request.dart';
import 'package:oanyeh_api/src/model/reference_item.dart';
import 'package:oanyeh_api/src/model/refresh_token_request.dart';
import 'package:oanyeh_api/src/model/register_request.dart';
import 'package:oanyeh_api/src/model/register_response.dart';
import 'package:oanyeh_api/src/model/report_created_response.dart';
import 'package:oanyeh_api/src/model/resend_verification_request.dart';
import 'package:oanyeh_api/src/model/revealed_question_answer_pair.dart';
import 'package:oanyeh_api/src/model/send_message_request.dart';
import 'package:oanyeh_api/src/model/submit_answer_request.dart';
import 'package:oanyeh_api/src/model/submit_answer_response.dart';
import 'package:oanyeh_api/src/model/submit_decision_request.dart';
import 'package:oanyeh_api/src/model/submit_decision_response.dart';
import 'package:oanyeh_api/src/model/tier_detail_response.dart';
import 'package:oanyeh_api/src/model/tier_question_view.dart';
import 'package:oanyeh_api/src/model/tier_revelation_response.dart';
import 'package:oanyeh_api/src/model/tier_summary_response.dart';
import 'package:oanyeh_api/src/model/upsert_profile_request.dart';
import 'package:oanyeh_api/src/model/user_consent_view.dart';
import 'package:oanyeh_api/src/model/user_data_export_response.dart';
import 'package:oanyeh_api/src/model/verify_contact_request.dart';

final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

  ReturnType deserialize<ReturnType, BaseType>(dynamic value, String targetType, {bool growable= true}) {
      switch (targetType) {
        case 'String':
          return '$value' as ReturnType;
        case 'int':
          return (value is int ? value : int.parse('$value')) as ReturnType;
        case 'bool':
          if (value is bool) {
            return value as ReturnType;
          }
          final valueString = '$value'.toLowerCase();
          return (valueString == 'true' || valueString == '1') as ReturnType;
        case 'double':
          return (value is double ? value : double.parse('$value')) as ReturnType;
        case 'AccountRole':
          
          
        case 'AccountStatus':
          
          
        case 'AdminCreateQuestionRequest':
          return AdminCreateQuestionRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminQuestionListResponse':
          return AdminQuestionListResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminQuestionOptionInput':
          return AdminQuestionOptionInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminQuestionVariantInput':
          return AdminQuestionVariantInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminQuestionView':
          return AdminQuestionView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminReportDetailResponse':
          return AdminReportDetailResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminReportListResponse':
          return AdminReportListResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminReportSummaryView':
          return AdminReportSummaryView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminResolveReportRequest':
          return AdminResolveReportRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminUpdateQuestionRequest':
          return AdminUpdateQuestionRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AdminUpdateQuestionStatusRequest':
          return AdminUpdateQuestionStatusRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AnswerPublicView':
          return AnswerPublicView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ApiErrorResponse':
          return ApiErrorResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AuthTokensResponse':
          return AuthTokensResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AuthUserView':
          return AuthUserView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BlockItemView':
          return BlockItemView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BlockListResponse':
          return BlockListResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BlockUserRequest':
          return BlockUserRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ConsentListResponse':
          return ConsentListResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ConsentType':
          
          
        case 'ConversationListItemView':
          return ConversationListItemView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ConversationListResponse':
          return ConversationListResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CreateReportRequest':
          return CreateReportRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DailySuggestionItem':
          return DailySuggestionItem.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DailySuggestionsResponse':
          return DailySuggestionsResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DecisionType':
          
          
        case 'DeleteAccountRequest':
          return DeleteAccountRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ExportedOwnAnswerView':
          return ExportedOwnAnswerView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ExportedOwnMessageView':
          return ExportedOwnMessageView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'FaithPreference':
          
          
        case 'Gender':
          
          
        case 'HealthResponse':
          return HealthResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'JourneyDetailResponse':
          return JourneyDetailResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'JourneyListItemView':
          return JourneyListItemView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'JourneyListResponse':
          return JourneyListResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'JourneyStatus':
          
          
        case 'JourneyTierSummaryBadge':
          return JourneyTierSummaryBadge.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LocationFilterMode':
          
          
        case 'LoginRequest':
          return LoginRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MarkReadRequest':
          return MarkReadRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MatchItemView':
          return MatchItemView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MatchListResponse':
          return MatchListResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MatchMode':
          
          
        case 'MatchStatus':
          
          
        case 'MessageCursorResponse':
          return MessageCursorResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MessageView':
          return MessageView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ModerationAction':
          
          
        case 'MyProfileResponse':
          return MyProfileResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PagePaginationMeta':
          return PagePaginationMeta.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ProfileReferenceDataResponse':
          return ProfileReferenceDataResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PublicPartnerProfileSummary':
          return PublicPartnerProfileSummary.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'QuestionCategory':
          
          
        case 'QuestionOptionView':
          return QuestionOptionView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'QuestionStatus':
          
          
        case 'QuestionType':
          
          
        case 'RecordConsentRequest':
          return RecordConsentRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ReferenceItem':
          return ReferenceItem.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RefreshTokenRequest':
          return RefreshTokenRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RegisterRequest':
          return RegisterRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RegisterResponse':
          return RegisterResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RelationshipMode':
          
          
        case 'ReportContextType':
          
          
        case 'ReportCreatedResponse':
          return ReportCreatedResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ReportReason':
          
          
        case 'ReportStatus':
          
          
        case 'ResendVerificationRequest':
          return ResendVerificationRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RevealedQuestionAnswerPair':
          return RevealedQuestionAnswerPair.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SendMessageRequest':
          return SendMessageRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SubmitAnswerRequest':
          return SubmitAnswerRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SubmitAnswerResponse':
          return SubmitAnswerResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SubmitDecisionRequest':
          return SubmitDecisionRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SubmitDecisionResponse':
          return SubmitDecisionResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SummarySource':
          
          
        case 'SummaryStatus':
          
          
        case 'TierDetailResponse':
          return TierDetailResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'TierQuestionView':
          return TierQuestionView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'TierRevelationResponse':
          return TierRevelationResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'TierStatus':
          
          
        case 'TierSummaryResponse':
          return TierSummaryResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UpsertProfileRequest':
          return UpsertProfileRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UserConsentView':
          return UserConsentView.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UserDataExportResponse':
          return UserDataExportResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'VerificationChannel':
          
          
        case 'VerifyContactRequest':
          return VerifyContactRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        default:
          RegExpMatch? match;

          if (value is List && (match = _regList.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toList(growable: growable) as ReturnType;
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toSet() as ReturnType;
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)) != null) {
            targetType = match![1]!.trim(); // ignore: parameter_assignments
            return Map<String, BaseType>.fromIterables(
              value.keys as Iterable<String>,
              value.values.map((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable)),
            ) as ReturnType;
          }
          break;
    }
    throw Exception('Cannot deserialize');
  }
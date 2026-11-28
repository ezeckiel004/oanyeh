//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/report_status.dart';
import 'package:oanyeh_api/src/model/report_context_type.dart';
import 'package:oanyeh_api/src/model/moderation_action.dart';
import 'package:oanyeh_api/src/model/report_reason.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_report_detail_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminReportDetailResponse {
  /// Returns a new [AdminReportDetailResponse] instance.
  AdminReportDetailResponse({

    required  this.reportId,

    required  this.reporterId,

    required  this.reportedUserId,

    required  this.contextType,

     this.contextId,

     this.reportedSnippet,

    required  this.reason,

     this.details,

    required  this.status,

     this.moderationAction,

     this.moderatorNote,

    required  this.createdAt,

     this.resolvedAt,
  });

  @JsonKey(
    
    name: r'reportId',
    required: true,
    includeIfNull: false,
  )


  final String reportId;



  @JsonKey(
    
    name: r'reporterId',
    required: true,
    includeIfNull: false,
  )


  final String reporterId;



  @JsonKey(
    
    name: r'reportedUserId',
    required: true,
    includeIfNull: false,
  )


  final String reportedUserId;



  @JsonKey(
    
    name: r'contextType',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ReportContextType.unknownDefaultOpenApi,
  )


  final ReportContextType contextType;



  @JsonKey(
    
    name: r'contextId',
    required: false,
    includeIfNull: false,
  )


  final String? contextId;



  @JsonKey(
    
    name: r'reportedSnippet',
    required: false,
    includeIfNull: false,
  )


  final String? reportedSnippet;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ReportReason.unknownDefaultOpenApi,
  )


  final ReportReason reason;



  @JsonKey(
    
    name: r'details',
    required: false,
    includeIfNull: false,
  )


  final String? details;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ReportStatus.unknownDefaultOpenApi,
  )


  final ReportStatus status;



  @JsonKey(
    
    name: r'moderationAction',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ModerationAction.unknownDefaultOpenApi,
  )


  final ModerationAction? moderationAction;



  @JsonKey(
    
    name: r'moderatorNote',
    required: false,
    includeIfNull: false,
  )


  final String? moderatorNote;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;



  @JsonKey(
    
    name: r'resolvedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? resolvedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminReportDetailResponse &&
      other.reportId == reportId &&
      other.reporterId == reporterId &&
      other.reportedUserId == reportedUserId &&
      other.contextType == contextType &&
      other.contextId == contextId &&
      other.reportedSnippet == reportedSnippet &&
      other.reason == reason &&
      other.details == details &&
      other.status == status &&
      other.moderationAction == moderationAction &&
      other.moderatorNote == moderatorNote &&
      other.createdAt == createdAt &&
      other.resolvedAt == resolvedAt;

    @override
    int get hashCode =>
        reportId.hashCode +
        reporterId.hashCode +
        reportedUserId.hashCode +
        contextType.hashCode +
        (contextId == null ? 0 : contextId.hashCode) +
        (reportedSnippet == null ? 0 : reportedSnippet.hashCode) +
        reason.hashCode +
        (details == null ? 0 : details.hashCode) +
        status.hashCode +
        moderationAction.hashCode +
        (moderatorNote == null ? 0 : moderatorNote.hashCode) +
        createdAt.hashCode +
        (resolvedAt == null ? 0 : resolvedAt.hashCode);

  factory AdminReportDetailResponse.fromJson(Map<String, dynamic> json) => _$AdminReportDetailResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AdminReportDetailResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


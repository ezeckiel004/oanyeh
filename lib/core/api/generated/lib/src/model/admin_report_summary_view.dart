//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/report_status.dart';
import 'package:oanyeh_api/src/model/report_context_type.dart';
import 'package:oanyeh_api/src/model/report_reason.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_report_summary_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminReportSummaryView {
  /// Returns a new [AdminReportSummaryView] instance.
  AdminReportSummaryView({

    required  this.reportId,

    required  this.contextType,

    required  this.reason,

    required  this.status,

    required  this.reportedUserId,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'reportId',
    required: true,
    includeIfNull: false,
  )


  final String reportId;



  @JsonKey(
    
    name: r'contextType',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ReportContextType.unknownDefaultOpenApi,
  )


  final ReportContextType contextType;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ReportReason.unknownDefaultOpenApi,
  )


  final ReportReason reason;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ReportStatus.unknownDefaultOpenApi,
  )


  final ReportStatus status;



  @JsonKey(
    
    name: r'reportedUserId',
    required: true,
    includeIfNull: false,
  )


  final String reportedUserId;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminReportSummaryView &&
      other.reportId == reportId &&
      other.contextType == contextType &&
      other.reason == reason &&
      other.status == status &&
      other.reportedUserId == reportedUserId &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        reportId.hashCode +
        contextType.hashCode +
        reason.hashCode +
        status.hashCode +
        reportedUserId.hashCode +
        createdAt.hashCode;

  factory AdminReportSummaryView.fromJson(Map<String, dynamic> json) => _$AdminReportSummaryViewFromJson(json);

  Map<String, dynamic> toJson() => _$AdminReportSummaryViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


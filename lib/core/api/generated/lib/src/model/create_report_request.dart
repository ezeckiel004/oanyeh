//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/report_context_type.dart';
import 'package:oanyeh_api/src/model/report_reason.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_report_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreateReportRequest {
  /// Returns a new [CreateReportRequest] instance.
  CreateReportRequest({

    required  this.reportedUserId,

    required  this.contextType,

     this.contextId,

    required  this.reason,

     this.details,

     this.alsoBlock = true,
  });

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
    defaultValue: true,
    name: r'alsoBlock',
    required: false,
    includeIfNull: false,
  )


  final bool? alsoBlock;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreateReportRequest &&
      other.reportedUserId == reportedUserId &&
      other.contextType == contextType &&
      other.contextId == contextId &&
      other.reason == reason &&
      other.details == details &&
      other.alsoBlock == alsoBlock;

    @override
    int get hashCode =>
        reportedUserId.hashCode +
        contextType.hashCode +
        (contextId == null ? 0 : contextId.hashCode) +
        reason.hashCode +
        (details == null ? 0 : details.hashCode) +
        alsoBlock.hashCode;

  factory CreateReportRequest.fromJson(Map<String, dynamic> json) => _$CreateReportRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateReportRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


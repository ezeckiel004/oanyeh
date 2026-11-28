//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/moderation_action.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_resolve_report_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminResolveReportRequest {
  /// Returns a new [AdminResolveReportRequest] instance.
  AdminResolveReportRequest({

    required  this.status,

    required  this.moderationAction,

     this.moderatorNote,

     this.suspensionDays,
  });

  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: AdminResolveReportRequestStatusEnum.unknownDefaultOpenApi,
  )


  final AdminResolveReportRequestStatusEnum status;



  @JsonKey(
    
    name: r'moderationAction',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ModerationAction.unknownDefaultOpenApi,
  )


  final ModerationAction moderationAction;



  @JsonKey(
    
    name: r'moderatorNote',
    required: false,
    includeIfNull: false,
  )


  final String? moderatorNote;



          // minimum: 1
          // maximum: 365
  @JsonKey(
    
    name: r'suspensionDays',
    required: false,
    includeIfNull: false,
  )


  final int? suspensionDays;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminResolveReportRequest &&
      other.status == status &&
      other.moderationAction == moderationAction &&
      other.moderatorNote == moderatorNote &&
      other.suspensionDays == suspensionDays;

    @override
    int get hashCode =>
        status.hashCode +
        moderationAction.hashCode +
        (moderatorNote == null ? 0 : moderatorNote.hashCode) +
        (suspensionDays == null ? 0 : suspensionDays.hashCode);

  factory AdminResolveReportRequest.fromJson(Map<String, dynamic> json) => _$AdminResolveReportRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AdminResolveReportRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

enum AdminResolveReportRequestStatusEnum {
@JsonValue(r'IN_REVIEW')
IN_REVIEW(r'IN_REVIEW'),
@JsonValue(r'RESOLVED')
RESOLVED(r'RESOLVED'),
@JsonValue(r'DISMISSED')
DISMISSED(r'DISMISSED'),
@JsonValue(r'unknown_default_open_api')
unknownDefaultOpenApi(r'unknown_default_open_api');

const AdminResolveReportRequestStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



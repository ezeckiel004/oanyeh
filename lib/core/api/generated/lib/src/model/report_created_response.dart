//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/report_status.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'report_created_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReportCreatedResponse {
  /// Returns a new [ReportCreatedResponse] instance.
  ReportCreatedResponse({

    required  this.reportId,

    required  this.status,

    required  this.blocked,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'reportId',
    required: true,
    includeIfNull: false,
  )


  final String reportId;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ReportStatus.unknownDefaultOpenApi,
  )


  final ReportStatus status;



  @JsonKey(
    
    name: r'blocked',
    required: true,
    includeIfNull: false,
  )


  final bool blocked;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ReportCreatedResponse &&
      other.reportId == reportId &&
      other.status == status &&
      other.blocked == blocked &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        reportId.hashCode +
        status.hashCode +
        blocked.hashCode +
        createdAt.hashCode;

  factory ReportCreatedResponse.fromJson(Map<String, dynamic> json) => _$ReportCreatedResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ReportCreatedResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


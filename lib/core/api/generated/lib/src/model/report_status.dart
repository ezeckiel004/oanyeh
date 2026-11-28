//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum ReportStatus {
  @JsonValue(r'OPEN')
  OPEN(r'OPEN'),
  @JsonValue(r'IN_REVIEW')
  IN_REVIEW(r'IN_REVIEW'),
  @JsonValue(r'RESOLVED')
  RESOLVED(r'RESOLVED'),
  @JsonValue(r'DISMISSED')
  DISMISSED(r'DISMISSED'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ReportStatus(this.value);

  final String value;

  @override
  String toString() => value;
}

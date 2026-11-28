//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum JourneyStatus {
  @JsonValue(r'ACTIVE')
  ACTIVE(r'ACTIVE'),
  @JsonValue(r'COMPLETED')
  COMPLETED(r'COMPLETED'),
  @JsonValue(r'UNMATCHED')
  UNMATCHED(r'UNMATCHED'),
  @JsonValue(r'BLOCKED')
  BLOCKED(r'BLOCKED'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const JourneyStatus(this.value);

  final String value;

  @override
  String toString() => value;
}

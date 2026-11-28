//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum MatchStatus {
  @JsonValue(r'ACTIVE')
  ACTIVE(r'ACTIVE'),
  @JsonValue(r'UNMATCHED')
  UNMATCHED(r'UNMATCHED'),
  @JsonValue(r'BLOCKED')
  BLOCKED(r'BLOCKED'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const MatchStatus(this.value);

  final String value;

  @override
  String toString() => value;
}

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum ModerationAction {
  @JsonValue(r'NONE')
  NONE(r'NONE'),
  @JsonValue(r'WARNING')
  WARNING(r'WARNING'),
  @JsonValue(r'SUSPEND_USER')
  SUSPEND_USER(r'SUSPEND_USER'),
  @JsonValue(r'BAN_USER')
  BAN_USER(r'BAN_USER'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ModerationAction(this.value);

  final String value;

  @override
  String toString() => value;
}

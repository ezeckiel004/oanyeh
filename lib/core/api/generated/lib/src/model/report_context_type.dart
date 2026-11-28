//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum ReportContextType {
  @JsonValue(r'PROFILE')
  PROFILE(r'PROFILE'),
  @JsonValue(r'CHAT_MESSAGE')
  CHAT_MESSAGE(r'CHAT_MESSAGE'),
  @JsonValue(r'JOURNEY_ANSWER')
  JOURNEY_ANSWER(r'JOURNEY_ANSWER'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ReportContextType(this.value);

  final String value;

  @override
  String toString() => value;
}

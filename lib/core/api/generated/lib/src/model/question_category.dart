//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum QuestionCategory {
  @JsonValue(r'DAILY_LIFE')
  DAILY_LIFE(r'DAILY_LIFE'),
  @JsonValue(r'VALUES')
  VALUES(r'VALUES'),
  @JsonValue(r'COMMUNICATION')
  COMMUNICATION(r'COMMUNICATION'),
  @JsonValue(r'RELATIONSHIP_VISION')
  RELATIONSHIP_VISION(r'RELATIONSHIP_VISION'),
  @JsonValue(r'FAITH_AND_MEANING')
  FAITH_AND_MEANING(r'FAITH_AND_MEANING'),
  @JsonValue(r'FUTURE_PLANS')
  FUTURE_PLANS(r'FUTURE_PLANS'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const QuestionCategory(this.value);

  final String value;

  @override
  String toString() => value;
}

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum QuestionType {
  @JsonValue(r'CHOICE_WITH_NOTE')
  CHOICE_WITH_NOTE(r'CHOICE_WITH_NOTE'),
  @JsonValue(r'SINGLE_CHOICE')
  SINGLE_CHOICE(r'SINGLE_CHOICE'),
  @JsonValue(r'OPEN_TEXT')
  OPEN_TEXT(r'OPEN_TEXT'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const QuestionType(this.value);

  final String value;

  @override
  String toString() => value;
}

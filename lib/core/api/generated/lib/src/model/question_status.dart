//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum QuestionStatus {
  @JsonValue(r'DRAFT')
  DRAFT(r'DRAFT'),
  @JsonValue(r'PUBLISHED')
  PUBLISHED(r'PUBLISHED'),
  @JsonValue(r'ARCHIVED')
  ARCHIVED(r'ARCHIVED'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const QuestionStatus(this.value);

  final String value;

  @override
  String toString() => value;
}

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum Gender {
  @JsonValue(r'WOMAN')
  WOMAN(r'WOMAN'),
  @JsonValue(r'MAN')
  MAN(r'MAN'),
  @JsonValue(r'NON_BINARY')
  NON_BINARY(r'NON_BINARY'),
  @JsonValue(r'PREFER_NOT_TO_SAY')
  PREFER_NOT_TO_SAY(r'PREFER_NOT_TO_SAY'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const Gender(this.value);

  final String value;

  @override
  String toString() => value;
}

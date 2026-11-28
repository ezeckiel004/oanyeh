//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum DecisionType {
  @JsonValue(r'INTERESTED')
  INTERESTED(r'INTERESTED'),
  @JsonValue(r'PASS')
  PASS(r'PASS'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const DecisionType(this.value);

  final String value;

  @override
  String toString() => value;
}

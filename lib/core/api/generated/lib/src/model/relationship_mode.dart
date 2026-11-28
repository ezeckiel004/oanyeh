//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum RelationshipMode {
  @JsonValue(r'DATING')
  DATING(r'DATING'),
  @JsonValue(r'FRIENDSHIP')
  FRIENDSHIP(r'FRIENDSHIP'),
  @JsonValue(r'BOTH')
  BOTH(r'BOTH'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const RelationshipMode(this.value);

  final String value;

  @override
  String toString() => value;
}

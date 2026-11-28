//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum FaithPreference {
  @JsonValue(r'WITH_FAITH')
  WITH_FAITH(r'WITH_FAITH'),
  @JsonValue(r'WITHOUT_FAITH')
  WITHOUT_FAITH(r'WITHOUT_FAITH'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const FaithPreference(this.value);

  final String value;

  @override
  String toString() => value;
}

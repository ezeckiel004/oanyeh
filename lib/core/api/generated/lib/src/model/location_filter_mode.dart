//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// D7 — filtrage par pays par défaut (COUNTRY) ou par rayon géographique optionnel (RADIUS)
enum LocationFilterMode {
  @JsonValue(r'COUNTRY')
  COUNTRY(r'COUNTRY'),
  @JsonValue(r'RADIUS')
  RADIUS(r'RADIUS'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const LocationFilterMode(this.value);

  final String value;

  @override
  String toString() => value;
}

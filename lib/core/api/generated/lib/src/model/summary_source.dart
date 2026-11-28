//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum SummarySource {
  @JsonValue(r'AI_EXTERNAL')
  AI_EXTERNAL(r'AI_EXTERNAL'),
  @JsonValue(r'HEURISTIC_FALLBACK')
  HEURISTIC_FALLBACK(r'HEURISTIC_FALLBACK'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const SummarySource(this.value);

  final String value;

  @override
  String toString() => value;
}

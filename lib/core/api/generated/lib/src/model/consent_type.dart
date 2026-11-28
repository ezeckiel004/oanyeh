//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum ConsentType {
  @JsonValue(r'TERMS_OF_SERVICE')
  TERMS_OF_SERVICE(r'TERMS_OF_SERVICE'),
  @JsonValue(r'PRIVACY_POLICY')
  PRIVACY_POLICY(r'PRIVACY_POLICY'),
  @JsonValue(r'AGE_DECLARATION_18_PLUS')
  AGE_DECLARATION_18_PLUS(r'AGE_DECLARATION_18_PLUS'),
  @JsonValue(r'SENSITIVE_DATA_FAITH_AND_VALUES')
  SENSITIVE_DATA_FAITH_AND_VALUES(r'SENSITIVE_DATA_FAITH_AND_VALUES'),
  @JsonValue(r'AI_SUMMARY_PROCESSING')
  AI_SUMMARY_PROCESSING(r'AI_SUMMARY_PROCESSING'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ConsentType(this.value);

  final String value;

  @override
  String toString() => value;
}

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum ReportReason {
  @JsonValue(r'HARASSMENT')
  HARASSMENT(r'HARASSMENT'),
  @JsonValue(r'INAPPROPRIATE_CONTENT')
  INAPPROPRIATE_CONTENT(r'INAPPROPRIATE_CONTENT'),
  @JsonValue(r'UNDERAGE_SUSPECTED')
  UNDERAGE_SUSPECTED(r'UNDERAGE_SUSPECTED'),
  @JsonValue(r'SPAM_SCAM')
  SPAM_SCAM(r'SPAM_SCAM'),
  @JsonValue(r'HATE_SPEECH')
  HATE_SPEECH(r'HATE_SPEECH'),
  @JsonValue(r'OTHER')
  OTHER(r'OTHER'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ReportReason(this.value);

  final String value;

  @override
  String toString() => value;
}

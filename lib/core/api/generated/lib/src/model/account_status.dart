//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum AccountStatus {
  @JsonValue(r'PENDING_VERIFICATION')
  PENDING_VERIFICATION(r'PENDING_VERIFICATION'),
  @JsonValue(r'ACTIVE')
  ACTIVE(r'ACTIVE'),
  @JsonValue(r'SUSPENDED')
  SUSPENDED(r'SUSPENDED'),
  @JsonValue(r'BANNED')
  BANNED(r'BANNED'),
  @JsonValue(r'DELETED')
  DELETED(r'DELETED'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const AccountStatus(this.value);

  final String value;

  @override
  String toString() => value;
}

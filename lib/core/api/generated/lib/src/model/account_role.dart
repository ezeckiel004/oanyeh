//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum AccountRole {
  @JsonValue(r'USER')
  USER(r'USER'),
  @JsonValue(r'MODERATOR')
  MODERATOR(r'MODERATOR'),
  @JsonValue(r'ADMIN')
  ADMIN(r'ADMIN'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const AccountRole(this.value);

  final String value;

  @override
  String toString() => value;
}

//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// MVP (D4) — vérification OTP par email uniquement (téléphone optionnel sans SMS OTP)
enum VerificationChannel {
  @JsonValue(r'EMAIL')
  EMAIL(r'EMAIL'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const VerificationChannel(this.value);

  final String value;

  @override
  String toString() => value;
}

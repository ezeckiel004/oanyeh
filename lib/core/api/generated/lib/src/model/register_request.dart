//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'register_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RegisterRequest {
  /// Returns a new [RegisterRequest] instance.
  RegisterRequest({

    required  this.email,

     this.phoneE164,

    required  this.password,

    required  this.birthDate,

    required  this.acceptedTermsVersion,

    required  this.acceptedPrivacyVersion,
  });

  @JsonKey(
    
    name: r'email',
    required: true,
    includeIfNull: false,
  )


  final String email;



  @JsonKey(
    
    name: r'phoneE164',
    required: false,
    includeIfNull: false,
  )


  final String? phoneE164;



  @JsonKey(
    
    name: r'password',
    required: true,
    includeIfNull: false,
  )


  final String password;



  @JsonKey(
    
    name: r'birthDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime birthDate;



  @JsonKey(
    
    name: r'acceptedTermsVersion',
    required: true,
    includeIfNull: false,
  )


  final String acceptedTermsVersion;



  @JsonKey(
    
    name: r'acceptedPrivacyVersion',
    required: true,
    includeIfNull: false,
  )


  final String acceptedPrivacyVersion;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RegisterRequest &&
      other.email == email &&
      other.phoneE164 == phoneE164 &&
      other.password == password &&
      other.birthDate == birthDate &&
      other.acceptedTermsVersion == acceptedTermsVersion &&
      other.acceptedPrivacyVersion == acceptedPrivacyVersion;

    @override
    int get hashCode =>
        email.hashCode +
        (phoneE164 == null ? 0 : phoneE164.hashCode) +
        password.hashCode +
        birthDate.hashCode +
        acceptedTermsVersion.hashCode +
        acceptedPrivacyVersion.hashCode;

  factory RegisterRequest.fromJson(Map<String, dynamic> json) => _$RegisterRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


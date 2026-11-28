//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/verification_channel.dart';
import 'package:oanyeh_api/src/model/account_status.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'register_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RegisterResponse {
  /// Returns a new [RegisterResponse] instance.
  RegisterResponse({

    required  this.userId,

    required  this.status,

    required  this.verificationChannel,

    required  this.verificationExpiresAt,
  });

  @JsonKey(
    
    name: r'userId',
    required: true,
    includeIfNull: false,
  )


  final String userId;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: AccountStatus.unknownDefaultOpenApi,
  )


  final AccountStatus status;



  @JsonKey(
    
    name: r'verificationChannel',
    required: true,
    includeIfNull: false,
  unknownEnumValue: VerificationChannel.unknownDefaultOpenApi,
  )


  final VerificationChannel verificationChannel;



  @JsonKey(
    
    name: r'verificationExpiresAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime verificationExpiresAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RegisterResponse &&
      other.userId == userId &&
      other.status == status &&
      other.verificationChannel == verificationChannel &&
      other.verificationExpiresAt == verificationExpiresAt;

    @override
    int get hashCode =>
        userId.hashCode +
        status.hashCode +
        verificationChannel.hashCode +
        verificationExpiresAt.hashCode;

  factory RegisterResponse.fromJson(Map<String, dynamic> json) => _$RegisterResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


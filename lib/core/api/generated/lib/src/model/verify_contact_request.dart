//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/verification_channel.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'verify_contact_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VerifyContactRequest {
  /// Returns a new [VerifyContactRequest] instance.
  VerifyContactRequest({

    required  this.email,

    required  this.channel,

    required  this.code,
  });

  @JsonKey(
    
    name: r'email',
    required: true,
    includeIfNull: false,
  )


  final String email;



  @JsonKey(
    
    name: r'channel',
    required: true,
    includeIfNull: false,
  unknownEnumValue: VerificationChannel.unknownDefaultOpenApi,
  )


  final VerificationChannel channel;



  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;





    @override
    bool operator ==(Object other) => identical(this, other) || other is VerifyContactRequest &&
      other.email == email &&
      other.channel == channel &&
      other.code == code;

    @override
    int get hashCode =>
        email.hashCode +
        channel.hashCode +
        code.hashCode;

  factory VerifyContactRequest.fromJson(Map<String, dynamic> json) => _$VerifyContactRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyContactRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


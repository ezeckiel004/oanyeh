//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/verification_channel.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'resend_verification_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ResendVerificationRequest {
  /// Returns a new [ResendVerificationRequest] instance.
  ResendVerificationRequest({

    required  this.email,

    required  this.channel,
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





    @override
    bool operator ==(Object other) => identical(this, other) || other is ResendVerificationRequest &&
      other.email == email &&
      other.channel == channel;

    @override
    int get hashCode =>
        email.hashCode +
        channel.hashCode;

  factory ResendVerificationRequest.fromJson(Map<String, dynamic> json) => _$ResendVerificationRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ResendVerificationRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


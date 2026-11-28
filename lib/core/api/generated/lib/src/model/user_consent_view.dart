//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/consent_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_consent_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UserConsentView {
  /// Returns a new [UserConsentView] instance.
  UserConsentView({

    required  this.consentType,

    required  this.policyVersion,

    required  this.granted,

    required  this.grantedAt,

     this.revokedAt,
  });

  @JsonKey(
    
    name: r'consentType',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ConsentType.unknownDefaultOpenApi,
  )


  final ConsentType consentType;



  @JsonKey(
    
    name: r'policyVersion',
    required: true,
    includeIfNull: false,
  )


  final String policyVersion;



  @JsonKey(
    
    name: r'granted',
    required: true,
    includeIfNull: false,
  )


  final bool granted;



  @JsonKey(
    
    name: r'grantedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime grantedAt;



  @JsonKey(
    
    name: r'revokedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? revokedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UserConsentView &&
      other.consentType == consentType &&
      other.policyVersion == policyVersion &&
      other.granted == granted &&
      other.grantedAt == grantedAt &&
      other.revokedAt == revokedAt;

    @override
    int get hashCode =>
        consentType.hashCode +
        policyVersion.hashCode +
        granted.hashCode +
        grantedAt.hashCode +
        (revokedAt == null ? 0 : revokedAt.hashCode);

  factory UserConsentView.fromJson(Map<String, dynamic> json) => _$UserConsentViewFromJson(json);

  Map<String, dynamic> toJson() => _$UserConsentViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


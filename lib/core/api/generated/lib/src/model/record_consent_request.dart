//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/consent_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'record_consent_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RecordConsentRequest {
  /// Returns a new [RecordConsentRequest] instance.
  RecordConsentRequest({

    required  this.consentType,

    required  this.policyVersion,

    required  this.granted,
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





    @override
    bool operator ==(Object other) => identical(this, other) || other is RecordConsentRequest &&
      other.consentType == consentType &&
      other.policyVersion == policyVersion &&
      other.granted == granted;

    @override
    int get hashCode =>
        consentType.hashCode +
        policyVersion.hashCode +
        granted.hashCode;

  factory RecordConsentRequest.fromJson(Map<String, dynamic> json) => _$RecordConsentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RecordConsentRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


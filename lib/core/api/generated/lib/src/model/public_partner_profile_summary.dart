//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/faith_preference.dart';
import 'package:oanyeh_api/src/model/relationship_mode.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'public_partner_profile_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PublicPartnerProfileSummary {
  /// Returns a new [PublicPartnerProfileSummary] instance.
  PublicPartnerProfileSummary({

    required  this.userId,

    required  this.displayName,

    required  this.age,

     this.city,

    required  this.countryCode,

     this.distanceKm,

     this.bio,

     this.avatarUrl,

    required  this.relationshipMode,

    required  this.faithPreference,

    required  this.intentions,

    required  this.values,
  });

  @JsonKey(
    
    name: r'userId',
    required: true,
    includeIfNull: false,
  )


  final String userId;



  @JsonKey(
    
    name: r'displayName',
    required: true,
    includeIfNull: false,
  )


  final String displayName;



          // minimum: 18
  @JsonKey(
    
    name: r'age',
    required: true,
    includeIfNull: false,
  )


  final int age;



  @JsonKey(
    
    name: r'city',
    required: false,
    includeIfNull: false,
  )


  final String? city;



  @JsonKey(
    
    name: r'countryCode',
    required: true,
    includeIfNull: false,
  )


  final String countryCode;



      /// Distance approximative arrondie au km si les deux profils ont activé la géolocalisation (jamais lat/lng exactes — D7/R7)
          // minimum: 0
  @JsonKey(
    
    name: r'distanceKm',
    required: false,
    includeIfNull: false,
  )


  final int? distanceKm;



  @JsonKey(
    
    name: r'bio',
    required: false,
    includeIfNull: false,
  )


  final String? bio;



  @JsonKey(
    
    name: r'avatarUrl',
    required: false,
    includeIfNull: false,
  )


  final String? avatarUrl;



  @JsonKey(
    
    name: r'relationshipMode',
    required: true,
    includeIfNull: false,
  unknownEnumValue: RelationshipMode.unknownDefaultOpenApi,
  )


  final RelationshipMode relationshipMode;



  @JsonKey(
    
    name: r'faithPreference',
    required: true,
    includeIfNull: false,
  unknownEnumValue: FaithPreference.unknownDefaultOpenApi,
  )


  final FaithPreference faithPreference;



  @JsonKey(
    
    name: r'intentions',
    required: true,
    includeIfNull: false,
  )


  final List<String> intentions;



  @JsonKey(
    
    name: r'values',
    required: true,
    includeIfNull: false,
  )


  final List<String> values;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PublicPartnerProfileSummary &&
      other.userId == userId &&
      other.displayName == displayName &&
      other.age == age &&
      other.city == city &&
      other.countryCode == countryCode &&
      other.distanceKm == distanceKm &&
      other.bio == bio &&
      other.avatarUrl == avatarUrl &&
      other.relationshipMode == relationshipMode &&
      other.faithPreference == faithPreference &&
      other.intentions == intentions &&
      other.values == values;

    @override
    int get hashCode =>
        userId.hashCode +
        displayName.hashCode +
        age.hashCode +
        (city == null ? 0 : city.hashCode) +
        countryCode.hashCode +
        (distanceKm == null ? 0 : distanceKm.hashCode) +
        (bio == null ? 0 : bio.hashCode) +
        (avatarUrl == null ? 0 : avatarUrl.hashCode) +
        relationshipMode.hashCode +
        faithPreference.hashCode +
        intentions.hashCode +
        values.hashCode;

  factory PublicPartnerProfileSummary.fromJson(Map<String, dynamic> json) => _$PublicPartnerProfileSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$PublicPartnerProfileSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


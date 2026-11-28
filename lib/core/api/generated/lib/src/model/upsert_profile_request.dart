//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/faith_preference.dart';
import 'package:oanyeh_api/src/model/gender.dart';
import 'package:oanyeh_api/src/model/relationship_mode.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'upsert_profile_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UpsertProfileRequest {
  /// Returns a new [UpsertProfileRequest] instance.
  UpsertProfileRequest({

    required  this.displayName,

     this.bio,

     this.city,

     this.countryCode = 'FR',

     this.latitude,

     this.longitude,

     this.searchRadiusKm,

     this.avatarUrl,

    required  this.gender,

     this.seekingGenders,

    required  this.relationshipMode,

    required  this.faithPreference,

    required  this.intentions,

    required  this.values,

     this.ageRangeMin = 18,

     this.ageRangeMax = 99,

     this.isDiscoverable = true,
  });

  @JsonKey(
    
    name: r'displayName',
    required: true,
    includeIfNull: false,
  )


  final String displayName;



  @JsonKey(
    
    name: r'bio',
    required: false,
    includeIfNull: false,
  )


  final String? bio;



  @JsonKey(
    
    name: r'city',
    required: false,
    includeIfNull: false,
  )


  final String? city;



  @JsonKey(
    defaultValue: 'FR',
    name: r'countryCode',
    required: false,
    includeIfNull: false,
  )


  final String? countryCode;



      /// Coordonnée GPS optionnelle pour le filtrage par rayon (D7 — jamais exposée aux autres utilisateurs)
          // minimum: -90
          // maximum: 90
  @JsonKey(
    
    name: r'latitude',
    required: false,
    includeIfNull: false,
  )


  final double? latitude;



      /// Coordonnée GPS optionnelle pour le filtrage par rayon (D7 — jamais exposée aux autres utilisateurs)
          // minimum: -180
          // maximum: 180
  @JsonKey(
    
    name: r'longitude',
    required: false,
    includeIfNull: false,
  )


  final double? longitude;



      /// Rayon de recherche optionnel en km ; null conserve le filtrage par pays par défaut (D7)
          // minimum: 5
          // maximum: 500
  @JsonKey(
    
    name: r'searchRadiusKm',
    required: false,
    includeIfNull: false,
  )


  final int? searchRadiusKm;



  @JsonKey(
    
    name: r'avatarUrl',
    required: false,
    includeIfNull: false,
  )


  final String? avatarUrl;



  @JsonKey(
    
    name: r'gender',
    required: true,
    includeIfNull: false,
  unknownEnumValue: Gender.unknownDefaultOpenApi,
  )


  final Gender gender;



  @JsonKey(
    
    name: r'seekingGenders',
    required: false,
    includeIfNull: false,
  unknownEnumValue: Gender.unknownDefaultOpenApi,
  )


  final List<Gender>? seekingGenders;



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



          // minimum: 18
  @JsonKey(
    defaultValue: 18,
    name: r'ageRangeMin',
    required: false,
    includeIfNull: false,
  )


  final int? ageRangeMin;



          // maximum: 99
  @JsonKey(
    defaultValue: 99,
    name: r'ageRangeMax',
    required: false,
    includeIfNull: false,
  )


  final int? ageRangeMax;



  @JsonKey(
    defaultValue: true,
    name: r'isDiscoverable',
    required: false,
    includeIfNull: false,
  )


  final bool? isDiscoverable;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UpsertProfileRequest &&
      other.displayName == displayName &&
      other.bio == bio &&
      other.city == city &&
      other.countryCode == countryCode &&
      other.latitude == latitude &&
      other.longitude == longitude &&
      other.searchRadiusKm == searchRadiusKm &&
      other.avatarUrl == avatarUrl &&
      other.gender == gender &&
      other.seekingGenders == seekingGenders &&
      other.relationshipMode == relationshipMode &&
      other.faithPreference == faithPreference &&
      other.intentions == intentions &&
      other.values == values &&
      other.ageRangeMin == ageRangeMin &&
      other.ageRangeMax == ageRangeMax &&
      other.isDiscoverable == isDiscoverable;

    @override
    int get hashCode =>
        displayName.hashCode +
        (bio == null ? 0 : bio.hashCode) +
        (city == null ? 0 : city.hashCode) +
        countryCode.hashCode +
        (latitude == null ? 0 : latitude.hashCode) +
        (longitude == null ? 0 : longitude.hashCode) +
        (searchRadiusKm == null ? 0 : searchRadiusKm.hashCode) +
        (avatarUrl == null ? 0 : avatarUrl.hashCode) +
        gender.hashCode +
        seekingGenders.hashCode +
        relationshipMode.hashCode +
        faithPreference.hashCode +
        intentions.hashCode +
        values.hashCode +
        ageRangeMin.hashCode +
        ageRangeMax.hashCode +
        isDiscoverable.hashCode;

  factory UpsertProfileRequest.fromJson(Map<String, dynamic> json) => _$UpsertProfileRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpsertProfileRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/faith_preference.dart';
import 'package:oanyeh_api/src/model/gender.dart';
import 'package:oanyeh_api/src/model/relationship_mode.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'my_profile_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MyProfileResponse {
  /// Returns a new [MyProfileResponse] instance.
  MyProfileResponse({

    required  this.userId,

    required  this.displayName,

     this.bio,

     this.city,

    required  this.countryCode,

    required  this.hasCoordinates,

     this.searchRadiusKm,

     this.avatarUrl,

    required  this.age,

    required  this.gender,

    required  this.seekingGenders,

    required  this.relationshipMode,

    required  this.faithPreference,

    required  this.intentions,

    required  this.values,

    required  this.ageRangeMin,

    required  this.ageRangeMax,

    required  this.isDiscoverable,

    required  this.updatedAt,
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
    
    name: r'countryCode',
    required: true,
    includeIfNull: false,
  )


  final String countryCode;



      /// Indique si des coordonnées géographiques optionnelles sont enregistrées (D7)
  @JsonKey(
    
    name: r'hasCoordinates',
    required: true,
    includeIfNull: false,
  )


  final bool hasCoordinates;



      /// Rayon de recherche géographique optionnel en km (null = filtrage par pays par défaut)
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



          // minimum: 18
  @JsonKey(
    
    name: r'age',
    required: true,
    includeIfNull: false,
  )


  final int age;



  @JsonKey(
    
    name: r'gender',
    required: true,
    includeIfNull: false,
  unknownEnumValue: Gender.unknownDefaultOpenApi,
  )


  final Gender gender;



  @JsonKey(
    
    name: r'seekingGenders',
    required: true,
    includeIfNull: false,
  unknownEnumValue: Gender.unknownDefaultOpenApi,
  )


  final List<Gender> seekingGenders;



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
    
    name: r'ageRangeMin',
    required: true,
    includeIfNull: false,
  )


  final int ageRangeMin;



          // maximum: 99
  @JsonKey(
    
    name: r'ageRangeMax',
    required: true,
    includeIfNull: false,
  )


  final int ageRangeMax;



  @JsonKey(
    
    name: r'isDiscoverable',
    required: true,
    includeIfNull: false,
  )


  final bool isDiscoverable;



  @JsonKey(
    
    name: r'updatedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MyProfileResponse &&
      other.userId == userId &&
      other.displayName == displayName &&
      other.bio == bio &&
      other.city == city &&
      other.countryCode == countryCode &&
      other.hasCoordinates == hasCoordinates &&
      other.searchRadiusKm == searchRadiusKm &&
      other.avatarUrl == avatarUrl &&
      other.age == age &&
      other.gender == gender &&
      other.seekingGenders == seekingGenders &&
      other.relationshipMode == relationshipMode &&
      other.faithPreference == faithPreference &&
      other.intentions == intentions &&
      other.values == values &&
      other.ageRangeMin == ageRangeMin &&
      other.ageRangeMax == ageRangeMax &&
      other.isDiscoverable == isDiscoverable &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        userId.hashCode +
        displayName.hashCode +
        (bio == null ? 0 : bio.hashCode) +
        (city == null ? 0 : city.hashCode) +
        countryCode.hashCode +
        hasCoordinates.hashCode +
        (searchRadiusKm == null ? 0 : searchRadiusKm.hashCode) +
        (avatarUrl == null ? 0 : avatarUrl.hashCode) +
        age.hashCode +
        gender.hashCode +
        seekingGenders.hashCode +
        relationshipMode.hashCode +
        faithPreference.hashCode +
        intentions.hashCode +
        values.hashCode +
        ageRangeMin.hashCode +
        ageRangeMax.hashCode +
        isDiscoverable.hashCode +
        updatedAt.hashCode;

  factory MyProfileResponse.fromJson(Map<String, dynamic> json) => _$MyProfileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MyProfileResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


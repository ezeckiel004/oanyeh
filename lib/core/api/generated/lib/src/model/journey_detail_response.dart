//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/match_mode.dart';
import 'package:oanyeh_api/src/model/public_partner_profile_summary.dart';
import 'package:oanyeh_api/src/model/journey_tier_summary_badge.dart';
import 'package:oanyeh_api/src/model/faith_preference.dart';
import 'package:oanyeh_api/src/model/journey_status.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'journey_detail_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class JourneyDetailResponse {
  /// Returns a new [JourneyDetailResponse] instance.
  JourneyDetailResponse({

    required  this.journeyId,

    required  this.matchId,

    required  this.mode,

    required  this.faithMode,

    required  this.status,

    required  this.currentTierNumber,

    required  this.totalTiers,

    required  this.partner,

    required  this.tiers,

    required  this.startedAt,

     this.completedAt,
  });

  @JsonKey(
    
    name: r'journeyId',
    required: true,
    includeIfNull: false,
  )


  final String journeyId;



  @JsonKey(
    
    name: r'matchId',
    required: true,
    includeIfNull: false,
  )


  final String matchId;



  @JsonKey(
    
    name: r'mode',
    required: true,
    includeIfNull: false,
  unknownEnumValue: MatchMode.unknownDefaultOpenApi,
  )


  final MatchMode mode;



  @JsonKey(
    
    name: r'faithMode',
    required: true,
    includeIfNull: false,
  unknownEnumValue: FaithPreference.unknownDefaultOpenApi,
  )


  final FaithPreference faithMode;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: JourneyStatus.unknownDefaultOpenApi,
  )


  final JourneyStatus status;



          // minimum: 1
          // maximum: 5
  @JsonKey(
    
    name: r'currentTierNumber',
    required: true,
    includeIfNull: false,
  )


  final int currentTierNumber;



  @JsonKey(
    
    name: r'totalTiers',
    required: true,
    includeIfNull: false,
  )


  final int totalTiers;



  @JsonKey(
    
    name: r'partner',
    required: true,
    includeIfNull: false,
  )


  final PublicPartnerProfileSummary partner;



  @JsonKey(
    
    name: r'tiers',
    required: true,
    includeIfNull: false,
  )


  final List<JourneyTierSummaryBadge> tiers;



  @JsonKey(
    
    name: r'startedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime startedAt;



  @JsonKey(
    
    name: r'completedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? completedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is JourneyDetailResponse &&
      other.journeyId == journeyId &&
      other.matchId == matchId &&
      other.mode == mode &&
      other.faithMode == faithMode &&
      other.status == status &&
      other.currentTierNumber == currentTierNumber &&
      other.totalTiers == totalTiers &&
      other.partner == partner &&
      other.tiers == tiers &&
      other.startedAt == startedAt &&
      other.completedAt == completedAt;

    @override
    int get hashCode =>
        journeyId.hashCode +
        matchId.hashCode +
        mode.hashCode +
        faithMode.hashCode +
        status.hashCode +
        currentTierNumber.hashCode +
        totalTiers.hashCode +
        partner.hashCode +
        tiers.hashCode +
        startedAt.hashCode +
        (completedAt == null ? 0 : completedAt.hashCode);

  factory JourneyDetailResponse.fromJson(Map<String, dynamic> json) => _$JourneyDetailResponseFromJson(json);

  Map<String, dynamic> toJson() => _$JourneyDetailResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


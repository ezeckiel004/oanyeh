//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/tier_status.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'journey_tier_summary_badge.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class JourneyTierSummaryBadge {
  /// Returns a new [JourneyTierSummaryBadge] instance.
  JourneyTierSummaryBadge({

    required  this.tierNumber,

    required  this.status,

    required  this.questionsCount,

    required  this.myAnsweredCount,

    required  this.partnerAnsweredCount,

    required  this.isRevealed,

     this.unlockedAt,

     this.completedAt,
  });

          // minimum: 1
          // maximum: 5
  @JsonKey(
    
    name: r'tierNumber',
    required: true,
    includeIfNull: false,
  )


  final int tierNumber;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: TierStatus.unknownDefaultOpenApi,
  )


  final TierStatus status;



          // minimum: 5
  @JsonKey(
    
    name: r'questionsCount',
    required: true,
    includeIfNull: false,
  )


  final int questionsCount;



  @JsonKey(
    
    name: r'myAnsweredCount',
    required: true,
    includeIfNull: false,
  )


  final int myAnsweredCount;



  @JsonKey(
    
    name: r'partnerAnsweredCount',
    required: true,
    includeIfNull: false,
  )


  final int partnerAnsweredCount;



  @JsonKey(
    
    name: r'isRevealed',
    required: true,
    includeIfNull: false,
  )


  final bool isRevealed;



  @JsonKey(
    
    name: r'unlockedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? unlockedAt;



  @JsonKey(
    
    name: r'completedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? completedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is JourneyTierSummaryBadge &&
      other.tierNumber == tierNumber &&
      other.status == status &&
      other.questionsCount == questionsCount &&
      other.myAnsweredCount == myAnsweredCount &&
      other.partnerAnsweredCount == partnerAnsweredCount &&
      other.isRevealed == isRevealed &&
      other.unlockedAt == unlockedAt &&
      other.completedAt == completedAt;

    @override
    int get hashCode =>
        tierNumber.hashCode +
        status.hashCode +
        questionsCount.hashCode +
        myAnsweredCount.hashCode +
        partnerAnsweredCount.hashCode +
        isRevealed.hashCode +
        (unlockedAt == null ? 0 : unlockedAt.hashCode) +
        (completedAt == null ? 0 : completedAt.hashCode);

  factory JourneyTierSummaryBadge.fromJson(Map<String, dynamic> json) => _$JourneyTierSummaryBadgeFromJson(json);

  Map<String, dynamic> toJson() => _$JourneyTierSummaryBadgeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


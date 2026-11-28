//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/revealed_question_answer_pair.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tier_revelation_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TierRevelationResponse {
  /// Returns a new [TierRevelationResponse] instance.
  TierRevelationResponse({

    required  this.journeyId,

    required  this.tierNumber,

    required  this.totalTiers,

    required  this.revealedAt,

    required  this.nextTierUnlocked,

     this.nextTierNumber,

    required  this.items,
  });

  @JsonKey(
    
    name: r'journeyId',
    required: true,
    includeIfNull: false,
  )


  final String journeyId;



  @JsonKey(
    
    name: r'tierNumber',
    required: true,
    includeIfNull: false,
  )


  final int tierNumber;



  @JsonKey(
    
    name: r'totalTiers',
    required: true,
    includeIfNull: false,
  )


  final int totalTiers;



  @JsonKey(
    
    name: r'revealedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime revealedAt;



  @JsonKey(
    
    name: r'nextTierUnlocked',
    required: true,
    includeIfNull: false,
  )


  final bool nextTierUnlocked;



  @JsonKey(
    
    name: r'nextTierNumber',
    required: false,
    includeIfNull: false,
  )


  final int? nextTierNumber;



  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<RevealedQuestionAnswerPair> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TierRevelationResponse &&
      other.journeyId == journeyId &&
      other.tierNumber == tierNumber &&
      other.totalTiers == totalTiers &&
      other.revealedAt == revealedAt &&
      other.nextTierUnlocked == nextTierUnlocked &&
      other.nextTierNumber == nextTierNumber &&
      other.items == items;

    @override
    int get hashCode =>
        journeyId.hashCode +
        tierNumber.hashCode +
        totalTiers.hashCode +
        revealedAt.hashCode +
        nextTierUnlocked.hashCode +
        (nextTierNumber == null ? 0 : nextTierNumber.hashCode) +
        items.hashCode;

  factory TierRevelationResponse.fromJson(Map<String, dynamic> json) => _$TierRevelationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TierRevelationResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


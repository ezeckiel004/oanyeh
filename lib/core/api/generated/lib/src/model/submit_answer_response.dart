//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/tier_status.dart';
import 'package:oanyeh_api/src/model/answer_public_view.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'submit_answer_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubmitAnswerResponse {
  /// Returns a new [SubmitAnswerResponse] instance.
  SubmitAnswerResponse({

    required  this.myAnswer,

    required  this.tierNumber,

    required  this.tierStatus,

    required  this.myAnsweredCount,

    required  this.totalQuestions,

    required  this.justRevealed,

    required  this.nextTierUnlocked,

     this.unlockedTierNumber,
  });

  @JsonKey(
    
    name: r'myAnswer',
    required: true,
    includeIfNull: false,
  )


  final AnswerPublicView myAnswer;



  @JsonKey(
    
    name: r'tierNumber',
    required: true,
    includeIfNull: false,
  )


  final int tierNumber;



  @JsonKey(
    
    name: r'tierStatus',
    required: true,
    includeIfNull: false,
  unknownEnumValue: TierStatus.unknownDefaultOpenApi,
  )


  final TierStatus tierStatus;



  @JsonKey(
    
    name: r'myAnsweredCount',
    required: true,
    includeIfNull: false,
  )


  final int myAnsweredCount;



          // minimum: 5
  @JsonKey(
    
    name: r'totalQuestions',
    required: true,
    includeIfNull: false,
  )


  final int totalQuestions;



  @JsonKey(
    
    name: r'justRevealed',
    required: true,
    includeIfNull: false,
  )


  final bool justRevealed;



  @JsonKey(
    
    name: r'nextTierUnlocked',
    required: true,
    includeIfNull: false,
  )


  final bool nextTierUnlocked;



  @JsonKey(
    
    name: r'unlockedTierNumber',
    required: false,
    includeIfNull: false,
  )


  final int? unlockedTierNumber;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SubmitAnswerResponse &&
      other.myAnswer == myAnswer &&
      other.tierNumber == tierNumber &&
      other.tierStatus == tierStatus &&
      other.myAnsweredCount == myAnsweredCount &&
      other.totalQuestions == totalQuestions &&
      other.justRevealed == justRevealed &&
      other.nextTierUnlocked == nextTierUnlocked &&
      other.unlockedTierNumber == unlockedTierNumber;

    @override
    int get hashCode =>
        myAnswer.hashCode +
        tierNumber.hashCode +
        tierStatus.hashCode +
        myAnsweredCount.hashCode +
        totalQuestions.hashCode +
        justRevealed.hashCode +
        nextTierUnlocked.hashCode +
        (unlockedTierNumber == null ? 0 : unlockedTierNumber.hashCode);

  factory SubmitAnswerResponse.fromJson(Map<String, dynamic> json) => _$SubmitAnswerResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SubmitAnswerResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


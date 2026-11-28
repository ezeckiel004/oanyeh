//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/tier_status.dart';
import 'package:oanyeh_api/src/model/tier_question_view.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tier_detail_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TierDetailResponse {
  /// Returns a new [TierDetailResponse] instance.
  TierDetailResponse({

    required  this.journeyId,

    required  this.tierNumber,

    required  this.totalTiers,

    required  this.status,

    required  this.isRevealed,

    required  this.myAnsweredCount,

    required  this.partnerAnsweredCount,

    required  this.totalQuestions,

    required  this.summaryAvailable,

    required  this.questions,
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
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: TierStatus.unknownDefaultOpenApi,
  )


  final TierStatus status;



  @JsonKey(
    
    name: r'isRevealed',
    required: true,
    includeIfNull: false,
  )


  final bool isRevealed;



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



          // minimum: 5
  @JsonKey(
    
    name: r'totalQuestions',
    required: true,
    includeIfNull: false,
  )


  final int totalQuestions;



  @JsonKey(
    
    name: r'summaryAvailable',
    required: true,
    includeIfNull: false,
  )


  final bool summaryAvailable;



  @JsonKey(
    
    name: r'questions',
    required: true,
    includeIfNull: false,
  )


  final List<TierQuestionView> questions;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TierDetailResponse &&
      other.journeyId == journeyId &&
      other.tierNumber == tierNumber &&
      other.totalTiers == totalTiers &&
      other.status == status &&
      other.isRevealed == isRevealed &&
      other.myAnsweredCount == myAnsweredCount &&
      other.partnerAnsweredCount == partnerAnsweredCount &&
      other.totalQuestions == totalQuestions &&
      other.summaryAvailable == summaryAvailable &&
      other.questions == questions;

    @override
    int get hashCode =>
        journeyId.hashCode +
        tierNumber.hashCode +
        totalTiers.hashCode +
        status.hashCode +
        isRevealed.hashCode +
        myAnsweredCount.hashCode +
        partnerAnsweredCount.hashCode +
        totalQuestions.hashCode +
        summaryAvailable.hashCode +
        questions.hashCode;

  factory TierDetailResponse.fromJson(Map<String, dynamic> json) => _$TierDetailResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TierDetailResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/question_option_view.dart';
import 'package:oanyeh_api/src/model/question_category.dart';
import 'package:oanyeh_api/src/model/question_type.dart';
import 'package:oanyeh_api/src/model/answer_public_view.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tier_question_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TierQuestionView {
  /// Returns a new [TierQuestionView] instance.
  TierQuestionView({

    required  this.journeyQuestionId,

    required  this.orderIndex,

    required  this.category,

    required  this.questionType,

    required  this.promptText,

     this.helperText,

    required  this.options,

     this.myAnswer,

    required  this.partnerHasAnswered,
  });

  @JsonKey(
    
    name: r'journeyQuestionId',
    required: true,
    includeIfNull: false,
  )


  final String journeyQuestionId;



  @JsonKey(
    
    name: r'orderIndex',
    required: true,
    includeIfNull: false,
  )


  final int orderIndex;



  @JsonKey(
    
    name: r'category',
    required: true,
    includeIfNull: false,
  unknownEnumValue: QuestionCategory.unknownDefaultOpenApi,
  )


  final QuestionCategory category;



  @JsonKey(
    
    name: r'questionType',
    required: true,
    includeIfNull: false,
  unknownEnumValue: QuestionType.unknownDefaultOpenApi,
  )


  final QuestionType questionType;



  @JsonKey(
    
    name: r'promptText',
    required: true,
    includeIfNull: false,
  )


  final String promptText;



  @JsonKey(
    
    name: r'helperText',
    required: false,
    includeIfNull: false,
  )


  final String? helperText;



  @JsonKey(
    
    name: r'options',
    required: true,
    includeIfNull: false,
  )


  final List<QuestionOptionView> options;



  @JsonKey(
    
    name: r'myAnswer',
    required: false,
    includeIfNull: false,
  )


  final AnswerPublicView? myAnswer;



  @JsonKey(
    
    name: r'partnerHasAnswered',
    required: true,
    includeIfNull: false,
  )


  final bool partnerHasAnswered;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TierQuestionView &&
      other.journeyQuestionId == journeyQuestionId &&
      other.orderIndex == orderIndex &&
      other.category == category &&
      other.questionType == questionType &&
      other.promptText == promptText &&
      other.helperText == helperText &&
      other.options == options &&
      other.myAnswer == myAnswer &&
      other.partnerHasAnswered == partnerHasAnswered;

    @override
    int get hashCode =>
        journeyQuestionId.hashCode +
        orderIndex.hashCode +
        category.hashCode +
        questionType.hashCode +
        promptText.hashCode +
        (helperText == null ? 0 : helperText.hashCode) +
        options.hashCode +
        myAnswer.hashCode +
        partnerHasAnswered.hashCode;

  factory TierQuestionView.fromJson(Map<String, dynamic> json) => _$TierQuestionViewFromJson(json);

  Map<String, dynamic> toJson() => _$TierQuestionViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


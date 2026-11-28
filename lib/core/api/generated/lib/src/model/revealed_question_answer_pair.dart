//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/question_category.dart';
import 'package:oanyeh_api/src/model/answer_public_view.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'revealed_question_answer_pair.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RevealedQuestionAnswerPair {
  /// Returns a new [RevealedQuestionAnswerPair] instance.
  RevealedQuestionAnswerPair({

    required  this.journeyQuestionId,

    required  this.orderIndex,

    required  this.category,

    required  this.promptText,

    required  this.myAnswer,

    required  this.partnerAnswer,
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
    
    name: r'promptText',
    required: true,
    includeIfNull: false,
  )


  final String promptText;



  @JsonKey(
    
    name: r'myAnswer',
    required: true,
    includeIfNull: false,
  )


  final AnswerPublicView myAnswer;



  @JsonKey(
    
    name: r'partnerAnswer',
    required: true,
    includeIfNull: false,
  )


  final AnswerPublicView partnerAnswer;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RevealedQuestionAnswerPair &&
      other.journeyQuestionId == journeyQuestionId &&
      other.orderIndex == orderIndex &&
      other.category == category &&
      other.promptText == promptText &&
      other.myAnswer == myAnswer &&
      other.partnerAnswer == partnerAnswer;

    @override
    int get hashCode =>
        journeyQuestionId.hashCode +
        orderIndex.hashCode +
        category.hashCode +
        promptText.hashCode +
        myAnswer.hashCode +
        partnerAnswer.hashCode;

  factory RevealedQuestionAnswerPair.fromJson(Map<String, dynamic> json) => _$RevealedQuestionAnswerPairFromJson(json);

  Map<String, dynamic> toJson() => _$RevealedQuestionAnswerPairToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


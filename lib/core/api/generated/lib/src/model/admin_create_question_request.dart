//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/admin_question_variant_input.dart';
import 'package:oanyeh_api/src/model/question_category.dart';
import 'package:oanyeh_api/src/model/question_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_create_question_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminCreateQuestionRequest {
  /// Returns a new [AdminCreateQuestionRequest] instance.
  AdminCreateQuestionRequest({

    required  this.code,

    required  this.tierNumber,

    required  this.category,

    required  this.questionType,

    required  this.withFaith,

    required  this.withoutFaith,
  });

  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;



          // minimum: 1
          // maximum: 5
  @JsonKey(
    
    name: r'tierNumber',
    required: true,
    includeIfNull: false,
  )


  final int tierNumber;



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
    
    name: r'withFaith',
    required: true,
    includeIfNull: false,
  )


  final AdminQuestionVariantInput withFaith;



  @JsonKey(
    
    name: r'withoutFaith',
    required: true,
    includeIfNull: false,
  )


  final AdminQuestionVariantInput withoutFaith;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminCreateQuestionRequest &&
      other.code == code &&
      other.tierNumber == tierNumber &&
      other.category == category &&
      other.questionType == questionType &&
      other.withFaith == withFaith &&
      other.withoutFaith == withoutFaith;

    @override
    int get hashCode =>
        code.hashCode +
        tierNumber.hashCode +
        category.hashCode +
        questionType.hashCode +
        withFaith.hashCode +
        withoutFaith.hashCode;

  factory AdminCreateQuestionRequest.fromJson(Map<String, dynamic> json) => _$AdminCreateQuestionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AdminCreateQuestionRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


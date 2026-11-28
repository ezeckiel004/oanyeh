//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/admin_question_variant_input.dart';
import 'package:oanyeh_api/src/model/question_category.dart';
import 'package:oanyeh_api/src/model/question_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_update_question_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUpdateQuestionRequest {
  /// Returns a new [AdminUpdateQuestionRequest] instance.
  AdminUpdateQuestionRequest({

     this.tierNumber,

     this.category,

     this.questionType,

     this.withFaith,

     this.withoutFaith,
  });

          // minimum: 1
          // maximum: 5
  @JsonKey(
    
    name: r'tierNumber',
    required: false,
    includeIfNull: false,
  )


  final int? tierNumber;



  @JsonKey(
    
    name: r'category',
    required: false,
    includeIfNull: false,
  unknownEnumValue: QuestionCategory.unknownDefaultOpenApi,
  )


  final QuestionCategory? category;



  @JsonKey(
    
    name: r'questionType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: QuestionType.unknownDefaultOpenApi,
  )


  final QuestionType? questionType;



  @JsonKey(
    
    name: r'withFaith',
    required: false,
    includeIfNull: false,
  )


  final AdminQuestionVariantInput? withFaith;



  @JsonKey(
    
    name: r'withoutFaith',
    required: false,
    includeIfNull: false,
  )


  final AdminQuestionVariantInput? withoutFaith;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUpdateQuestionRequest &&
      other.tierNumber == tierNumber &&
      other.category == category &&
      other.questionType == questionType &&
      other.withFaith == withFaith &&
      other.withoutFaith == withoutFaith;

    @override
    int get hashCode =>
        tierNumber.hashCode +
        category.hashCode +
        questionType.hashCode +
        withFaith.hashCode +
        withoutFaith.hashCode;

  factory AdminUpdateQuestionRequest.fromJson(Map<String, dynamic> json) => _$AdminUpdateQuestionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUpdateQuestionRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/admin_question_variant_input.dart';
import 'package:oanyeh_api/src/model/question_category.dart';
import 'package:oanyeh_api/src/model/question_status.dart';
import 'package:oanyeh_api/src/model/question_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_question_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminQuestionView {
  /// Returns a new [AdminQuestionView] instance.
  AdminQuestionView({

    required  this.id,

    required  this.code,

    required  this.tierNumber,

    required  this.category,

    required  this.questionType,

    required  this.status,

    required  this.withFaith,

    required  this.withoutFaith,

    required  this.updatedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;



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
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: QuestionStatus.unknownDefaultOpenApi,
  )


  final QuestionStatus status;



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



  @JsonKey(
    
    name: r'updatedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminQuestionView &&
      other.id == id &&
      other.code == code &&
      other.tierNumber == tierNumber &&
      other.category == category &&
      other.questionType == questionType &&
      other.status == status &&
      other.withFaith == withFaith &&
      other.withoutFaith == withoutFaith &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        id.hashCode +
        code.hashCode +
        tierNumber.hashCode +
        category.hashCode +
        questionType.hashCode +
        status.hashCode +
        withFaith.hashCode +
        withoutFaith.hashCode +
        updatedAt.hashCode;

  factory AdminQuestionView.fromJson(Map<String, dynamic> json) => _$AdminQuestionViewFromJson(json);

  Map<String, dynamic> toJson() => _$AdminQuestionViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_update_question_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUpdateQuestionRequestCWProxy {
  AdminUpdateQuestionRequest tierNumber(int? tierNumber);

  AdminUpdateQuestionRequest category(QuestionCategory? category);

  AdminUpdateQuestionRequest questionType(QuestionType? questionType);

  AdminUpdateQuestionRequest withFaith(AdminQuestionVariantInput? withFaith);

  AdminUpdateQuestionRequest withoutFaith(
    AdminQuestionVariantInput? withoutFaith,
  );

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminUpdateQuestionRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminUpdateQuestionRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminUpdateQuestionRequest call({
    int? tierNumber,
    QuestionCategory? category,
    QuestionType? questionType,
    AdminQuestionVariantInput? withFaith,
    AdminQuestionVariantInput? withoutFaith,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminUpdateQuestionRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminUpdateQuestionRequest.copyWith.fieldName(...)`
class _$AdminUpdateQuestionRequestCWProxyImpl
    implements _$AdminUpdateQuestionRequestCWProxy {
  const _$AdminUpdateQuestionRequestCWProxyImpl(this._value);

  final AdminUpdateQuestionRequest _value;

  @override
  AdminUpdateQuestionRequest tierNumber(int? tierNumber) =>
      this(tierNumber: tierNumber);

  @override
  AdminUpdateQuestionRequest category(QuestionCategory? category) =>
      this(category: category);

  @override
  AdminUpdateQuestionRequest questionType(QuestionType? questionType) =>
      this(questionType: questionType);

  @override
  AdminUpdateQuestionRequest withFaith(AdminQuestionVariantInput? withFaith) =>
      this(withFaith: withFaith);

  @override
  AdminUpdateQuestionRequest withoutFaith(
    AdminQuestionVariantInput? withoutFaith,
  ) => this(withoutFaith: withoutFaith);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminUpdateQuestionRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminUpdateQuestionRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminUpdateQuestionRequest call({
    Object? tierNumber = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? questionType = const $CopyWithPlaceholder(),
    Object? withFaith = const $CopyWithPlaceholder(),
    Object? withoutFaith = const $CopyWithPlaceholder(),
  }) {
    return AdminUpdateQuestionRequest(
      tierNumber: tierNumber == const $CopyWithPlaceholder()
          ? _value.tierNumber
          // ignore: cast_nullable_to_non_nullable
          : tierNumber as int?,
      category: category == const $CopyWithPlaceholder()
          ? _value.category
          // ignore: cast_nullable_to_non_nullable
          : category as QuestionCategory?,
      questionType: questionType == const $CopyWithPlaceholder()
          ? _value.questionType
          // ignore: cast_nullable_to_non_nullable
          : questionType as QuestionType?,
      withFaith: withFaith == const $CopyWithPlaceholder()
          ? _value.withFaith
          // ignore: cast_nullable_to_non_nullable
          : withFaith as AdminQuestionVariantInput?,
      withoutFaith: withoutFaith == const $CopyWithPlaceholder()
          ? _value.withoutFaith
          // ignore: cast_nullable_to_non_nullable
          : withoutFaith as AdminQuestionVariantInput?,
    );
  }
}

extension $AdminUpdateQuestionRequestCopyWith on AdminUpdateQuestionRequest {
  /// Returns a callable class that can be used as follows: `instanceOfAdminUpdateQuestionRequest.copyWith(...)` or like so:`instanceOfAdminUpdateQuestionRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUpdateQuestionRequestCWProxy get copyWith =>
      _$AdminUpdateQuestionRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUpdateQuestionRequest _$AdminUpdateQuestionRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminUpdateQuestionRequest', json, ($checkedConvert) {
  final val = AdminUpdateQuestionRequest(
    tierNumber: $checkedConvert('tierNumber', (v) => (v as num?)?.toInt()),
    category: $checkedConvert(
      'category',
      (v) => $enumDecodeNullable(
        _$QuestionCategoryEnumMap,
        v,
        unknownValue: QuestionCategory.unknownDefaultOpenApi,
      ),
    ),
    questionType: $checkedConvert(
      'questionType',
      (v) => $enumDecodeNullable(
        _$QuestionTypeEnumMap,
        v,
        unknownValue: QuestionType.unknownDefaultOpenApi,
      ),
    ),
    withFaith: $checkedConvert(
      'withFaith',
      (v) => v == null
          ? null
          : AdminQuestionVariantInput.fromJson(v as Map<String, dynamic>),
    ),
    withoutFaith: $checkedConvert(
      'withoutFaith',
      (v) => v == null
          ? null
          : AdminQuestionVariantInput.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$AdminUpdateQuestionRequestToJson(
  AdminUpdateQuestionRequest instance,
) => <String, dynamic>{
  'tierNumber': ?instance.tierNumber,
  'category': ?_$QuestionCategoryEnumMap[instance.category],
  'questionType': ?_$QuestionTypeEnumMap[instance.questionType],
  'withFaith': ?instance.withFaith?.toJson(),
  'withoutFaith': ?instance.withoutFaith?.toJson(),
};

const _$QuestionCategoryEnumMap = {
  QuestionCategory.DAILY_LIFE: 'DAILY_LIFE',
  QuestionCategory.VALUES: 'VALUES',
  QuestionCategory.COMMUNICATION: 'COMMUNICATION',
  QuestionCategory.RELATIONSHIP_VISION: 'RELATIONSHIP_VISION',
  QuestionCategory.FAITH_AND_MEANING: 'FAITH_AND_MEANING',
  QuestionCategory.FUTURE_PLANS: 'FUTURE_PLANS',
  QuestionCategory.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$QuestionTypeEnumMap = {
  QuestionType.CHOICE_WITH_NOTE: 'CHOICE_WITH_NOTE',
  QuestionType.SINGLE_CHOICE: 'SINGLE_CHOICE',
  QuestionType.OPEN_TEXT: 'OPEN_TEXT',
  QuestionType.unknownDefaultOpenApi: 'unknown_default_open_api',
};

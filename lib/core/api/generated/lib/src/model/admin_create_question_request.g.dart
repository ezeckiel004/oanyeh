// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_create_question_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminCreateQuestionRequestCWProxy {
  AdminCreateQuestionRequest code(String code);

  AdminCreateQuestionRequest tierNumber(int tierNumber);

  AdminCreateQuestionRequest category(QuestionCategory category);

  AdminCreateQuestionRequest questionType(QuestionType questionType);

  AdminCreateQuestionRequest withFaith(AdminQuestionVariantInput withFaith);

  AdminCreateQuestionRequest withoutFaith(
    AdminQuestionVariantInput withoutFaith,
  );

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminCreateQuestionRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminCreateQuestionRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminCreateQuestionRequest call({
    String code,
    int tierNumber,
    QuestionCategory category,
    QuestionType questionType,
    AdminQuestionVariantInput withFaith,
    AdminQuestionVariantInput withoutFaith,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminCreateQuestionRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminCreateQuestionRequest.copyWith.fieldName(...)`
class _$AdminCreateQuestionRequestCWProxyImpl
    implements _$AdminCreateQuestionRequestCWProxy {
  const _$AdminCreateQuestionRequestCWProxyImpl(this._value);

  final AdminCreateQuestionRequest _value;

  @override
  AdminCreateQuestionRequest code(String code) => this(code: code);

  @override
  AdminCreateQuestionRequest tierNumber(int tierNumber) =>
      this(tierNumber: tierNumber);

  @override
  AdminCreateQuestionRequest category(QuestionCategory category) =>
      this(category: category);

  @override
  AdminCreateQuestionRequest questionType(QuestionType questionType) =>
      this(questionType: questionType);

  @override
  AdminCreateQuestionRequest withFaith(AdminQuestionVariantInput withFaith) =>
      this(withFaith: withFaith);

  @override
  AdminCreateQuestionRequest withoutFaith(
    AdminQuestionVariantInput withoutFaith,
  ) => this(withoutFaith: withoutFaith);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminCreateQuestionRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminCreateQuestionRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminCreateQuestionRequest call({
    Object? code = const $CopyWithPlaceholder(),
    Object? tierNumber = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? questionType = const $CopyWithPlaceholder(),
    Object? withFaith = const $CopyWithPlaceholder(),
    Object? withoutFaith = const $CopyWithPlaceholder(),
  }) {
    return AdminCreateQuestionRequest(
      code: code == const $CopyWithPlaceholder()
          ? _value.code
          // ignore: cast_nullable_to_non_nullable
          : code as String,
      tierNumber: tierNumber == const $CopyWithPlaceholder()
          ? _value.tierNumber
          // ignore: cast_nullable_to_non_nullable
          : tierNumber as int,
      category: category == const $CopyWithPlaceholder()
          ? _value.category
          // ignore: cast_nullable_to_non_nullable
          : category as QuestionCategory,
      questionType: questionType == const $CopyWithPlaceholder()
          ? _value.questionType
          // ignore: cast_nullable_to_non_nullable
          : questionType as QuestionType,
      withFaith: withFaith == const $CopyWithPlaceholder()
          ? _value.withFaith
          // ignore: cast_nullable_to_non_nullable
          : withFaith as AdminQuestionVariantInput,
      withoutFaith: withoutFaith == const $CopyWithPlaceholder()
          ? _value.withoutFaith
          // ignore: cast_nullable_to_non_nullable
          : withoutFaith as AdminQuestionVariantInput,
    );
  }
}

extension $AdminCreateQuestionRequestCopyWith on AdminCreateQuestionRequest {
  /// Returns a callable class that can be used as follows: `instanceOfAdminCreateQuestionRequest.copyWith(...)` or like so:`instanceOfAdminCreateQuestionRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminCreateQuestionRequestCWProxy get copyWith =>
      _$AdminCreateQuestionRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminCreateQuestionRequest _$AdminCreateQuestionRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminCreateQuestionRequest', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'code',
      'tierNumber',
      'category',
      'questionType',
      'withFaith',
      'withoutFaith',
    ],
  );
  final val = AdminCreateQuestionRequest(
    code: $checkedConvert('code', (v) => v as String),
    tierNumber: $checkedConvert('tierNumber', (v) => (v as num).toInt()),
    category: $checkedConvert(
      'category',
      (v) => $enumDecode(
        _$QuestionCategoryEnumMap,
        v,
        unknownValue: QuestionCategory.unknownDefaultOpenApi,
      ),
    ),
    questionType: $checkedConvert(
      'questionType',
      (v) => $enumDecode(
        _$QuestionTypeEnumMap,
        v,
        unknownValue: QuestionType.unknownDefaultOpenApi,
      ),
    ),
    withFaith: $checkedConvert(
      'withFaith',
      (v) => AdminQuestionVariantInput.fromJson(v as Map<String, dynamic>),
    ),
    withoutFaith: $checkedConvert(
      'withoutFaith',
      (v) => AdminQuestionVariantInput.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$AdminCreateQuestionRequestToJson(
  AdminCreateQuestionRequest instance,
) => <String, dynamic>{
  'code': instance.code,
  'tierNumber': instance.tierNumber,
  'category': _$QuestionCategoryEnumMap[instance.category]!,
  'questionType': _$QuestionTypeEnumMap[instance.questionType]!,
  'withFaith': instance.withFaith.toJson(),
  'withoutFaith': instance.withoutFaith.toJson(),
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

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_question_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminQuestionViewCWProxy {
  AdminQuestionView id(String id);

  AdminQuestionView code(String code);

  AdminQuestionView tierNumber(int tierNumber);

  AdminQuestionView category(QuestionCategory category);

  AdminQuestionView questionType(QuestionType questionType);

  AdminQuestionView status(QuestionStatus status);

  AdminQuestionView withFaith(AdminQuestionVariantInput withFaith);

  AdminQuestionView withoutFaith(AdminQuestionVariantInput withoutFaith);

  AdminQuestionView updatedAt(DateTime updatedAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminQuestionView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminQuestionView(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminQuestionView call({
    String id,
    String code,
    int tierNumber,
    QuestionCategory category,
    QuestionType questionType,
    QuestionStatus status,
    AdminQuestionVariantInput withFaith,
    AdminQuestionVariantInput withoutFaith,
    DateTime updatedAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminQuestionView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminQuestionView.copyWith.fieldName(...)`
class _$AdminQuestionViewCWProxyImpl implements _$AdminQuestionViewCWProxy {
  const _$AdminQuestionViewCWProxyImpl(this._value);

  final AdminQuestionView _value;

  @override
  AdminQuestionView id(String id) => this(id: id);

  @override
  AdminQuestionView code(String code) => this(code: code);

  @override
  AdminQuestionView tierNumber(int tierNumber) => this(tierNumber: tierNumber);

  @override
  AdminQuestionView category(QuestionCategory category) =>
      this(category: category);

  @override
  AdminQuestionView questionType(QuestionType questionType) =>
      this(questionType: questionType);

  @override
  AdminQuestionView status(QuestionStatus status) => this(status: status);

  @override
  AdminQuestionView withFaith(AdminQuestionVariantInput withFaith) =>
      this(withFaith: withFaith);

  @override
  AdminQuestionView withoutFaith(AdminQuestionVariantInput withoutFaith) =>
      this(withoutFaith: withoutFaith);

  @override
  AdminQuestionView updatedAt(DateTime updatedAt) => this(updatedAt: updatedAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminQuestionView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminQuestionView(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminQuestionView call({
    Object? id = const $CopyWithPlaceholder(),
    Object? code = const $CopyWithPlaceholder(),
    Object? tierNumber = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? questionType = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? withFaith = const $CopyWithPlaceholder(),
    Object? withoutFaith = const $CopyWithPlaceholder(),
    Object? updatedAt = const $CopyWithPlaceholder(),
  }) {
    return AdminQuestionView(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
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
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as QuestionStatus,
      withFaith: withFaith == const $CopyWithPlaceholder()
          ? _value.withFaith
          // ignore: cast_nullable_to_non_nullable
          : withFaith as AdminQuestionVariantInput,
      withoutFaith: withoutFaith == const $CopyWithPlaceholder()
          ? _value.withoutFaith
          // ignore: cast_nullable_to_non_nullable
          : withoutFaith as AdminQuestionVariantInput,
      updatedAt: updatedAt == const $CopyWithPlaceholder()
          ? _value.updatedAt
          // ignore: cast_nullable_to_non_nullable
          : updatedAt as DateTime,
    );
  }
}

extension $AdminQuestionViewCopyWith on AdminQuestionView {
  /// Returns a callable class that can be used as follows: `instanceOfAdminQuestionView.copyWith(...)` or like so:`instanceOfAdminQuestionView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminQuestionViewCWProxy get copyWith =>
      _$AdminQuestionViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminQuestionView _$AdminQuestionViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminQuestionView', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'id',
          'code',
          'tierNumber',
          'category',
          'questionType',
          'status',
          'withFaith',
          'withoutFaith',
          'updatedAt',
        ],
      );
      final val = AdminQuestionView(
        id: $checkedConvert('id', (v) => v as String),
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
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(
            _$QuestionStatusEnumMap,
            v,
            unknownValue: QuestionStatus.unknownDefaultOpenApi,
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
        updatedAt: $checkedConvert(
          'updatedAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminQuestionViewToJson(AdminQuestionView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'tierNumber': instance.tierNumber,
      'category': _$QuestionCategoryEnumMap[instance.category]!,
      'questionType': _$QuestionTypeEnumMap[instance.questionType]!,
      'status': _$QuestionStatusEnumMap[instance.status]!,
      'withFaith': instance.withFaith.toJson(),
      'withoutFaith': instance.withoutFaith.toJson(),
      'updatedAt': instance.updatedAt.toIso8601String(),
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

const _$QuestionStatusEnumMap = {
  QuestionStatus.DRAFT: 'DRAFT',
  QuestionStatus.PUBLISHED: 'PUBLISHED',
  QuestionStatus.ARCHIVED: 'ARCHIVED',
  QuestionStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

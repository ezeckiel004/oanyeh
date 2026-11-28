// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tier_question_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TierQuestionViewCWProxy {
  TierQuestionView journeyQuestionId(String journeyQuestionId);

  TierQuestionView orderIndex(int orderIndex);

  TierQuestionView category(QuestionCategory category);

  TierQuestionView questionType(QuestionType questionType);

  TierQuestionView promptText(String promptText);

  TierQuestionView helperText(String? helperText);

  TierQuestionView options(List<QuestionOptionView> options);

  TierQuestionView myAnswer(AnswerPublicView? myAnswer);

  TierQuestionView partnerHasAnswered(bool partnerHasAnswered);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TierQuestionView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TierQuestionView(...).copyWith(id: 12, name: "My name")
  /// ````
  TierQuestionView call({
    String journeyQuestionId,
    int orderIndex,
    QuestionCategory category,
    QuestionType questionType,
    String promptText,
    String? helperText,
    List<QuestionOptionView> options,
    AnswerPublicView? myAnswer,
    bool partnerHasAnswered,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfTierQuestionView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfTierQuestionView.copyWith.fieldName(...)`
class _$TierQuestionViewCWProxyImpl implements _$TierQuestionViewCWProxy {
  const _$TierQuestionViewCWProxyImpl(this._value);

  final TierQuestionView _value;

  @override
  TierQuestionView journeyQuestionId(String journeyQuestionId) =>
      this(journeyQuestionId: journeyQuestionId);

  @override
  TierQuestionView orderIndex(int orderIndex) => this(orderIndex: orderIndex);

  @override
  TierQuestionView category(QuestionCategory category) =>
      this(category: category);

  @override
  TierQuestionView questionType(QuestionType questionType) =>
      this(questionType: questionType);

  @override
  TierQuestionView promptText(String promptText) =>
      this(promptText: promptText);

  @override
  TierQuestionView helperText(String? helperText) =>
      this(helperText: helperText);

  @override
  TierQuestionView options(List<QuestionOptionView> options) =>
      this(options: options);

  @override
  TierQuestionView myAnswer(AnswerPublicView? myAnswer) =>
      this(myAnswer: myAnswer);

  @override
  TierQuestionView partnerHasAnswered(bool partnerHasAnswered) =>
      this(partnerHasAnswered: partnerHasAnswered);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TierQuestionView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TierQuestionView(...).copyWith(id: 12, name: "My name")
  /// ````
  TierQuestionView call({
    Object? journeyQuestionId = const $CopyWithPlaceholder(),
    Object? orderIndex = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? questionType = const $CopyWithPlaceholder(),
    Object? promptText = const $CopyWithPlaceholder(),
    Object? helperText = const $CopyWithPlaceholder(),
    Object? options = const $CopyWithPlaceholder(),
    Object? myAnswer = const $CopyWithPlaceholder(),
    Object? partnerHasAnswered = const $CopyWithPlaceholder(),
  }) {
    return TierQuestionView(
      journeyQuestionId: journeyQuestionId == const $CopyWithPlaceholder()
          ? _value.journeyQuestionId
          // ignore: cast_nullable_to_non_nullable
          : journeyQuestionId as String,
      orderIndex: orderIndex == const $CopyWithPlaceholder()
          ? _value.orderIndex
          // ignore: cast_nullable_to_non_nullable
          : orderIndex as int,
      category: category == const $CopyWithPlaceholder()
          ? _value.category
          // ignore: cast_nullable_to_non_nullable
          : category as QuestionCategory,
      questionType: questionType == const $CopyWithPlaceholder()
          ? _value.questionType
          // ignore: cast_nullable_to_non_nullable
          : questionType as QuestionType,
      promptText: promptText == const $CopyWithPlaceholder()
          ? _value.promptText
          // ignore: cast_nullable_to_non_nullable
          : promptText as String,
      helperText: helperText == const $CopyWithPlaceholder()
          ? _value.helperText
          // ignore: cast_nullable_to_non_nullable
          : helperText as String?,
      options: options == const $CopyWithPlaceholder()
          ? _value.options
          // ignore: cast_nullable_to_non_nullable
          : options as List<QuestionOptionView>,
      myAnswer: myAnswer == const $CopyWithPlaceholder()
          ? _value.myAnswer
          // ignore: cast_nullable_to_non_nullable
          : myAnswer as AnswerPublicView?,
      partnerHasAnswered: partnerHasAnswered == const $CopyWithPlaceholder()
          ? _value.partnerHasAnswered
          // ignore: cast_nullable_to_non_nullable
          : partnerHasAnswered as bool,
    );
  }
}

extension $TierQuestionViewCopyWith on TierQuestionView {
  /// Returns a callable class that can be used as follows: `instanceOfTierQuestionView.copyWith(...)` or like so:`instanceOfTierQuestionView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TierQuestionViewCWProxy get copyWith => _$TierQuestionViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TierQuestionView _$TierQuestionViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('TierQuestionView', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'journeyQuestionId',
      'orderIndex',
      'category',
      'questionType',
      'promptText',
      'options',
      'partnerHasAnswered',
    ],
  );
  final val = TierQuestionView(
    journeyQuestionId: $checkedConvert('journeyQuestionId', (v) => v as String),
    orderIndex: $checkedConvert('orderIndex', (v) => (v as num).toInt()),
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
    promptText: $checkedConvert('promptText', (v) => v as String),
    helperText: $checkedConvert('helperText', (v) => v as String?),
    options: $checkedConvert(
      'options',
      (v) => (v as List<dynamic>)
          .map((e) => QuestionOptionView.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    myAnswer: $checkedConvert(
      'myAnswer',
      (v) => v == null
          ? null
          : AnswerPublicView.fromJson(v as Map<String, dynamic>),
    ),
    partnerHasAnswered: $checkedConvert('partnerHasAnswered', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$TierQuestionViewToJson(TierQuestionView instance) =>
    <String, dynamic>{
      'journeyQuestionId': instance.journeyQuestionId,
      'orderIndex': instance.orderIndex,
      'category': _$QuestionCategoryEnumMap[instance.category]!,
      'questionType': _$QuestionTypeEnumMap[instance.questionType]!,
      'promptText': instance.promptText,
      'helperText': ?instance.helperText,
      'options': instance.options.map((e) => e.toJson()).toList(),
      'myAnswer': ?instance.myAnswer?.toJson(),
      'partnerHasAnswered': instance.partnerHasAnswered,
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

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revealed_question_answer_pair.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$RevealedQuestionAnswerPairCWProxy {
  RevealedQuestionAnswerPair journeyQuestionId(String journeyQuestionId);

  RevealedQuestionAnswerPair orderIndex(int orderIndex);

  RevealedQuestionAnswerPair category(QuestionCategory category);

  RevealedQuestionAnswerPair promptText(String promptText);

  RevealedQuestionAnswerPair myAnswer(AnswerPublicView myAnswer);

  RevealedQuestionAnswerPair partnerAnswer(AnswerPublicView partnerAnswer);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `RevealedQuestionAnswerPair(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// RevealedQuestionAnswerPair(...).copyWith(id: 12, name: "My name")
  /// ````
  RevealedQuestionAnswerPair call({
    String journeyQuestionId,
    int orderIndex,
    QuestionCategory category,
    String promptText,
    AnswerPublicView myAnswer,
    AnswerPublicView partnerAnswer,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfRevealedQuestionAnswerPair.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfRevealedQuestionAnswerPair.copyWith.fieldName(...)`
class _$RevealedQuestionAnswerPairCWProxyImpl
    implements _$RevealedQuestionAnswerPairCWProxy {
  const _$RevealedQuestionAnswerPairCWProxyImpl(this._value);

  final RevealedQuestionAnswerPair _value;

  @override
  RevealedQuestionAnswerPair journeyQuestionId(String journeyQuestionId) =>
      this(journeyQuestionId: journeyQuestionId);

  @override
  RevealedQuestionAnswerPair orderIndex(int orderIndex) =>
      this(orderIndex: orderIndex);

  @override
  RevealedQuestionAnswerPair category(QuestionCategory category) =>
      this(category: category);

  @override
  RevealedQuestionAnswerPair promptText(String promptText) =>
      this(promptText: promptText);

  @override
  RevealedQuestionAnswerPair myAnswer(AnswerPublicView myAnswer) =>
      this(myAnswer: myAnswer);

  @override
  RevealedQuestionAnswerPair partnerAnswer(AnswerPublicView partnerAnswer) =>
      this(partnerAnswer: partnerAnswer);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `RevealedQuestionAnswerPair(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// RevealedQuestionAnswerPair(...).copyWith(id: 12, name: "My name")
  /// ````
  RevealedQuestionAnswerPair call({
    Object? journeyQuestionId = const $CopyWithPlaceholder(),
    Object? orderIndex = const $CopyWithPlaceholder(),
    Object? category = const $CopyWithPlaceholder(),
    Object? promptText = const $CopyWithPlaceholder(),
    Object? myAnswer = const $CopyWithPlaceholder(),
    Object? partnerAnswer = const $CopyWithPlaceholder(),
  }) {
    return RevealedQuestionAnswerPair(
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
      promptText: promptText == const $CopyWithPlaceholder()
          ? _value.promptText
          // ignore: cast_nullable_to_non_nullable
          : promptText as String,
      myAnswer: myAnswer == const $CopyWithPlaceholder()
          ? _value.myAnswer
          // ignore: cast_nullable_to_non_nullable
          : myAnswer as AnswerPublicView,
      partnerAnswer: partnerAnswer == const $CopyWithPlaceholder()
          ? _value.partnerAnswer
          // ignore: cast_nullable_to_non_nullable
          : partnerAnswer as AnswerPublicView,
    );
  }
}

extension $RevealedQuestionAnswerPairCopyWith on RevealedQuestionAnswerPair {
  /// Returns a callable class that can be used as follows: `instanceOfRevealedQuestionAnswerPair.copyWith(...)` or like so:`instanceOfRevealedQuestionAnswerPair.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$RevealedQuestionAnswerPairCWProxy get copyWith =>
      _$RevealedQuestionAnswerPairCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RevealedQuestionAnswerPair _$RevealedQuestionAnswerPairFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RevealedQuestionAnswerPair', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'journeyQuestionId',
      'orderIndex',
      'category',
      'promptText',
      'myAnswer',
      'partnerAnswer',
    ],
  );
  final val = RevealedQuestionAnswerPair(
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
    promptText: $checkedConvert('promptText', (v) => v as String),
    myAnswer: $checkedConvert(
      'myAnswer',
      (v) => AnswerPublicView.fromJson(v as Map<String, dynamic>),
    ),
    partnerAnswer: $checkedConvert(
      'partnerAnswer',
      (v) => AnswerPublicView.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$RevealedQuestionAnswerPairToJson(
  RevealedQuestionAnswerPair instance,
) => <String, dynamic>{
  'journeyQuestionId': instance.journeyQuestionId,
  'orderIndex': instance.orderIndex,
  'category': _$QuestionCategoryEnumMap[instance.category]!,
  'promptText': instance.promptText,
  'myAnswer': instance.myAnswer.toJson(),
  'partnerAnswer': instance.partnerAnswer.toJson(),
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

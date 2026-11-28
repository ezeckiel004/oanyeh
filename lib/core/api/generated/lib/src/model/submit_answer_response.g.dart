// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_answer_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SubmitAnswerResponseCWProxy {
  SubmitAnswerResponse myAnswer(AnswerPublicView myAnswer);

  SubmitAnswerResponse tierNumber(int tierNumber);

  SubmitAnswerResponse tierStatus(TierStatus tierStatus);

  SubmitAnswerResponse myAnsweredCount(int myAnsweredCount);

  SubmitAnswerResponse totalQuestions(int totalQuestions);

  SubmitAnswerResponse justRevealed(bool justRevealed);

  SubmitAnswerResponse nextTierUnlocked(bool nextTierUnlocked);

  SubmitAnswerResponse unlockedTierNumber(int? unlockedTierNumber);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `SubmitAnswerResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// SubmitAnswerResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  SubmitAnswerResponse call({
    AnswerPublicView myAnswer,
    int tierNumber,
    TierStatus tierStatus,
    int myAnsweredCount,
    int totalQuestions,
    bool justRevealed,
    bool nextTierUnlocked,
    int? unlockedTierNumber,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfSubmitAnswerResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfSubmitAnswerResponse.copyWith.fieldName(...)`
class _$SubmitAnswerResponseCWProxyImpl
    implements _$SubmitAnswerResponseCWProxy {
  const _$SubmitAnswerResponseCWProxyImpl(this._value);

  final SubmitAnswerResponse _value;

  @override
  SubmitAnswerResponse myAnswer(AnswerPublicView myAnswer) =>
      this(myAnswer: myAnswer);

  @override
  SubmitAnswerResponse tierNumber(int tierNumber) =>
      this(tierNumber: tierNumber);

  @override
  SubmitAnswerResponse tierStatus(TierStatus tierStatus) =>
      this(tierStatus: tierStatus);

  @override
  SubmitAnswerResponse myAnsweredCount(int myAnsweredCount) =>
      this(myAnsweredCount: myAnsweredCount);

  @override
  SubmitAnswerResponse totalQuestions(int totalQuestions) =>
      this(totalQuestions: totalQuestions);

  @override
  SubmitAnswerResponse justRevealed(bool justRevealed) =>
      this(justRevealed: justRevealed);

  @override
  SubmitAnswerResponse nextTierUnlocked(bool nextTierUnlocked) =>
      this(nextTierUnlocked: nextTierUnlocked);

  @override
  SubmitAnswerResponse unlockedTierNumber(int? unlockedTierNumber) =>
      this(unlockedTierNumber: unlockedTierNumber);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `SubmitAnswerResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// SubmitAnswerResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  SubmitAnswerResponse call({
    Object? myAnswer = const $CopyWithPlaceholder(),
    Object? tierNumber = const $CopyWithPlaceholder(),
    Object? tierStatus = const $CopyWithPlaceholder(),
    Object? myAnsweredCount = const $CopyWithPlaceholder(),
    Object? totalQuestions = const $CopyWithPlaceholder(),
    Object? justRevealed = const $CopyWithPlaceholder(),
    Object? nextTierUnlocked = const $CopyWithPlaceholder(),
    Object? unlockedTierNumber = const $CopyWithPlaceholder(),
  }) {
    return SubmitAnswerResponse(
      myAnswer: myAnswer == const $CopyWithPlaceholder()
          ? _value.myAnswer
          // ignore: cast_nullable_to_non_nullable
          : myAnswer as AnswerPublicView,
      tierNumber: tierNumber == const $CopyWithPlaceholder()
          ? _value.tierNumber
          // ignore: cast_nullable_to_non_nullable
          : tierNumber as int,
      tierStatus: tierStatus == const $CopyWithPlaceholder()
          ? _value.tierStatus
          // ignore: cast_nullable_to_non_nullable
          : tierStatus as TierStatus,
      myAnsweredCount: myAnsweredCount == const $CopyWithPlaceholder()
          ? _value.myAnsweredCount
          // ignore: cast_nullable_to_non_nullable
          : myAnsweredCount as int,
      totalQuestions: totalQuestions == const $CopyWithPlaceholder()
          ? _value.totalQuestions
          // ignore: cast_nullable_to_non_nullable
          : totalQuestions as int,
      justRevealed: justRevealed == const $CopyWithPlaceholder()
          ? _value.justRevealed
          // ignore: cast_nullable_to_non_nullable
          : justRevealed as bool,
      nextTierUnlocked: nextTierUnlocked == const $CopyWithPlaceholder()
          ? _value.nextTierUnlocked
          // ignore: cast_nullable_to_non_nullable
          : nextTierUnlocked as bool,
      unlockedTierNumber: unlockedTierNumber == const $CopyWithPlaceholder()
          ? _value.unlockedTierNumber
          // ignore: cast_nullable_to_non_nullable
          : unlockedTierNumber as int?,
    );
  }
}

extension $SubmitAnswerResponseCopyWith on SubmitAnswerResponse {
  /// Returns a callable class that can be used as follows: `instanceOfSubmitAnswerResponse.copyWith(...)` or like so:`instanceOfSubmitAnswerResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SubmitAnswerResponseCWProxy get copyWith =>
      _$SubmitAnswerResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitAnswerResponse _$SubmitAnswerResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SubmitAnswerResponse', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'myAnswer',
      'tierNumber',
      'tierStatus',
      'myAnsweredCount',
      'totalQuestions',
      'justRevealed',
      'nextTierUnlocked',
    ],
  );
  final val = SubmitAnswerResponse(
    myAnswer: $checkedConvert(
      'myAnswer',
      (v) => AnswerPublicView.fromJson(v as Map<String, dynamic>),
    ),
    tierNumber: $checkedConvert('tierNumber', (v) => (v as num).toInt()),
    tierStatus: $checkedConvert(
      'tierStatus',
      (v) => $enumDecode(
        _$TierStatusEnumMap,
        v,
        unknownValue: TierStatus.unknownDefaultOpenApi,
      ),
    ),
    myAnsweredCount: $checkedConvert(
      'myAnsweredCount',
      (v) => (v as num).toInt(),
    ),
    totalQuestions: $checkedConvert(
      'totalQuestions',
      (v) => (v as num).toInt(),
    ),
    justRevealed: $checkedConvert('justRevealed', (v) => v as bool),
    nextTierUnlocked: $checkedConvert('nextTierUnlocked', (v) => v as bool),
    unlockedTierNumber: $checkedConvert(
      'unlockedTierNumber',
      (v) => (v as num?)?.toInt(),
    ),
  );
  return val;
});

Map<String, dynamic> _$SubmitAnswerResponseToJson(
  SubmitAnswerResponse instance,
) => <String, dynamic>{
  'myAnswer': instance.myAnswer.toJson(),
  'tierNumber': instance.tierNumber,
  'tierStatus': _$TierStatusEnumMap[instance.tierStatus]!,
  'myAnsweredCount': instance.myAnsweredCount,
  'totalQuestions': instance.totalQuestions,
  'justRevealed': instance.justRevealed,
  'nextTierUnlocked': instance.nextTierUnlocked,
  'unlockedTierNumber': ?instance.unlockedTierNumber,
};

const _$TierStatusEnumMap = {
  TierStatus.LOCKED: 'LOCKED',
  TierStatus.IN_PROGRESS: 'IN_PROGRESS',
  TierStatus.COMPLETED: 'COMPLETED',
  TierStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

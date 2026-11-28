// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tier_detail_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TierDetailResponseCWProxy {
  TierDetailResponse journeyId(String journeyId);

  TierDetailResponse tierNumber(int tierNumber);

  TierDetailResponse totalTiers(int totalTiers);

  TierDetailResponse status(TierStatus status);

  TierDetailResponse isRevealed(bool isRevealed);

  TierDetailResponse myAnsweredCount(int myAnsweredCount);

  TierDetailResponse partnerAnsweredCount(int partnerAnsweredCount);

  TierDetailResponse totalQuestions(int totalQuestions);

  TierDetailResponse summaryAvailable(bool summaryAvailable);

  TierDetailResponse questions(List<TierQuestionView> questions);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TierDetailResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TierDetailResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  TierDetailResponse call({
    String journeyId,
    int tierNumber,
    int totalTiers,
    TierStatus status,
    bool isRevealed,
    int myAnsweredCount,
    int partnerAnsweredCount,
    int totalQuestions,
    bool summaryAvailable,
    List<TierQuestionView> questions,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfTierDetailResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfTierDetailResponse.copyWith.fieldName(...)`
class _$TierDetailResponseCWProxyImpl implements _$TierDetailResponseCWProxy {
  const _$TierDetailResponseCWProxyImpl(this._value);

  final TierDetailResponse _value;

  @override
  TierDetailResponse journeyId(String journeyId) => this(journeyId: journeyId);

  @override
  TierDetailResponse tierNumber(int tierNumber) => this(tierNumber: tierNumber);

  @override
  TierDetailResponse totalTiers(int totalTiers) => this(totalTiers: totalTiers);

  @override
  TierDetailResponse status(TierStatus status) => this(status: status);

  @override
  TierDetailResponse isRevealed(bool isRevealed) =>
      this(isRevealed: isRevealed);

  @override
  TierDetailResponse myAnsweredCount(int myAnsweredCount) =>
      this(myAnsweredCount: myAnsweredCount);

  @override
  TierDetailResponse partnerAnsweredCount(int partnerAnsweredCount) =>
      this(partnerAnsweredCount: partnerAnsweredCount);

  @override
  TierDetailResponse totalQuestions(int totalQuestions) =>
      this(totalQuestions: totalQuestions);

  @override
  TierDetailResponse summaryAvailable(bool summaryAvailable) =>
      this(summaryAvailable: summaryAvailable);

  @override
  TierDetailResponse questions(List<TierQuestionView> questions) =>
      this(questions: questions);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TierDetailResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TierDetailResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  TierDetailResponse call({
    Object? journeyId = const $CopyWithPlaceholder(),
    Object? tierNumber = const $CopyWithPlaceholder(),
    Object? totalTiers = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? isRevealed = const $CopyWithPlaceholder(),
    Object? myAnsweredCount = const $CopyWithPlaceholder(),
    Object? partnerAnsweredCount = const $CopyWithPlaceholder(),
    Object? totalQuestions = const $CopyWithPlaceholder(),
    Object? summaryAvailable = const $CopyWithPlaceholder(),
    Object? questions = const $CopyWithPlaceholder(),
  }) {
    return TierDetailResponse(
      journeyId: journeyId == const $CopyWithPlaceholder()
          ? _value.journeyId
          // ignore: cast_nullable_to_non_nullable
          : journeyId as String,
      tierNumber: tierNumber == const $CopyWithPlaceholder()
          ? _value.tierNumber
          // ignore: cast_nullable_to_non_nullable
          : tierNumber as int,
      totalTiers: totalTiers == const $CopyWithPlaceholder()
          ? _value.totalTiers
          // ignore: cast_nullable_to_non_nullable
          : totalTiers as int,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as TierStatus,
      isRevealed: isRevealed == const $CopyWithPlaceholder()
          ? _value.isRevealed
          // ignore: cast_nullable_to_non_nullable
          : isRevealed as bool,
      myAnsweredCount: myAnsweredCount == const $CopyWithPlaceholder()
          ? _value.myAnsweredCount
          // ignore: cast_nullable_to_non_nullable
          : myAnsweredCount as int,
      partnerAnsweredCount: partnerAnsweredCount == const $CopyWithPlaceholder()
          ? _value.partnerAnsweredCount
          // ignore: cast_nullable_to_non_nullable
          : partnerAnsweredCount as int,
      totalQuestions: totalQuestions == const $CopyWithPlaceholder()
          ? _value.totalQuestions
          // ignore: cast_nullable_to_non_nullable
          : totalQuestions as int,
      summaryAvailable: summaryAvailable == const $CopyWithPlaceholder()
          ? _value.summaryAvailable
          // ignore: cast_nullable_to_non_nullable
          : summaryAvailable as bool,
      questions: questions == const $CopyWithPlaceholder()
          ? _value.questions
          // ignore: cast_nullable_to_non_nullable
          : questions as List<TierQuestionView>,
    );
  }
}

extension $TierDetailResponseCopyWith on TierDetailResponse {
  /// Returns a callable class that can be used as follows: `instanceOfTierDetailResponse.copyWith(...)` or like so:`instanceOfTierDetailResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TierDetailResponseCWProxy get copyWith =>
      _$TierDetailResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TierDetailResponse _$TierDetailResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TierDetailResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'journeyId',
          'tierNumber',
          'totalTiers',
          'status',
          'isRevealed',
          'myAnsweredCount',
          'partnerAnsweredCount',
          'totalQuestions',
          'summaryAvailable',
          'questions',
        ],
      );
      final val = TierDetailResponse(
        journeyId: $checkedConvert('journeyId', (v) => v as String),
        tierNumber: $checkedConvert('tierNumber', (v) => (v as num).toInt()),
        totalTiers: $checkedConvert('totalTiers', (v) => (v as num).toInt()),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(
            _$TierStatusEnumMap,
            v,
            unknownValue: TierStatus.unknownDefaultOpenApi,
          ),
        ),
        isRevealed: $checkedConvert('isRevealed', (v) => v as bool),
        myAnsweredCount: $checkedConvert(
          'myAnsweredCount',
          (v) => (v as num).toInt(),
        ),
        partnerAnsweredCount: $checkedConvert(
          'partnerAnsweredCount',
          (v) => (v as num).toInt(),
        ),
        totalQuestions: $checkedConvert(
          'totalQuestions',
          (v) => (v as num).toInt(),
        ),
        summaryAvailable: $checkedConvert('summaryAvailable', (v) => v as bool),
        questions: $checkedConvert(
          'questions',
          (v) => (v as List<dynamic>)
              .map((e) => TierQuestionView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$TierDetailResponseToJson(TierDetailResponse instance) =>
    <String, dynamic>{
      'journeyId': instance.journeyId,
      'tierNumber': instance.tierNumber,
      'totalTiers': instance.totalTiers,
      'status': _$TierStatusEnumMap[instance.status]!,
      'isRevealed': instance.isRevealed,
      'myAnsweredCount': instance.myAnsweredCount,
      'partnerAnsweredCount': instance.partnerAnsweredCount,
      'totalQuestions': instance.totalQuestions,
      'summaryAvailable': instance.summaryAvailable,
      'questions': instance.questions.map((e) => e.toJson()).toList(),
    };

const _$TierStatusEnumMap = {
  TierStatus.LOCKED: 'LOCKED',
  TierStatus.IN_PROGRESS: 'IN_PROGRESS',
  TierStatus.COMPLETED: 'COMPLETED',
  TierStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journey_tier_summary_badge.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$JourneyTierSummaryBadgeCWProxy {
  JourneyTierSummaryBadge tierNumber(int tierNumber);

  JourneyTierSummaryBadge status(TierStatus status);

  JourneyTierSummaryBadge questionsCount(int questionsCount);

  JourneyTierSummaryBadge myAnsweredCount(int myAnsweredCount);

  JourneyTierSummaryBadge partnerAnsweredCount(int partnerAnsweredCount);

  JourneyTierSummaryBadge isRevealed(bool isRevealed);

  JourneyTierSummaryBadge unlockedAt(DateTime? unlockedAt);

  JourneyTierSummaryBadge completedAt(DateTime? completedAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JourneyTierSummaryBadge(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JourneyTierSummaryBadge(...).copyWith(id: 12, name: "My name")
  /// ````
  JourneyTierSummaryBadge call({
    int tierNumber,
    TierStatus status,
    int questionsCount,
    int myAnsweredCount,
    int partnerAnsweredCount,
    bool isRevealed,
    DateTime? unlockedAt,
    DateTime? completedAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfJourneyTierSummaryBadge.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfJourneyTierSummaryBadge.copyWith.fieldName(...)`
class _$JourneyTierSummaryBadgeCWProxyImpl
    implements _$JourneyTierSummaryBadgeCWProxy {
  const _$JourneyTierSummaryBadgeCWProxyImpl(this._value);

  final JourneyTierSummaryBadge _value;

  @override
  JourneyTierSummaryBadge tierNumber(int tierNumber) =>
      this(tierNumber: tierNumber);

  @override
  JourneyTierSummaryBadge status(TierStatus status) => this(status: status);

  @override
  JourneyTierSummaryBadge questionsCount(int questionsCount) =>
      this(questionsCount: questionsCount);

  @override
  JourneyTierSummaryBadge myAnsweredCount(int myAnsweredCount) =>
      this(myAnsweredCount: myAnsweredCount);

  @override
  JourneyTierSummaryBadge partnerAnsweredCount(int partnerAnsweredCount) =>
      this(partnerAnsweredCount: partnerAnsweredCount);

  @override
  JourneyTierSummaryBadge isRevealed(bool isRevealed) =>
      this(isRevealed: isRevealed);

  @override
  JourneyTierSummaryBadge unlockedAt(DateTime? unlockedAt) =>
      this(unlockedAt: unlockedAt);

  @override
  JourneyTierSummaryBadge completedAt(DateTime? completedAt) =>
      this(completedAt: completedAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JourneyTierSummaryBadge(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JourneyTierSummaryBadge(...).copyWith(id: 12, name: "My name")
  /// ````
  JourneyTierSummaryBadge call({
    Object? tierNumber = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? questionsCount = const $CopyWithPlaceholder(),
    Object? myAnsweredCount = const $CopyWithPlaceholder(),
    Object? partnerAnsweredCount = const $CopyWithPlaceholder(),
    Object? isRevealed = const $CopyWithPlaceholder(),
    Object? unlockedAt = const $CopyWithPlaceholder(),
    Object? completedAt = const $CopyWithPlaceholder(),
  }) {
    return JourneyTierSummaryBadge(
      tierNumber: tierNumber == const $CopyWithPlaceholder()
          ? _value.tierNumber
          // ignore: cast_nullable_to_non_nullable
          : tierNumber as int,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as TierStatus,
      questionsCount: questionsCount == const $CopyWithPlaceholder()
          ? _value.questionsCount
          // ignore: cast_nullable_to_non_nullable
          : questionsCount as int,
      myAnsweredCount: myAnsweredCount == const $CopyWithPlaceholder()
          ? _value.myAnsweredCount
          // ignore: cast_nullable_to_non_nullable
          : myAnsweredCount as int,
      partnerAnsweredCount: partnerAnsweredCount == const $CopyWithPlaceholder()
          ? _value.partnerAnsweredCount
          // ignore: cast_nullable_to_non_nullable
          : partnerAnsweredCount as int,
      isRevealed: isRevealed == const $CopyWithPlaceholder()
          ? _value.isRevealed
          // ignore: cast_nullable_to_non_nullable
          : isRevealed as bool,
      unlockedAt: unlockedAt == const $CopyWithPlaceholder()
          ? _value.unlockedAt
          // ignore: cast_nullable_to_non_nullable
          : unlockedAt as DateTime?,
      completedAt: completedAt == const $CopyWithPlaceholder()
          ? _value.completedAt
          // ignore: cast_nullable_to_non_nullable
          : completedAt as DateTime?,
    );
  }
}

extension $JourneyTierSummaryBadgeCopyWith on JourneyTierSummaryBadge {
  /// Returns a callable class that can be used as follows: `instanceOfJourneyTierSummaryBadge.copyWith(...)` or like so:`instanceOfJourneyTierSummaryBadge.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$JourneyTierSummaryBadgeCWProxy get copyWith =>
      _$JourneyTierSummaryBadgeCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JourneyTierSummaryBadge _$JourneyTierSummaryBadgeFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('JourneyTierSummaryBadge', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'tierNumber',
      'status',
      'questionsCount',
      'myAnsweredCount',
      'partnerAnsweredCount',
      'isRevealed',
    ],
  );
  final val = JourneyTierSummaryBadge(
    tierNumber: $checkedConvert('tierNumber', (v) => (v as num).toInt()),
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(
        _$TierStatusEnumMap,
        v,
        unknownValue: TierStatus.unknownDefaultOpenApi,
      ),
    ),
    questionsCount: $checkedConvert(
      'questionsCount',
      (v) => (v as num).toInt(),
    ),
    myAnsweredCount: $checkedConvert(
      'myAnsweredCount',
      (v) => (v as num).toInt(),
    ),
    partnerAnsweredCount: $checkedConvert(
      'partnerAnsweredCount',
      (v) => (v as num).toInt(),
    ),
    isRevealed: $checkedConvert('isRevealed', (v) => v as bool),
    unlockedAt: $checkedConvert(
      'unlockedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    completedAt: $checkedConvert(
      'completedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$JourneyTierSummaryBadgeToJson(
  JourneyTierSummaryBadge instance,
) => <String, dynamic>{
  'tierNumber': instance.tierNumber,
  'status': _$TierStatusEnumMap[instance.status]!,
  'questionsCount': instance.questionsCount,
  'myAnsweredCount': instance.myAnsweredCount,
  'partnerAnsweredCount': instance.partnerAnsweredCount,
  'isRevealed': instance.isRevealed,
  'unlockedAt': ?instance.unlockedAt?.toIso8601String(),
  'completedAt': ?instance.completedAt?.toIso8601String(),
};

const _$TierStatusEnumMap = {
  TierStatus.LOCKED: 'LOCKED',
  TierStatus.IN_PROGRESS: 'IN_PROGRESS',
  TierStatus.COMPLETED: 'COMPLETED',
  TierStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

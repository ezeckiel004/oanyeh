// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tier_revelation_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TierRevelationResponseCWProxy {
  TierRevelationResponse journeyId(String journeyId);

  TierRevelationResponse tierNumber(int tierNumber);

  TierRevelationResponse totalTiers(int totalTiers);

  TierRevelationResponse revealedAt(DateTime revealedAt);

  TierRevelationResponse nextTierUnlocked(bool nextTierUnlocked);

  TierRevelationResponse nextTierNumber(int? nextTierNumber);

  TierRevelationResponse items(List<RevealedQuestionAnswerPair> items);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TierRevelationResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TierRevelationResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  TierRevelationResponse call({
    String journeyId,
    int tierNumber,
    int totalTiers,
    DateTime revealedAt,
    bool nextTierUnlocked,
    int? nextTierNumber,
    List<RevealedQuestionAnswerPair> items,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfTierRevelationResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfTierRevelationResponse.copyWith.fieldName(...)`
class _$TierRevelationResponseCWProxyImpl
    implements _$TierRevelationResponseCWProxy {
  const _$TierRevelationResponseCWProxyImpl(this._value);

  final TierRevelationResponse _value;

  @override
  TierRevelationResponse journeyId(String journeyId) =>
      this(journeyId: journeyId);

  @override
  TierRevelationResponse tierNumber(int tierNumber) =>
      this(tierNumber: tierNumber);

  @override
  TierRevelationResponse totalTiers(int totalTiers) =>
      this(totalTiers: totalTiers);

  @override
  TierRevelationResponse revealedAt(DateTime revealedAt) =>
      this(revealedAt: revealedAt);

  @override
  TierRevelationResponse nextTierUnlocked(bool nextTierUnlocked) =>
      this(nextTierUnlocked: nextTierUnlocked);

  @override
  TierRevelationResponse nextTierNumber(int? nextTierNumber) =>
      this(nextTierNumber: nextTierNumber);

  @override
  TierRevelationResponse items(List<RevealedQuestionAnswerPair> items) =>
      this(items: items);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TierRevelationResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TierRevelationResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  TierRevelationResponse call({
    Object? journeyId = const $CopyWithPlaceholder(),
    Object? tierNumber = const $CopyWithPlaceholder(),
    Object? totalTiers = const $CopyWithPlaceholder(),
    Object? revealedAt = const $CopyWithPlaceholder(),
    Object? nextTierUnlocked = const $CopyWithPlaceholder(),
    Object? nextTierNumber = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return TierRevelationResponse(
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
      revealedAt: revealedAt == const $CopyWithPlaceholder()
          ? _value.revealedAt
          // ignore: cast_nullable_to_non_nullable
          : revealedAt as DateTime,
      nextTierUnlocked: nextTierUnlocked == const $CopyWithPlaceholder()
          ? _value.nextTierUnlocked
          // ignore: cast_nullable_to_non_nullable
          : nextTierUnlocked as bool,
      nextTierNumber: nextTierNumber == const $CopyWithPlaceholder()
          ? _value.nextTierNumber
          // ignore: cast_nullable_to_non_nullable
          : nextTierNumber as int?,
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<RevealedQuestionAnswerPair>,
    );
  }
}

extension $TierRevelationResponseCopyWith on TierRevelationResponse {
  /// Returns a callable class that can be used as follows: `instanceOfTierRevelationResponse.copyWith(...)` or like so:`instanceOfTierRevelationResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TierRevelationResponseCWProxy get copyWith =>
      _$TierRevelationResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TierRevelationResponse _$TierRevelationResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('TierRevelationResponse', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'journeyId',
      'tierNumber',
      'totalTiers',
      'revealedAt',
      'nextTierUnlocked',
      'items',
    ],
  );
  final val = TierRevelationResponse(
    journeyId: $checkedConvert('journeyId', (v) => v as String),
    tierNumber: $checkedConvert('tierNumber', (v) => (v as num).toInt()),
    totalTiers: $checkedConvert('totalTiers', (v) => (v as num).toInt()),
    revealedAt: $checkedConvert(
      'revealedAt',
      (v) => DateTime.parse(v as String),
    ),
    nextTierUnlocked: $checkedConvert('nextTierUnlocked', (v) => v as bool),
    nextTierNumber: $checkedConvert(
      'nextTierNumber',
      (v) => (v as num?)?.toInt(),
    ),
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map(
            (e) =>
                RevealedQuestionAnswerPair.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$TierRevelationResponseToJson(
  TierRevelationResponse instance,
) => <String, dynamic>{
  'journeyId': instance.journeyId,
  'tierNumber': instance.tierNumber,
  'totalTiers': instance.totalTiers,
  'revealedAt': instance.revealedAt.toIso8601String(),
  'nextTierUnlocked': instance.nextTierUnlocked,
  'nextTierNumber': ?instance.nextTierNumber,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

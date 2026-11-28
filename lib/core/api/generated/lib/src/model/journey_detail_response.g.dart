// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journey_detail_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$JourneyDetailResponseCWProxy {
  JourneyDetailResponse journeyId(String journeyId);

  JourneyDetailResponse matchId(String matchId);

  JourneyDetailResponse mode(MatchMode mode);

  JourneyDetailResponse faithMode(FaithPreference faithMode);

  JourneyDetailResponse status(JourneyStatus status);

  JourneyDetailResponse currentTierNumber(int currentTierNumber);

  JourneyDetailResponse totalTiers(int totalTiers);

  JourneyDetailResponse partner(PublicPartnerProfileSummary partner);

  JourneyDetailResponse tiers(List<JourneyTierSummaryBadge> tiers);

  JourneyDetailResponse startedAt(DateTime startedAt);

  JourneyDetailResponse completedAt(DateTime? completedAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JourneyDetailResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JourneyDetailResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  JourneyDetailResponse call({
    String journeyId,
    String matchId,
    MatchMode mode,
    FaithPreference faithMode,
    JourneyStatus status,
    int currentTierNumber,
    int totalTiers,
    PublicPartnerProfileSummary partner,
    List<JourneyTierSummaryBadge> tiers,
    DateTime startedAt,
    DateTime? completedAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfJourneyDetailResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfJourneyDetailResponse.copyWith.fieldName(...)`
class _$JourneyDetailResponseCWProxyImpl
    implements _$JourneyDetailResponseCWProxy {
  const _$JourneyDetailResponseCWProxyImpl(this._value);

  final JourneyDetailResponse _value;

  @override
  JourneyDetailResponse journeyId(String journeyId) =>
      this(journeyId: journeyId);

  @override
  JourneyDetailResponse matchId(String matchId) => this(matchId: matchId);

  @override
  JourneyDetailResponse mode(MatchMode mode) => this(mode: mode);

  @override
  JourneyDetailResponse faithMode(FaithPreference faithMode) =>
      this(faithMode: faithMode);

  @override
  JourneyDetailResponse status(JourneyStatus status) => this(status: status);

  @override
  JourneyDetailResponse currentTierNumber(int currentTierNumber) =>
      this(currentTierNumber: currentTierNumber);

  @override
  JourneyDetailResponse totalTiers(int totalTiers) =>
      this(totalTiers: totalTiers);

  @override
  JourneyDetailResponse partner(PublicPartnerProfileSummary partner) =>
      this(partner: partner);

  @override
  JourneyDetailResponse tiers(List<JourneyTierSummaryBadge> tiers) =>
      this(tiers: tiers);

  @override
  JourneyDetailResponse startedAt(DateTime startedAt) =>
      this(startedAt: startedAt);

  @override
  JourneyDetailResponse completedAt(DateTime? completedAt) =>
      this(completedAt: completedAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JourneyDetailResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JourneyDetailResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  JourneyDetailResponse call({
    Object? journeyId = const $CopyWithPlaceholder(),
    Object? matchId = const $CopyWithPlaceholder(),
    Object? mode = const $CopyWithPlaceholder(),
    Object? faithMode = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? currentTierNumber = const $CopyWithPlaceholder(),
    Object? totalTiers = const $CopyWithPlaceholder(),
    Object? partner = const $CopyWithPlaceholder(),
    Object? tiers = const $CopyWithPlaceholder(),
    Object? startedAt = const $CopyWithPlaceholder(),
    Object? completedAt = const $CopyWithPlaceholder(),
  }) {
    return JourneyDetailResponse(
      journeyId: journeyId == const $CopyWithPlaceholder()
          ? _value.journeyId
          // ignore: cast_nullable_to_non_nullable
          : journeyId as String,
      matchId: matchId == const $CopyWithPlaceholder()
          ? _value.matchId
          // ignore: cast_nullable_to_non_nullable
          : matchId as String,
      mode: mode == const $CopyWithPlaceholder()
          ? _value.mode
          // ignore: cast_nullable_to_non_nullable
          : mode as MatchMode,
      faithMode: faithMode == const $CopyWithPlaceholder()
          ? _value.faithMode
          // ignore: cast_nullable_to_non_nullable
          : faithMode as FaithPreference,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as JourneyStatus,
      currentTierNumber: currentTierNumber == const $CopyWithPlaceholder()
          ? _value.currentTierNumber
          // ignore: cast_nullable_to_non_nullable
          : currentTierNumber as int,
      totalTiers: totalTiers == const $CopyWithPlaceholder()
          ? _value.totalTiers
          // ignore: cast_nullable_to_non_nullable
          : totalTiers as int,
      partner: partner == const $CopyWithPlaceholder()
          ? _value.partner
          // ignore: cast_nullable_to_non_nullable
          : partner as PublicPartnerProfileSummary,
      tiers: tiers == const $CopyWithPlaceholder()
          ? _value.tiers
          // ignore: cast_nullable_to_non_nullable
          : tiers as List<JourneyTierSummaryBadge>,
      startedAt: startedAt == const $CopyWithPlaceholder()
          ? _value.startedAt
          // ignore: cast_nullable_to_non_nullable
          : startedAt as DateTime,
      completedAt: completedAt == const $CopyWithPlaceholder()
          ? _value.completedAt
          // ignore: cast_nullable_to_non_nullable
          : completedAt as DateTime?,
    );
  }
}

extension $JourneyDetailResponseCopyWith on JourneyDetailResponse {
  /// Returns a callable class that can be used as follows: `instanceOfJourneyDetailResponse.copyWith(...)` or like so:`instanceOfJourneyDetailResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$JourneyDetailResponseCWProxy get copyWith =>
      _$JourneyDetailResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JourneyDetailResponse _$JourneyDetailResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('JourneyDetailResponse', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'journeyId',
      'matchId',
      'mode',
      'faithMode',
      'status',
      'currentTierNumber',
      'totalTiers',
      'partner',
      'tiers',
      'startedAt',
    ],
  );
  final val = JourneyDetailResponse(
    journeyId: $checkedConvert('journeyId', (v) => v as String),
    matchId: $checkedConvert('matchId', (v) => v as String),
    mode: $checkedConvert(
      'mode',
      (v) => $enumDecode(
        _$MatchModeEnumMap,
        v,
        unknownValue: MatchMode.unknownDefaultOpenApi,
      ),
    ),
    faithMode: $checkedConvert(
      'faithMode',
      (v) => $enumDecode(
        _$FaithPreferenceEnumMap,
        v,
        unknownValue: FaithPreference.unknownDefaultOpenApi,
      ),
    ),
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(
        _$JourneyStatusEnumMap,
        v,
        unknownValue: JourneyStatus.unknownDefaultOpenApi,
      ),
    ),
    currentTierNumber: $checkedConvert(
      'currentTierNumber',
      (v) => (v as num).toInt(),
    ),
    totalTiers: $checkedConvert('totalTiers', (v) => (v as num).toInt()),
    partner: $checkedConvert(
      'partner',
      (v) => PublicPartnerProfileSummary.fromJson(v as Map<String, dynamic>),
    ),
    tiers: $checkedConvert(
      'tiers',
      (v) => (v as List<dynamic>)
          .map(
            (e) => JourneyTierSummaryBadge.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
    startedAt: $checkedConvert('startedAt', (v) => DateTime.parse(v as String)),
    completedAt: $checkedConvert(
      'completedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$JourneyDetailResponseToJson(
  JourneyDetailResponse instance,
) => <String, dynamic>{
  'journeyId': instance.journeyId,
  'matchId': instance.matchId,
  'mode': _$MatchModeEnumMap[instance.mode]!,
  'faithMode': _$FaithPreferenceEnumMap[instance.faithMode]!,
  'status': _$JourneyStatusEnumMap[instance.status]!,
  'currentTierNumber': instance.currentTierNumber,
  'totalTiers': instance.totalTiers,
  'partner': instance.partner.toJson(),
  'tiers': instance.tiers.map((e) => e.toJson()).toList(),
  'startedAt': instance.startedAt.toIso8601String(),
  'completedAt': ?instance.completedAt?.toIso8601String(),
};

const _$MatchModeEnumMap = {
  MatchMode.DATING: 'DATING',
  MatchMode.FRIENDSHIP: 'FRIENDSHIP',
  MatchMode.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$FaithPreferenceEnumMap = {
  FaithPreference.WITH_FAITH: 'WITH_FAITH',
  FaithPreference.WITHOUT_FAITH: 'WITHOUT_FAITH',
  FaithPreference.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$JourneyStatusEnumMap = {
  JourneyStatus.ACTIVE: 'ACTIVE',
  JourneyStatus.COMPLETED: 'COMPLETED',
  JourneyStatus.UNMATCHED: 'UNMATCHED',
  JourneyStatus.BLOCKED: 'BLOCKED',
  JourneyStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

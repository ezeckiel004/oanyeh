// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tier_summary_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TierSummaryResponseCWProxy {
  TierSummaryResponse journeyId(String journeyId);

  TierSummaryResponse tierNumber(int tierNumber);

  TierSummaryResponse status(SummaryStatus status);

  TierSummaryResponse source_(SummarySource source_);

  TierSummaryResponse headline(String? headline);

  TierSummaryResponse summaryText(String? summaryText);

  TierSummaryResponse sharedPoints(List<String> sharedPoints);

  TierSummaryResponse topicsToExplore(List<String> topicsToExplore);

  TierSummaryResponse suggestedIcebreakers(List<String> suggestedIcebreakers);

  TierSummaryResponse convergencePercentage(int? convergencePercentage);

  TierSummaryResponse generatedAt(DateTime? generatedAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TierSummaryResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TierSummaryResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  TierSummaryResponse call({
    String journeyId,
    int tierNumber,
    SummaryStatus status,
    SummarySource source_,
    String? headline,
    String? summaryText,
    List<String> sharedPoints,
    List<String> topicsToExplore,
    List<String> suggestedIcebreakers,
    int? convergencePercentage,
    DateTime? generatedAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfTierSummaryResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfTierSummaryResponse.copyWith.fieldName(...)`
class _$TierSummaryResponseCWProxyImpl implements _$TierSummaryResponseCWProxy {
  const _$TierSummaryResponseCWProxyImpl(this._value);

  final TierSummaryResponse _value;

  @override
  TierSummaryResponse journeyId(String journeyId) => this(journeyId: journeyId);

  @override
  TierSummaryResponse tierNumber(int tierNumber) =>
      this(tierNumber: tierNumber);

  @override
  TierSummaryResponse status(SummaryStatus status) => this(status: status);

  @override
  TierSummaryResponse source_(SummarySource source_) => this(source_: source_);

  @override
  TierSummaryResponse headline(String? headline) => this(headline: headline);

  @override
  TierSummaryResponse summaryText(String? summaryText) =>
      this(summaryText: summaryText);

  @override
  TierSummaryResponse sharedPoints(List<String> sharedPoints) =>
      this(sharedPoints: sharedPoints);

  @override
  TierSummaryResponse topicsToExplore(List<String> topicsToExplore) =>
      this(topicsToExplore: topicsToExplore);

  @override
  TierSummaryResponse suggestedIcebreakers(List<String> suggestedIcebreakers) =>
      this(suggestedIcebreakers: suggestedIcebreakers);

  @override
  TierSummaryResponse convergencePercentage(int? convergencePercentage) =>
      this(convergencePercentage: convergencePercentage);

  @override
  TierSummaryResponse generatedAt(DateTime? generatedAt) =>
      this(generatedAt: generatedAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TierSummaryResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TierSummaryResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  TierSummaryResponse call({
    Object? journeyId = const $CopyWithPlaceholder(),
    Object? tierNumber = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? source_ = const $CopyWithPlaceholder(),
    Object? headline = const $CopyWithPlaceholder(),
    Object? summaryText = const $CopyWithPlaceholder(),
    Object? sharedPoints = const $CopyWithPlaceholder(),
    Object? topicsToExplore = const $CopyWithPlaceholder(),
    Object? suggestedIcebreakers = const $CopyWithPlaceholder(),
    Object? convergencePercentage = const $CopyWithPlaceholder(),
    Object? generatedAt = const $CopyWithPlaceholder(),
  }) {
    return TierSummaryResponse(
      journeyId: journeyId == const $CopyWithPlaceholder()
          ? _value.journeyId
          // ignore: cast_nullable_to_non_nullable
          : journeyId as String,
      tierNumber: tierNumber == const $CopyWithPlaceholder()
          ? _value.tierNumber
          // ignore: cast_nullable_to_non_nullable
          : tierNumber as int,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as SummaryStatus,
      source_: source_ == const $CopyWithPlaceholder()
          ? _value.source_
          // ignore: cast_nullable_to_non_nullable
          : source_ as SummarySource,
      headline: headline == const $CopyWithPlaceholder()
          ? _value.headline
          // ignore: cast_nullable_to_non_nullable
          : headline as String?,
      summaryText: summaryText == const $CopyWithPlaceholder()
          ? _value.summaryText
          // ignore: cast_nullable_to_non_nullable
          : summaryText as String?,
      sharedPoints: sharedPoints == const $CopyWithPlaceholder()
          ? _value.sharedPoints
          // ignore: cast_nullable_to_non_nullable
          : sharedPoints as List<String>,
      topicsToExplore: topicsToExplore == const $CopyWithPlaceholder()
          ? _value.topicsToExplore
          // ignore: cast_nullable_to_non_nullable
          : topicsToExplore as List<String>,
      suggestedIcebreakers: suggestedIcebreakers == const $CopyWithPlaceholder()
          ? _value.suggestedIcebreakers
          // ignore: cast_nullable_to_non_nullable
          : suggestedIcebreakers as List<String>,
      convergencePercentage:
          convergencePercentage == const $CopyWithPlaceholder()
          ? _value.convergencePercentage
          // ignore: cast_nullable_to_non_nullable
          : convergencePercentage as int?,
      generatedAt: generatedAt == const $CopyWithPlaceholder()
          ? _value.generatedAt
          // ignore: cast_nullable_to_non_nullable
          : generatedAt as DateTime?,
    );
  }
}

extension $TierSummaryResponseCopyWith on TierSummaryResponse {
  /// Returns a callable class that can be used as follows: `instanceOfTierSummaryResponse.copyWith(...)` or like so:`instanceOfTierSummaryResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TierSummaryResponseCWProxy get copyWith =>
      _$TierSummaryResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TierSummaryResponse _$TierSummaryResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TierSummaryResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'journeyId',
          'tierNumber',
          'status',
          'source',
          'sharedPoints',
          'topicsToExplore',
          'suggestedIcebreakers',
        ],
      );
      final val = TierSummaryResponse(
        journeyId: $checkedConvert('journeyId', (v) => v as String),
        tierNumber: $checkedConvert('tierNumber', (v) => (v as num).toInt()),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(
            _$SummaryStatusEnumMap,
            v,
            unknownValue: SummaryStatus.unknownDefaultOpenApi,
          ),
        ),
        source_: $checkedConvert(
          'source',
          (v) => $enumDecode(
            _$SummarySourceEnumMap,
            v,
            unknownValue: SummarySource.unknownDefaultOpenApi,
          ),
        ),
        headline: $checkedConvert('headline', (v) => v as String?),
        summaryText: $checkedConvert('summaryText', (v) => v as String?),
        sharedPoints: $checkedConvert(
          'sharedPoints',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        topicsToExplore: $checkedConvert(
          'topicsToExplore',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        suggestedIcebreakers: $checkedConvert(
          'suggestedIcebreakers',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        convergencePercentage: $checkedConvert(
          'convergencePercentage',
          (v) => (v as num?)?.toInt(),
        ),
        generatedAt: $checkedConvert(
          'generatedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    }, fieldKeyMap: const {'source_': 'source'});

Map<String, dynamic> _$TierSummaryResponseToJson(
  TierSummaryResponse instance,
) => <String, dynamic>{
  'journeyId': instance.journeyId,
  'tierNumber': instance.tierNumber,
  'status': _$SummaryStatusEnumMap[instance.status]!,
  'source': _$SummarySourceEnumMap[instance.source_]!,
  'headline': ?instance.headline,
  'summaryText': ?instance.summaryText,
  'sharedPoints': instance.sharedPoints,
  'topicsToExplore': instance.topicsToExplore,
  'suggestedIcebreakers': instance.suggestedIcebreakers,
  'convergencePercentage': ?instance.convergencePercentage,
  'generatedAt': ?instance.generatedAt?.toIso8601String(),
};

const _$SummaryStatusEnumMap = {
  SummaryStatus.PENDING: 'PENDING',
  SummaryStatus.READY: 'READY',
  SummaryStatus.FAILED: 'FAILED',
  SummaryStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$SummarySourceEnumMap = {
  SummarySource.AI_EXTERNAL: 'AI_EXTERNAL',
  SummarySource.HEURISTIC_FALLBACK: 'HEURISTIC_FALLBACK',
  SummarySource.unknownDefaultOpenApi: 'unknown_default_open_api',
};

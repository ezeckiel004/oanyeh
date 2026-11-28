// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_suggestion_item.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DailySuggestionItemCWProxy {
  DailySuggestionItem suggestionId(String suggestionId);

  DailySuggestionItem rank(int rank);

  DailySuggestionItem reasonTags(List<String> reasonTags);

  DailySuggestionItem decided(bool decided);

  DailySuggestionItem profile(PublicPartnerProfileSummary profile);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DailySuggestionItem(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DailySuggestionItem(...).copyWith(id: 12, name: "My name")
  /// ````
  DailySuggestionItem call({
    String suggestionId,
    int rank,
    List<String> reasonTags,
    bool decided,
    PublicPartnerProfileSummary profile,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDailySuggestionItem.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDailySuggestionItem.copyWith.fieldName(...)`
class _$DailySuggestionItemCWProxyImpl implements _$DailySuggestionItemCWProxy {
  const _$DailySuggestionItemCWProxyImpl(this._value);

  final DailySuggestionItem _value;

  @override
  DailySuggestionItem suggestionId(String suggestionId) =>
      this(suggestionId: suggestionId);

  @override
  DailySuggestionItem rank(int rank) => this(rank: rank);

  @override
  DailySuggestionItem reasonTags(List<String> reasonTags) =>
      this(reasonTags: reasonTags);

  @override
  DailySuggestionItem decided(bool decided) => this(decided: decided);

  @override
  DailySuggestionItem profile(PublicPartnerProfileSummary profile) =>
      this(profile: profile);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DailySuggestionItem(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DailySuggestionItem(...).copyWith(id: 12, name: "My name")
  /// ````
  DailySuggestionItem call({
    Object? suggestionId = const $CopyWithPlaceholder(),
    Object? rank = const $CopyWithPlaceholder(),
    Object? reasonTags = const $CopyWithPlaceholder(),
    Object? decided = const $CopyWithPlaceholder(),
    Object? profile = const $CopyWithPlaceholder(),
  }) {
    return DailySuggestionItem(
      suggestionId: suggestionId == const $CopyWithPlaceholder()
          ? _value.suggestionId
          // ignore: cast_nullable_to_non_nullable
          : suggestionId as String,
      rank: rank == const $CopyWithPlaceholder()
          ? _value.rank
          // ignore: cast_nullable_to_non_nullable
          : rank as int,
      reasonTags: reasonTags == const $CopyWithPlaceholder()
          ? _value.reasonTags
          // ignore: cast_nullable_to_non_nullable
          : reasonTags as List<String>,
      decided: decided == const $CopyWithPlaceholder()
          ? _value.decided
          // ignore: cast_nullable_to_non_nullable
          : decided as bool,
      profile: profile == const $CopyWithPlaceholder()
          ? _value.profile
          // ignore: cast_nullable_to_non_nullable
          : profile as PublicPartnerProfileSummary,
    );
  }
}

extension $DailySuggestionItemCopyWith on DailySuggestionItem {
  /// Returns a callable class that can be used as follows: `instanceOfDailySuggestionItem.copyWith(...)` or like so:`instanceOfDailySuggestionItem.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DailySuggestionItemCWProxy get copyWith =>
      _$DailySuggestionItemCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailySuggestionItem _$DailySuggestionItemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DailySuggestionItem', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'suggestionId',
          'rank',
          'reasonTags',
          'decided',
          'profile',
        ],
      );
      final val = DailySuggestionItem(
        suggestionId: $checkedConvert('suggestionId', (v) => v as String),
        rank: $checkedConvert('rank', (v) => (v as num).toInt()),
        reasonTags: $checkedConvert(
          'reasonTags',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        decided: $checkedConvert('decided', (v) => v as bool),
        profile: $checkedConvert(
          'profile',
          (v) =>
              PublicPartnerProfileSummary.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$DailySuggestionItemToJson(
  DailySuggestionItem instance,
) => <String, dynamic>{
  'suggestionId': instance.suggestionId,
  'rank': instance.rank,
  'reasonTags': instance.reasonTags,
  'decided': instance.decided,
  'profile': instance.profile.toJson(),
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_suggestions_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DailySuggestionsResponseCWProxy {
  DailySuggestionsResponse suggestionDateUtc(DateTime suggestionDateUtc);

  DailySuggestionsResponse dailyLimit(int dailyLimit);

  DailySuggestionsResponse remainingQuota(int remainingQuota);

  DailySuggestionsResponse items(List<DailySuggestionItem> items);

  DailySuggestionsResponse pagination(PagePaginationMeta pagination);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DailySuggestionsResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DailySuggestionsResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  DailySuggestionsResponse call({
    DateTime suggestionDateUtc,
    int dailyLimit,
    int remainingQuota,
    List<DailySuggestionItem> items,
    PagePaginationMeta pagination,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDailySuggestionsResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDailySuggestionsResponse.copyWith.fieldName(...)`
class _$DailySuggestionsResponseCWProxyImpl
    implements _$DailySuggestionsResponseCWProxy {
  const _$DailySuggestionsResponseCWProxyImpl(this._value);

  final DailySuggestionsResponse _value;

  @override
  DailySuggestionsResponse suggestionDateUtc(DateTime suggestionDateUtc) =>
      this(suggestionDateUtc: suggestionDateUtc);

  @override
  DailySuggestionsResponse dailyLimit(int dailyLimit) =>
      this(dailyLimit: dailyLimit);

  @override
  DailySuggestionsResponse remainingQuota(int remainingQuota) =>
      this(remainingQuota: remainingQuota);

  @override
  DailySuggestionsResponse items(List<DailySuggestionItem> items) =>
      this(items: items);

  @override
  DailySuggestionsResponse pagination(PagePaginationMeta pagination) =>
      this(pagination: pagination);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DailySuggestionsResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DailySuggestionsResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  DailySuggestionsResponse call({
    Object? suggestionDateUtc = const $CopyWithPlaceholder(),
    Object? dailyLimit = const $CopyWithPlaceholder(),
    Object? remainingQuota = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
    Object? pagination = const $CopyWithPlaceholder(),
  }) {
    return DailySuggestionsResponse(
      suggestionDateUtc: suggestionDateUtc == const $CopyWithPlaceholder()
          ? _value.suggestionDateUtc
          // ignore: cast_nullable_to_non_nullable
          : suggestionDateUtc as DateTime,
      dailyLimit: dailyLimit == const $CopyWithPlaceholder()
          ? _value.dailyLimit
          // ignore: cast_nullable_to_non_nullable
          : dailyLimit as int,
      remainingQuota: remainingQuota == const $CopyWithPlaceholder()
          ? _value.remainingQuota
          // ignore: cast_nullable_to_non_nullable
          : remainingQuota as int,
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<DailySuggestionItem>,
      pagination: pagination == const $CopyWithPlaceholder()
          ? _value.pagination
          // ignore: cast_nullable_to_non_nullable
          : pagination as PagePaginationMeta,
    );
  }
}

extension $DailySuggestionsResponseCopyWith on DailySuggestionsResponse {
  /// Returns a callable class that can be used as follows: `instanceOfDailySuggestionsResponse.copyWith(...)` or like so:`instanceOfDailySuggestionsResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DailySuggestionsResponseCWProxy get copyWith =>
      _$DailySuggestionsResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailySuggestionsResponse _$DailySuggestionsResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DailySuggestionsResponse', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'suggestionDateUtc',
      'dailyLimit',
      'remainingQuota',
      'items',
      'pagination',
    ],
  );
  final val = DailySuggestionsResponse(
    suggestionDateUtc: $checkedConvert(
      'suggestionDateUtc',
      (v) => DateTime.parse(v as String),
    ),
    dailyLimit: $checkedConvert('dailyLimit', (v) => (v as num).toInt()),
    remainingQuota: $checkedConvert(
      'remainingQuota',
      (v) => (v as num).toInt(),
    ),
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => DailySuggestionItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    pagination: $checkedConvert(
      'pagination',
      (v) => PagePaginationMeta.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$DailySuggestionsResponseToJson(
  DailySuggestionsResponse instance,
) => <String, dynamic>{
  'suggestionDateUtc': instance.suggestionDateUtc.toIso8601String(),
  'dailyLimit': instance.dailyLimit,
  'remainingQuota': instance.remainingQuota,
  'items': instance.items.map((e) => e.toJson()).toList(),
  'pagination': instance.pagination.toJson(),
};

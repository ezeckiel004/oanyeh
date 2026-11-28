// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_pagination_meta.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PagePaginationMetaCWProxy {
  PagePaginationMeta page(int page);

  PagePaginationMeta limit(int limit);

  PagePaginationMeta total(int total);

  PagePaginationMeta totalPages(int totalPages);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `PagePaginationMeta(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// PagePaginationMeta(...).copyWith(id: 12, name: "My name")
  /// ````
  PagePaginationMeta call({int page, int limit, int total, int totalPages});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfPagePaginationMeta.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfPagePaginationMeta.copyWith.fieldName(...)`
class _$PagePaginationMetaCWProxyImpl implements _$PagePaginationMetaCWProxy {
  const _$PagePaginationMetaCWProxyImpl(this._value);

  final PagePaginationMeta _value;

  @override
  PagePaginationMeta page(int page) => this(page: page);

  @override
  PagePaginationMeta limit(int limit) => this(limit: limit);

  @override
  PagePaginationMeta total(int total) => this(total: total);

  @override
  PagePaginationMeta totalPages(int totalPages) => this(totalPages: totalPages);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `PagePaginationMeta(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// PagePaginationMeta(...).copyWith(id: 12, name: "My name")
  /// ````
  PagePaginationMeta call({
    Object? page = const $CopyWithPlaceholder(),
    Object? limit = const $CopyWithPlaceholder(),
    Object? total = const $CopyWithPlaceholder(),
    Object? totalPages = const $CopyWithPlaceholder(),
  }) {
    return PagePaginationMeta(
      page: page == const $CopyWithPlaceholder()
          ? _value.page
          // ignore: cast_nullable_to_non_nullable
          : page as int,
      limit: limit == const $CopyWithPlaceholder()
          ? _value.limit
          // ignore: cast_nullable_to_non_nullable
          : limit as int,
      total: total == const $CopyWithPlaceholder()
          ? _value.total
          // ignore: cast_nullable_to_non_nullable
          : total as int,
      totalPages: totalPages == const $CopyWithPlaceholder()
          ? _value.totalPages
          // ignore: cast_nullable_to_non_nullable
          : totalPages as int,
    );
  }
}

extension $PagePaginationMetaCopyWith on PagePaginationMeta {
  /// Returns a callable class that can be used as follows: `instanceOfPagePaginationMeta.copyWith(...)` or like so:`instanceOfPagePaginationMeta.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PagePaginationMetaCWProxy get copyWith =>
      _$PagePaginationMetaCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PagePaginationMeta _$PagePaginationMetaFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PagePaginationMeta', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['page', 'limit', 'total', 'totalPages'],
      );
      final val = PagePaginationMeta(
        page: $checkedConvert('page', (v) => (v as num).toInt()),
        limit: $checkedConvert('limit', (v) => (v as num).toInt()),
        total: $checkedConvert('total', (v) => (v as num).toInt()),
        totalPages: $checkedConvert('totalPages', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$PagePaginationMetaToJson(PagePaginationMeta instance) =>
    <String, dynamic>{
      'page': instance.page,
      'limit': instance.limit,
      'total': instance.total,
      'totalPages': instance.totalPages,
    };

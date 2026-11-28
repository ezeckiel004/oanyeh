// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_report_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminReportListResponseCWProxy {
  AdminReportListResponse items(List<AdminReportSummaryView> items);

  AdminReportListResponse pagination(PagePaginationMeta pagination);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminReportListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminReportListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminReportListResponse call({
    List<AdminReportSummaryView> items,
    PagePaginationMeta pagination,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminReportListResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminReportListResponse.copyWith.fieldName(...)`
class _$AdminReportListResponseCWProxyImpl
    implements _$AdminReportListResponseCWProxy {
  const _$AdminReportListResponseCWProxyImpl(this._value);

  final AdminReportListResponse _value;

  @override
  AdminReportListResponse items(List<AdminReportSummaryView> items) =>
      this(items: items);

  @override
  AdminReportListResponse pagination(PagePaginationMeta pagination) =>
      this(pagination: pagination);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminReportListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminReportListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminReportListResponse call({
    Object? items = const $CopyWithPlaceholder(),
    Object? pagination = const $CopyWithPlaceholder(),
  }) {
    return AdminReportListResponse(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AdminReportSummaryView>,
      pagination: pagination == const $CopyWithPlaceholder()
          ? _value.pagination
          // ignore: cast_nullable_to_non_nullable
          : pagination as PagePaginationMeta,
    );
  }
}

extension $AdminReportListResponseCopyWith on AdminReportListResponse {
  /// Returns a callable class that can be used as follows: `instanceOfAdminReportListResponse.copyWith(...)` or like so:`instanceOfAdminReportListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminReportListResponseCWProxy get copyWith =>
      _$AdminReportListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminReportListResponse _$AdminReportListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminReportListResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items', 'pagination']);
  final val = AdminReportListResponse(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map(
            (e) => AdminReportSummaryView.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
    pagination: $checkedConvert(
      'pagination',
      (v) => PagePaginationMeta.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$AdminReportListResponseToJson(
  AdminReportListResponse instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'pagination': instance.pagination.toJson(),
};

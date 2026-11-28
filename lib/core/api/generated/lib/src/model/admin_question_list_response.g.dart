// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_question_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminQuestionListResponseCWProxy {
  AdminQuestionListResponse items(List<AdminQuestionView> items);

  AdminQuestionListResponse pagination(PagePaginationMeta pagination);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminQuestionListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminQuestionListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminQuestionListResponse call({
    List<AdminQuestionView> items,
    PagePaginationMeta pagination,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminQuestionListResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminQuestionListResponse.copyWith.fieldName(...)`
class _$AdminQuestionListResponseCWProxyImpl
    implements _$AdminQuestionListResponseCWProxy {
  const _$AdminQuestionListResponseCWProxyImpl(this._value);

  final AdminQuestionListResponse _value;

  @override
  AdminQuestionListResponse items(List<AdminQuestionView> items) =>
      this(items: items);

  @override
  AdminQuestionListResponse pagination(PagePaginationMeta pagination) =>
      this(pagination: pagination);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminQuestionListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminQuestionListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminQuestionListResponse call({
    Object? items = const $CopyWithPlaceholder(),
    Object? pagination = const $CopyWithPlaceholder(),
  }) {
    return AdminQuestionListResponse(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AdminQuestionView>,
      pagination: pagination == const $CopyWithPlaceholder()
          ? _value.pagination
          // ignore: cast_nullable_to_non_nullable
          : pagination as PagePaginationMeta,
    );
  }
}

extension $AdminQuestionListResponseCopyWith on AdminQuestionListResponse {
  /// Returns a callable class that can be used as follows: `instanceOfAdminQuestionListResponse.copyWith(...)` or like so:`instanceOfAdminQuestionListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminQuestionListResponseCWProxy get copyWith =>
      _$AdminQuestionListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminQuestionListResponse _$AdminQuestionListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminQuestionListResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items', 'pagination']);
  final val = AdminQuestionListResponse(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => AdminQuestionView.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    pagination: $checkedConvert(
      'pagination',
      (v) => PagePaginationMeta.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$AdminQuestionListResponseToJson(
  AdminQuestionListResponse instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'pagination': instance.pagination.toJson(),
};

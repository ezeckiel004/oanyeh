// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ConversationListResponseCWProxy {
  ConversationListResponse items(List<ConversationListItemView> items);

  ConversationListResponse pagination(PagePaginationMeta pagination);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ConversationListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ConversationListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  ConversationListResponse call({
    List<ConversationListItemView> items,
    PagePaginationMeta pagination,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfConversationListResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfConversationListResponse.copyWith.fieldName(...)`
class _$ConversationListResponseCWProxyImpl
    implements _$ConversationListResponseCWProxy {
  const _$ConversationListResponseCWProxyImpl(this._value);

  final ConversationListResponse _value;

  @override
  ConversationListResponse items(List<ConversationListItemView> items) =>
      this(items: items);

  @override
  ConversationListResponse pagination(PagePaginationMeta pagination) =>
      this(pagination: pagination);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ConversationListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ConversationListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  ConversationListResponse call({
    Object? items = const $CopyWithPlaceholder(),
    Object? pagination = const $CopyWithPlaceholder(),
  }) {
    return ConversationListResponse(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<ConversationListItemView>,
      pagination: pagination == const $CopyWithPlaceholder()
          ? _value.pagination
          // ignore: cast_nullable_to_non_nullable
          : pagination as PagePaginationMeta,
    );
  }
}

extension $ConversationListResponseCopyWith on ConversationListResponse {
  /// Returns a callable class that can be used as follows: `instanceOfConversationListResponse.copyWith(...)` or like so:`instanceOfConversationListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ConversationListResponseCWProxy get copyWith =>
      _$ConversationListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConversationListResponse _$ConversationListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ConversationListResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items', 'pagination']);
  final val = ConversationListResponse(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map(
            (e) => ConversationListItemView.fromJson(e as Map<String, dynamic>),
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

Map<String, dynamic> _$ConversationListResponseToJson(
  ConversationListResponse instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'pagination': instance.pagination.toJson(),
};

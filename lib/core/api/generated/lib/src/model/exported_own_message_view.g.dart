// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exported_own_message_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ExportedOwnMessageViewCWProxy {
  ExportedOwnMessageView conversationId(String conversationId);

  ExportedOwnMessageView body(String body);

  ExportedOwnMessageView createdAt(DateTime createdAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ExportedOwnMessageView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ExportedOwnMessageView(...).copyWith(id: 12, name: "My name")
  /// ````
  ExportedOwnMessageView call({
    String conversationId,
    String body,
    DateTime createdAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfExportedOwnMessageView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfExportedOwnMessageView.copyWith.fieldName(...)`
class _$ExportedOwnMessageViewCWProxyImpl
    implements _$ExportedOwnMessageViewCWProxy {
  const _$ExportedOwnMessageViewCWProxyImpl(this._value);

  final ExportedOwnMessageView _value;

  @override
  ExportedOwnMessageView conversationId(String conversationId) =>
      this(conversationId: conversationId);

  @override
  ExportedOwnMessageView body(String body) => this(body: body);

  @override
  ExportedOwnMessageView createdAt(DateTime createdAt) =>
      this(createdAt: createdAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ExportedOwnMessageView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ExportedOwnMessageView(...).copyWith(id: 12, name: "My name")
  /// ````
  ExportedOwnMessageView call({
    Object? conversationId = const $CopyWithPlaceholder(),
    Object? body = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return ExportedOwnMessageView(
      conversationId: conversationId == const $CopyWithPlaceholder()
          ? _value.conversationId
          // ignore: cast_nullable_to_non_nullable
          : conversationId as String,
      body: body == const $CopyWithPlaceholder()
          ? _value.body
          // ignore: cast_nullable_to_non_nullable
          : body as String,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $ExportedOwnMessageViewCopyWith on ExportedOwnMessageView {
  /// Returns a callable class that can be used as follows: `instanceOfExportedOwnMessageView.copyWith(...)` or like so:`instanceOfExportedOwnMessageView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ExportedOwnMessageViewCWProxy get copyWith =>
      _$ExportedOwnMessageViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExportedOwnMessageView _$ExportedOwnMessageViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ExportedOwnMessageView', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['conversationId', 'body', 'createdAt']);
  final val = ExportedOwnMessageView(
    conversationId: $checkedConvert('conversationId', (v) => v as String),
    body: $checkedConvert('body', (v) => v as String),
    createdAt: $checkedConvert('createdAt', (v) => DateTime.parse(v as String)),
  );
  return val;
});

Map<String, dynamic> _$ExportedOwnMessageViewToJson(
  ExportedOwnMessageView instance,
) => <String, dynamic>{
  'conversationId': instance.conversationId,
  'body': instance.body,
  'createdAt': instance.createdAt.toIso8601String(),
};

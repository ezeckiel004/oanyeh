// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reference_item.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ReferenceItemCWProxy {
  ReferenceItem key(String key);

  ReferenceItem label(String label);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ReferenceItem(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ReferenceItem(...).copyWith(id: 12, name: "My name")
  /// ````
  ReferenceItem call({String key, String label});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfReferenceItem.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfReferenceItem.copyWith.fieldName(...)`
class _$ReferenceItemCWProxyImpl implements _$ReferenceItemCWProxy {
  const _$ReferenceItemCWProxyImpl(this._value);

  final ReferenceItem _value;

  @override
  ReferenceItem key(String key) => this(key: key);

  @override
  ReferenceItem label(String label) => this(label: label);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ReferenceItem(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ReferenceItem(...).copyWith(id: 12, name: "My name")
  /// ````
  ReferenceItem call({
    Object? key = const $CopyWithPlaceholder(),
    Object? label = const $CopyWithPlaceholder(),
  }) {
    return ReferenceItem(
      key: key == const $CopyWithPlaceholder()
          ? _value.key
          // ignore: cast_nullable_to_non_nullable
          : key as String,
      label: label == const $CopyWithPlaceholder()
          ? _value.label
          // ignore: cast_nullable_to_non_nullable
          : label as String,
    );
  }
}

extension $ReferenceItemCopyWith on ReferenceItem {
  /// Returns a callable class that can be used as follows: `instanceOfReferenceItem.copyWith(...)` or like so:`instanceOfReferenceItem.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ReferenceItemCWProxy get copyWith => _$ReferenceItemCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReferenceItem _$ReferenceItemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ReferenceItem', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['key', 'label']);
      final val = ReferenceItem(
        key: $checkedConvert('key', (v) => v as String),
        label: $checkedConvert('label', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$ReferenceItemToJson(ReferenceItem instance) =>
    <String, dynamic>{'key': instance.key, 'label': instance.label};

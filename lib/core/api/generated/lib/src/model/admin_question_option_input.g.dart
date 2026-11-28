// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_question_option_input.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminQuestionOptionInputCWProxy {
  AdminQuestionOptionInput optionKey(String optionKey);

  AdminQuestionOptionInput label(String label);

  AdminQuestionOptionInput orderIndex(int orderIndex);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminQuestionOptionInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminQuestionOptionInput(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminQuestionOptionInput call({
    String optionKey,
    String label,
    int orderIndex,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminQuestionOptionInput.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminQuestionOptionInput.copyWith.fieldName(...)`
class _$AdminQuestionOptionInputCWProxyImpl
    implements _$AdminQuestionOptionInputCWProxy {
  const _$AdminQuestionOptionInputCWProxyImpl(this._value);

  final AdminQuestionOptionInput _value;

  @override
  AdminQuestionOptionInput optionKey(String optionKey) =>
      this(optionKey: optionKey);

  @override
  AdminQuestionOptionInput label(String label) => this(label: label);

  @override
  AdminQuestionOptionInput orderIndex(int orderIndex) =>
      this(orderIndex: orderIndex);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminQuestionOptionInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminQuestionOptionInput(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminQuestionOptionInput call({
    Object? optionKey = const $CopyWithPlaceholder(),
    Object? label = const $CopyWithPlaceholder(),
    Object? orderIndex = const $CopyWithPlaceholder(),
  }) {
    return AdminQuestionOptionInput(
      optionKey: optionKey == const $CopyWithPlaceholder()
          ? _value.optionKey
          // ignore: cast_nullable_to_non_nullable
          : optionKey as String,
      label: label == const $CopyWithPlaceholder()
          ? _value.label
          // ignore: cast_nullable_to_non_nullable
          : label as String,
      orderIndex: orderIndex == const $CopyWithPlaceholder()
          ? _value.orderIndex
          // ignore: cast_nullable_to_non_nullable
          : orderIndex as int,
    );
  }
}

extension $AdminQuestionOptionInputCopyWith on AdminQuestionOptionInput {
  /// Returns a callable class that can be used as follows: `instanceOfAdminQuestionOptionInput.copyWith(...)` or like so:`instanceOfAdminQuestionOptionInput.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminQuestionOptionInputCWProxy get copyWith =>
      _$AdminQuestionOptionInputCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminQuestionOptionInput _$AdminQuestionOptionInputFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminQuestionOptionInput', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['optionKey', 'label', 'orderIndex']);
  final val = AdminQuestionOptionInput(
    optionKey: $checkedConvert('optionKey', (v) => v as String),
    label: $checkedConvert('label', (v) => v as String),
    orderIndex: $checkedConvert('orderIndex', (v) => (v as num).toInt()),
  );
  return val;
});

Map<String, dynamic> _$AdminQuestionOptionInputToJson(
  AdminQuestionOptionInput instance,
) => <String, dynamic>{
  'optionKey': instance.optionKey,
  'label': instance.label,
  'orderIndex': instance.orderIndex,
};

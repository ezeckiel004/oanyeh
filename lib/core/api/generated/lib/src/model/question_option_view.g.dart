// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_option_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$QuestionOptionViewCWProxy {
  QuestionOptionView optionKey(String optionKey);

  QuestionOptionView label(String label);

  QuestionOptionView orderIndex(int orderIndex);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `QuestionOptionView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// QuestionOptionView(...).copyWith(id: 12, name: "My name")
  /// ````
  QuestionOptionView call({String optionKey, String label, int orderIndex});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfQuestionOptionView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfQuestionOptionView.copyWith.fieldName(...)`
class _$QuestionOptionViewCWProxyImpl implements _$QuestionOptionViewCWProxy {
  const _$QuestionOptionViewCWProxyImpl(this._value);

  final QuestionOptionView _value;

  @override
  QuestionOptionView optionKey(String optionKey) => this(optionKey: optionKey);

  @override
  QuestionOptionView label(String label) => this(label: label);

  @override
  QuestionOptionView orderIndex(int orderIndex) => this(orderIndex: orderIndex);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `QuestionOptionView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// QuestionOptionView(...).copyWith(id: 12, name: "My name")
  /// ````
  QuestionOptionView call({
    Object? optionKey = const $CopyWithPlaceholder(),
    Object? label = const $CopyWithPlaceholder(),
    Object? orderIndex = const $CopyWithPlaceholder(),
  }) {
    return QuestionOptionView(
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

extension $QuestionOptionViewCopyWith on QuestionOptionView {
  /// Returns a callable class that can be used as follows: `instanceOfQuestionOptionView.copyWith(...)` or like so:`instanceOfQuestionOptionView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$QuestionOptionViewCWProxy get copyWith =>
      _$QuestionOptionViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionOptionView _$QuestionOptionViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('QuestionOptionView', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['optionKey', 'label', 'orderIndex'],
      );
      final val = QuestionOptionView(
        optionKey: $checkedConvert('optionKey', (v) => v as String),
        label: $checkedConvert('label', (v) => v as String),
        orderIndex: $checkedConvert('orderIndex', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$QuestionOptionViewToJson(QuestionOptionView instance) =>
    <String, dynamic>{
      'optionKey': instance.optionKey,
      'label': instance.label,
      'orderIndex': instance.orderIndex,
    };

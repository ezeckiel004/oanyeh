// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_question_variant_input.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminQuestionVariantInputCWProxy {
  AdminQuestionVariantInput promptText(String promptText);

  AdminQuestionVariantInput helperText(String? helperText);

  AdminQuestionVariantInput options(List<AdminQuestionOptionInput> options);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminQuestionVariantInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminQuestionVariantInput(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminQuestionVariantInput call({
    String promptText,
    String? helperText,
    List<AdminQuestionOptionInput> options,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminQuestionVariantInput.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminQuestionVariantInput.copyWith.fieldName(...)`
class _$AdminQuestionVariantInputCWProxyImpl
    implements _$AdminQuestionVariantInputCWProxy {
  const _$AdminQuestionVariantInputCWProxyImpl(this._value);

  final AdminQuestionVariantInput _value;

  @override
  AdminQuestionVariantInput promptText(String promptText) =>
      this(promptText: promptText);

  @override
  AdminQuestionVariantInput helperText(String? helperText) =>
      this(helperText: helperText);

  @override
  AdminQuestionVariantInput options(List<AdminQuestionOptionInput> options) =>
      this(options: options);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminQuestionVariantInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminQuestionVariantInput(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminQuestionVariantInput call({
    Object? promptText = const $CopyWithPlaceholder(),
    Object? helperText = const $CopyWithPlaceholder(),
    Object? options = const $CopyWithPlaceholder(),
  }) {
    return AdminQuestionVariantInput(
      promptText: promptText == const $CopyWithPlaceholder()
          ? _value.promptText
          // ignore: cast_nullable_to_non_nullable
          : promptText as String,
      helperText: helperText == const $CopyWithPlaceholder()
          ? _value.helperText
          // ignore: cast_nullable_to_non_nullable
          : helperText as String?,
      options: options == const $CopyWithPlaceholder()
          ? _value.options
          // ignore: cast_nullable_to_non_nullable
          : options as List<AdminQuestionOptionInput>,
    );
  }
}

extension $AdminQuestionVariantInputCopyWith on AdminQuestionVariantInput {
  /// Returns a callable class that can be used as follows: `instanceOfAdminQuestionVariantInput.copyWith(...)` or like so:`instanceOfAdminQuestionVariantInput.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminQuestionVariantInputCWProxy get copyWith =>
      _$AdminQuestionVariantInputCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminQuestionVariantInput _$AdminQuestionVariantInputFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminQuestionVariantInput', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['promptText', 'options']);
  final val = AdminQuestionVariantInput(
    promptText: $checkedConvert('promptText', (v) => v as String),
    helperText: $checkedConvert('helperText', (v) => v as String?),
    options: $checkedConvert(
      'options',
      (v) => (v as List<dynamic>)
          .map(
            (e) => AdminQuestionOptionInput.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$AdminQuestionVariantInputToJson(
  AdminQuestionVariantInput instance,
) => <String, dynamic>{
  'promptText': instance.promptText,
  'helperText': ?instance.helperText,
  'options': instance.options.map((e) => e.toJson()).toList(),
};

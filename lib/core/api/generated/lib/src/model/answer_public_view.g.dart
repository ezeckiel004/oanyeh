// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'answer_public_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AnswerPublicViewCWProxy {
  AnswerPublicView answerId(String answerId);

  AnswerPublicView selectedOptionKey(String? selectedOptionKey);

  AnswerPublicView selectedOptionLabel(String? selectedOptionLabel);

  AnswerPublicView textResponse(String? textResponse);

  AnswerPublicView submittedAt(DateTime submittedAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AnswerPublicView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AnswerPublicView(...).copyWith(id: 12, name: "My name")
  /// ````
  AnswerPublicView call({
    String answerId,
    String? selectedOptionKey,
    String? selectedOptionLabel,
    String? textResponse,
    DateTime submittedAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAnswerPublicView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAnswerPublicView.copyWith.fieldName(...)`
class _$AnswerPublicViewCWProxyImpl implements _$AnswerPublicViewCWProxy {
  const _$AnswerPublicViewCWProxyImpl(this._value);

  final AnswerPublicView _value;

  @override
  AnswerPublicView answerId(String answerId) => this(answerId: answerId);

  @override
  AnswerPublicView selectedOptionKey(String? selectedOptionKey) =>
      this(selectedOptionKey: selectedOptionKey);

  @override
  AnswerPublicView selectedOptionLabel(String? selectedOptionLabel) =>
      this(selectedOptionLabel: selectedOptionLabel);

  @override
  AnswerPublicView textResponse(String? textResponse) =>
      this(textResponse: textResponse);

  @override
  AnswerPublicView submittedAt(DateTime submittedAt) =>
      this(submittedAt: submittedAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AnswerPublicView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AnswerPublicView(...).copyWith(id: 12, name: "My name")
  /// ````
  AnswerPublicView call({
    Object? answerId = const $CopyWithPlaceholder(),
    Object? selectedOptionKey = const $CopyWithPlaceholder(),
    Object? selectedOptionLabel = const $CopyWithPlaceholder(),
    Object? textResponse = const $CopyWithPlaceholder(),
    Object? submittedAt = const $CopyWithPlaceholder(),
  }) {
    return AnswerPublicView(
      answerId: answerId == const $CopyWithPlaceholder()
          ? _value.answerId
          // ignore: cast_nullable_to_non_nullable
          : answerId as String,
      selectedOptionKey: selectedOptionKey == const $CopyWithPlaceholder()
          ? _value.selectedOptionKey
          // ignore: cast_nullable_to_non_nullable
          : selectedOptionKey as String?,
      selectedOptionLabel: selectedOptionLabel == const $CopyWithPlaceholder()
          ? _value.selectedOptionLabel
          // ignore: cast_nullable_to_non_nullable
          : selectedOptionLabel as String?,
      textResponse: textResponse == const $CopyWithPlaceholder()
          ? _value.textResponse
          // ignore: cast_nullable_to_non_nullable
          : textResponse as String?,
      submittedAt: submittedAt == const $CopyWithPlaceholder()
          ? _value.submittedAt
          // ignore: cast_nullable_to_non_nullable
          : submittedAt as DateTime,
    );
  }
}

extension $AnswerPublicViewCopyWith on AnswerPublicView {
  /// Returns a callable class that can be used as follows: `instanceOfAnswerPublicView.copyWith(...)` or like so:`instanceOfAnswerPublicView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AnswerPublicViewCWProxy get copyWith => _$AnswerPublicViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AnswerPublicView _$AnswerPublicViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AnswerPublicView', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['answerId', 'submittedAt']);
      final val = AnswerPublicView(
        answerId: $checkedConvert('answerId', (v) => v as String),
        selectedOptionKey: $checkedConvert(
          'selectedOptionKey',
          (v) => v as String?,
        ),
        selectedOptionLabel: $checkedConvert(
          'selectedOptionLabel',
          (v) => v as String?,
        ),
        textResponse: $checkedConvert('textResponse', (v) => v as String?),
        submittedAt: $checkedConvert(
          'submittedAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AnswerPublicViewToJson(AnswerPublicView instance) =>
    <String, dynamic>{
      'answerId': instance.answerId,
      'selectedOptionKey': ?instance.selectedOptionKey,
      'selectedOptionLabel': ?instance.selectedOptionLabel,
      'textResponse': ?instance.textResponse,
      'submittedAt': instance.submittedAt.toIso8601String(),
    };

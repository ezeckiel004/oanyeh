// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exported_own_answer_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ExportedOwnAnswerViewCWProxy {
  ExportedOwnAnswerView journeyId(String journeyId);

  ExportedOwnAnswerView tierNumber(int tierNumber);

  ExportedOwnAnswerView promptText(String promptText);

  ExportedOwnAnswerView selectedOptionLabel(String? selectedOptionLabel);

  ExportedOwnAnswerView textResponse(String? textResponse);

  ExportedOwnAnswerView submittedAt(DateTime submittedAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ExportedOwnAnswerView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ExportedOwnAnswerView(...).copyWith(id: 12, name: "My name")
  /// ````
  ExportedOwnAnswerView call({
    String journeyId,
    int tierNumber,
    String promptText,
    String? selectedOptionLabel,
    String? textResponse,
    DateTime submittedAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfExportedOwnAnswerView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfExportedOwnAnswerView.copyWith.fieldName(...)`
class _$ExportedOwnAnswerViewCWProxyImpl
    implements _$ExportedOwnAnswerViewCWProxy {
  const _$ExportedOwnAnswerViewCWProxyImpl(this._value);

  final ExportedOwnAnswerView _value;

  @override
  ExportedOwnAnswerView journeyId(String journeyId) =>
      this(journeyId: journeyId);

  @override
  ExportedOwnAnswerView tierNumber(int tierNumber) =>
      this(tierNumber: tierNumber);

  @override
  ExportedOwnAnswerView promptText(String promptText) =>
      this(promptText: promptText);

  @override
  ExportedOwnAnswerView selectedOptionLabel(String? selectedOptionLabel) =>
      this(selectedOptionLabel: selectedOptionLabel);

  @override
  ExportedOwnAnswerView textResponse(String? textResponse) =>
      this(textResponse: textResponse);

  @override
  ExportedOwnAnswerView submittedAt(DateTime submittedAt) =>
      this(submittedAt: submittedAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ExportedOwnAnswerView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ExportedOwnAnswerView(...).copyWith(id: 12, name: "My name")
  /// ````
  ExportedOwnAnswerView call({
    Object? journeyId = const $CopyWithPlaceholder(),
    Object? tierNumber = const $CopyWithPlaceholder(),
    Object? promptText = const $CopyWithPlaceholder(),
    Object? selectedOptionLabel = const $CopyWithPlaceholder(),
    Object? textResponse = const $CopyWithPlaceholder(),
    Object? submittedAt = const $CopyWithPlaceholder(),
  }) {
    return ExportedOwnAnswerView(
      journeyId: journeyId == const $CopyWithPlaceholder()
          ? _value.journeyId
          // ignore: cast_nullable_to_non_nullable
          : journeyId as String,
      tierNumber: tierNumber == const $CopyWithPlaceholder()
          ? _value.tierNumber
          // ignore: cast_nullable_to_non_nullable
          : tierNumber as int,
      promptText: promptText == const $CopyWithPlaceholder()
          ? _value.promptText
          // ignore: cast_nullable_to_non_nullable
          : promptText as String,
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

extension $ExportedOwnAnswerViewCopyWith on ExportedOwnAnswerView {
  /// Returns a callable class that can be used as follows: `instanceOfExportedOwnAnswerView.copyWith(...)` or like so:`instanceOfExportedOwnAnswerView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ExportedOwnAnswerViewCWProxy get copyWith =>
      _$ExportedOwnAnswerViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExportedOwnAnswerView _$ExportedOwnAnswerViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ExportedOwnAnswerView', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'journeyId',
      'tierNumber',
      'promptText',
      'submittedAt',
    ],
  );
  final val = ExportedOwnAnswerView(
    journeyId: $checkedConvert('journeyId', (v) => v as String),
    tierNumber: $checkedConvert('tierNumber', (v) => (v as num).toInt()),
    promptText: $checkedConvert('promptText', (v) => v as String),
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

Map<String, dynamic> _$ExportedOwnAnswerViewToJson(
  ExportedOwnAnswerView instance,
) => <String, dynamic>{
  'journeyId': instance.journeyId,
  'tierNumber': instance.tierNumber,
  'promptText': instance.promptText,
  'selectedOptionLabel': ?instance.selectedOptionLabel,
  'textResponse': ?instance.textResponse,
  'submittedAt': instance.submittedAt.toIso8601String(),
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_answer_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SubmitAnswerRequestCWProxy {
  SubmitAnswerRequest selectedOptionKey(String? selectedOptionKey);

  SubmitAnswerRequest textResponse(String? textResponse);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `SubmitAnswerRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// SubmitAnswerRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  SubmitAnswerRequest call({String? selectedOptionKey, String? textResponse});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfSubmitAnswerRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfSubmitAnswerRequest.copyWith.fieldName(...)`
class _$SubmitAnswerRequestCWProxyImpl implements _$SubmitAnswerRequestCWProxy {
  const _$SubmitAnswerRequestCWProxyImpl(this._value);

  final SubmitAnswerRequest _value;

  @override
  SubmitAnswerRequest selectedOptionKey(String? selectedOptionKey) =>
      this(selectedOptionKey: selectedOptionKey);

  @override
  SubmitAnswerRequest textResponse(String? textResponse) =>
      this(textResponse: textResponse);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `SubmitAnswerRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// SubmitAnswerRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  SubmitAnswerRequest call({
    Object? selectedOptionKey = const $CopyWithPlaceholder(),
    Object? textResponse = const $CopyWithPlaceholder(),
  }) {
    return SubmitAnswerRequest(
      selectedOptionKey: selectedOptionKey == const $CopyWithPlaceholder()
          ? _value.selectedOptionKey
          // ignore: cast_nullable_to_non_nullable
          : selectedOptionKey as String?,
      textResponse: textResponse == const $CopyWithPlaceholder()
          ? _value.textResponse
          // ignore: cast_nullable_to_non_nullable
          : textResponse as String?,
    );
  }
}

extension $SubmitAnswerRequestCopyWith on SubmitAnswerRequest {
  /// Returns a callable class that can be used as follows: `instanceOfSubmitAnswerRequest.copyWith(...)` or like so:`instanceOfSubmitAnswerRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SubmitAnswerRequestCWProxy get copyWith =>
      _$SubmitAnswerRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitAnswerRequest _$SubmitAnswerRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SubmitAnswerRequest', json, ($checkedConvert) {
      final val = SubmitAnswerRequest(
        selectedOptionKey: $checkedConvert(
          'selectedOptionKey',
          (v) => v as String?,
        ),
        textResponse: $checkedConvert('textResponse', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$SubmitAnswerRequestToJson(
  SubmitAnswerRequest instance,
) => <String, dynamic>{
  'selectedOptionKey': ?instance.selectedOptionKey,
  'textResponse': ?instance.textResponse,
};

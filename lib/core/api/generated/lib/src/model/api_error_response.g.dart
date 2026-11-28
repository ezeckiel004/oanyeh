// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ApiErrorResponseCWProxy {
  ApiErrorResponse statusCode(int statusCode);

  ApiErrorResponse errorCode(String errorCode);

  ApiErrorResponse message(String message);

  ApiErrorResponse details(Map<String, Object>? details);

  ApiErrorResponse timestamp(DateTime timestamp);

  ApiErrorResponse requestId(String requestId);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ApiErrorResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ApiErrorResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  ApiErrorResponse call({
    int statusCode,
    String errorCode,
    String message,
    Map<String, Object>? details,
    DateTime timestamp,
    String requestId,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfApiErrorResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfApiErrorResponse.copyWith.fieldName(...)`
class _$ApiErrorResponseCWProxyImpl implements _$ApiErrorResponseCWProxy {
  const _$ApiErrorResponseCWProxyImpl(this._value);

  final ApiErrorResponse _value;

  @override
  ApiErrorResponse statusCode(int statusCode) => this(statusCode: statusCode);

  @override
  ApiErrorResponse errorCode(String errorCode) => this(errorCode: errorCode);

  @override
  ApiErrorResponse message(String message) => this(message: message);

  @override
  ApiErrorResponse details(Map<String, Object>? details) =>
      this(details: details);

  @override
  ApiErrorResponse timestamp(DateTime timestamp) => this(timestamp: timestamp);

  @override
  ApiErrorResponse requestId(String requestId) => this(requestId: requestId);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ApiErrorResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ApiErrorResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  ApiErrorResponse call({
    Object? statusCode = const $CopyWithPlaceholder(),
    Object? errorCode = const $CopyWithPlaceholder(),
    Object? message = const $CopyWithPlaceholder(),
    Object? details = const $CopyWithPlaceholder(),
    Object? timestamp = const $CopyWithPlaceholder(),
    Object? requestId = const $CopyWithPlaceholder(),
  }) {
    return ApiErrorResponse(
      statusCode: statusCode == const $CopyWithPlaceholder()
          ? _value.statusCode
          // ignore: cast_nullable_to_non_nullable
          : statusCode as int,
      errorCode: errorCode == const $CopyWithPlaceholder()
          ? _value.errorCode
          // ignore: cast_nullable_to_non_nullable
          : errorCode as String,
      message: message == const $CopyWithPlaceholder()
          ? _value.message
          // ignore: cast_nullable_to_non_nullable
          : message as String,
      details: details == const $CopyWithPlaceholder()
          ? _value.details
          // ignore: cast_nullable_to_non_nullable
          : details as Map<String, Object>?,
      timestamp: timestamp == const $CopyWithPlaceholder()
          ? _value.timestamp
          // ignore: cast_nullable_to_non_nullable
          : timestamp as DateTime,
      requestId: requestId == const $CopyWithPlaceholder()
          ? _value.requestId
          // ignore: cast_nullable_to_non_nullable
          : requestId as String,
    );
  }
}

extension $ApiErrorResponseCopyWith on ApiErrorResponse {
  /// Returns a callable class that can be used as follows: `instanceOfApiErrorResponse.copyWith(...)` or like so:`instanceOfApiErrorResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ApiErrorResponseCWProxy get copyWith => _$ApiErrorResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiErrorResponse _$ApiErrorResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ApiErrorResponse', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'statusCode',
      'errorCode',
      'message',
      'timestamp',
      'requestId',
    ],
  );
  final val = ApiErrorResponse(
    statusCode: $checkedConvert('statusCode', (v) => (v as num).toInt()),
    errorCode: $checkedConvert('errorCode', (v) => v as String),
    message: $checkedConvert('message', (v) => v as String),
    details: $checkedConvert(
      'details',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    timestamp: $checkedConvert('timestamp', (v) => DateTime.parse(v as String)),
    requestId: $checkedConvert('requestId', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$ApiErrorResponseToJson(ApiErrorResponse instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'errorCode': instance.errorCode,
      'message': instance.message,
      'details': ?instance.details,
      'timestamp': instance.timestamp.toIso8601String(),
      'requestId': instance.requestId,
    };

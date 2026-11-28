// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$HealthResponseCWProxy {
  HealthResponse status(HealthResponseStatusEnum status);

  HealthResponse database(HealthResponseDatabaseEnum database);

  HealthResponse redis(HealthResponseRedisEnum redis);

  HealthResponse timestamp(DateTime timestamp);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `HealthResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// HealthResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  HealthResponse call({
    HealthResponseStatusEnum status,
    HealthResponseDatabaseEnum database,
    HealthResponseRedisEnum redis,
    DateTime timestamp,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfHealthResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfHealthResponse.copyWith.fieldName(...)`
class _$HealthResponseCWProxyImpl implements _$HealthResponseCWProxy {
  const _$HealthResponseCWProxyImpl(this._value);

  final HealthResponse _value;

  @override
  HealthResponse status(HealthResponseStatusEnum status) =>
      this(status: status);

  @override
  HealthResponse database(HealthResponseDatabaseEnum database) =>
      this(database: database);

  @override
  HealthResponse redis(HealthResponseRedisEnum redis) => this(redis: redis);

  @override
  HealthResponse timestamp(DateTime timestamp) => this(timestamp: timestamp);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `HealthResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// HealthResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  HealthResponse call({
    Object? status = const $CopyWithPlaceholder(),
    Object? database = const $CopyWithPlaceholder(),
    Object? redis = const $CopyWithPlaceholder(),
    Object? timestamp = const $CopyWithPlaceholder(),
  }) {
    return HealthResponse(
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as HealthResponseStatusEnum,
      database: database == const $CopyWithPlaceholder()
          ? _value.database
          // ignore: cast_nullable_to_non_nullable
          : database as HealthResponseDatabaseEnum,
      redis: redis == const $CopyWithPlaceholder()
          ? _value.redis
          // ignore: cast_nullable_to_non_nullable
          : redis as HealthResponseRedisEnum,
      timestamp: timestamp == const $CopyWithPlaceholder()
          ? _value.timestamp
          // ignore: cast_nullable_to_non_nullable
          : timestamp as DateTime,
    );
  }
}

extension $HealthResponseCopyWith on HealthResponse {
  /// Returns a callable class that can be used as follows: `instanceOfHealthResponse.copyWith(...)` or like so:`instanceOfHealthResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$HealthResponseCWProxy get copyWith => _$HealthResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthResponse _$HealthResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('HealthResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['status', 'database', 'redis', 'timestamp'],
      );
      final val = HealthResponse(
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(
            _$HealthResponseStatusEnumEnumMap,
            v,
            unknownValue: HealthResponseStatusEnum.unknownDefaultOpenApi,
          ),
        ),
        database: $checkedConvert(
          'database',
          (v) => $enumDecode(
            _$HealthResponseDatabaseEnumEnumMap,
            v,
            unknownValue: HealthResponseDatabaseEnum.unknownDefaultOpenApi,
          ),
        ),
        redis: $checkedConvert(
          'redis',
          (v) => $enumDecode(
            _$HealthResponseRedisEnumEnumMap,
            v,
            unknownValue: HealthResponseRedisEnum.unknownDefaultOpenApi,
          ),
        ),
        timestamp: $checkedConvert(
          'timestamp',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$HealthResponseToJson(HealthResponse instance) =>
    <String, dynamic>{
      'status': _$HealthResponseStatusEnumEnumMap[instance.status]!,
      'database': _$HealthResponseDatabaseEnumEnumMap[instance.database]!,
      'redis': _$HealthResponseRedisEnumEnumMap[instance.redis]!,
      'timestamp': instance.timestamp.toIso8601String(),
    };

const _$HealthResponseStatusEnumEnumMap = {
  HealthResponseStatusEnum.ok: 'ok',
  HealthResponseStatusEnum.degraded: 'degraded',
  HealthResponseStatusEnum.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$HealthResponseDatabaseEnumEnumMap = {
  HealthResponseDatabaseEnum.up: 'up',
  HealthResponseDatabaseEnum.down: 'down',
  HealthResponseDatabaseEnum.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$HealthResponseRedisEnumEnumMap = {
  HealthResponseRedisEnum.up: 'up',
  HealthResponseRedisEnum.down: 'down',
  HealthResponseRedisEnum.unknownDefaultOpenApi: 'unknown_default_open_api',
};

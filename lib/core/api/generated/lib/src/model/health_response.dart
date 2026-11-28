//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'health_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class HealthResponse {
  /// Returns a new [HealthResponse] instance.
  HealthResponse({

    required  this.status,

    required  this.database,

    required  this.redis,

    required  this.timestamp,
  });

  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: HealthResponseStatusEnum.unknownDefaultOpenApi,
  )


  final HealthResponseStatusEnum status;



  @JsonKey(
    
    name: r'database',
    required: true,
    includeIfNull: false,
  unknownEnumValue: HealthResponseDatabaseEnum.unknownDefaultOpenApi,
  )


  final HealthResponseDatabaseEnum database;



  @JsonKey(
    
    name: r'redis',
    required: true,
    includeIfNull: false,
  unknownEnumValue: HealthResponseRedisEnum.unknownDefaultOpenApi,
  )


  final HealthResponseRedisEnum redis;



  @JsonKey(
    
    name: r'timestamp',
    required: true,
    includeIfNull: false,
  )


  final DateTime timestamp;





    @override
    bool operator ==(Object other) => identical(this, other) || other is HealthResponse &&
      other.status == status &&
      other.database == database &&
      other.redis == redis &&
      other.timestamp == timestamp;

    @override
    int get hashCode =>
        status.hashCode +
        database.hashCode +
        redis.hashCode +
        timestamp.hashCode;

  factory HealthResponse.fromJson(Map<String, dynamic> json) => _$HealthResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HealthResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

enum HealthResponseStatusEnum {
@JsonValue(r'ok')
ok(r'ok'),
@JsonValue(r'degraded')
degraded(r'degraded'),
@JsonValue(r'unknown_default_open_api')
unknownDefaultOpenApi(r'unknown_default_open_api');

const HealthResponseStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


enum HealthResponseDatabaseEnum {
@JsonValue(r'up')
up(r'up'),
@JsonValue(r'down')
down(r'down'),
@JsonValue(r'unknown_default_open_api')
unknownDefaultOpenApi(r'unknown_default_open_api');

const HealthResponseDatabaseEnum(this.value);

final String value;

@override
String toString() => value;
}


enum HealthResponseRedisEnum {
@JsonValue(r'up')
up(r'up'),
@JsonValue(r'down')
down(r'down'),
@JsonValue(r'unknown_default_open_api')
unknownDefaultOpenApi(r'unknown_default_open_api');

const HealthResponseRedisEnum(this.value);

final String value;

@override
String toString() => value;
}



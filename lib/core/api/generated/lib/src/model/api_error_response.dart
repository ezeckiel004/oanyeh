//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_error_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ApiErrorResponse {
  /// Returns a new [ApiErrorResponse] instance.
  ApiErrorResponse({

    required  this.statusCode,

    required  this.errorCode,

    required  this.message,

     this.details,

    required  this.timestamp,

    required  this.requestId,
  });

  @JsonKey(
    
    name: r'statusCode',
    required: true,
    includeIfNull: false,
  )


  final int statusCode;



  @JsonKey(
    
    name: r'errorCode',
    required: true,
    includeIfNull: false,
  )


  final String errorCode;



  @JsonKey(
    
    name: r'message',
    required: true,
    includeIfNull: false,
  )


  final String message;



  @JsonKey(
    
    name: r'details',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? details;



  @JsonKey(
    
    name: r'timestamp',
    required: true,
    includeIfNull: false,
  )


  final DateTime timestamp;



  @JsonKey(
    
    name: r'requestId',
    required: true,
    includeIfNull: false,
  )


  final String requestId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ApiErrorResponse &&
      other.statusCode == statusCode &&
      other.errorCode == errorCode &&
      other.message == message &&
      other.details == details &&
      other.timestamp == timestamp &&
      other.requestId == requestId;

    @override
    int get hashCode =>
        statusCode.hashCode +
        errorCode.hashCode +
        message.hashCode +
        details.hashCode +
        timestamp.hashCode +
        requestId.hashCode;

  factory ApiErrorResponse.fromJson(Map<String, dynamic> json) => _$ApiErrorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


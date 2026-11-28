//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mark_read_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MarkReadRequest {
  /// Returns a new [MarkReadRequest] instance.
  MarkReadRequest({

    required  this.lastReadMessageId,
  });

  @JsonKey(
    
    name: r'lastReadMessageId',
    required: true,
    includeIfNull: false,
  )


  final String lastReadMessageId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MarkReadRequest &&
      other.lastReadMessageId == lastReadMessageId;

    @override
    int get hashCode =>
        lastReadMessageId.hashCode;

  factory MarkReadRequest.fromJson(Map<String, dynamic> json) => _$MarkReadRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MarkReadRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


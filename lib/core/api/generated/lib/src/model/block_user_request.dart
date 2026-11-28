//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'block_user_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BlockUserRequest {
  /// Returns a new [BlockUserRequest] instance.
  BlockUserRequest({

    required  this.blockedUserId,
  });

  @JsonKey(
    
    name: r'blockedUserId',
    required: true,
    includeIfNull: false,
  )


  final String blockedUserId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BlockUserRequest &&
      other.blockedUserId == blockedUserId;

    @override
    int get hashCode =>
        blockedUserId.hashCode;

  factory BlockUserRequest.fromJson(Map<String, dynamic> json) => _$BlockUserRequestFromJson(json);

  Map<String, dynamic> toJson() => _$BlockUserRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


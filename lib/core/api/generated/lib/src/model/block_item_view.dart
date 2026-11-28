//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'block_item_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BlockItemView {
  /// Returns a new [BlockItemView] instance.
  BlockItemView({

    required  this.blockedUserId,

    required  this.displayName,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'blockedUserId',
    required: true,
    includeIfNull: false,
  )


  final String blockedUserId;



  @JsonKey(
    
    name: r'displayName',
    required: true,
    includeIfNull: false,
  )


  final String displayName;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BlockItemView &&
      other.blockedUserId == blockedUserId &&
      other.displayName == displayName &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        blockedUserId.hashCode +
        displayName.hashCode +
        createdAt.hashCode;

  factory BlockItemView.fromJson(Map<String, dynamic> json) => _$BlockItemViewFromJson(json);

  Map<String, dynamic> toJson() => _$BlockItemViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


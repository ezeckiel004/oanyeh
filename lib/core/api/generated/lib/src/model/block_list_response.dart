//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/block_item_view.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'block_list_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BlockListResponse {
  /// Returns a new [BlockListResponse] instance.
  BlockListResponse({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<BlockItemView> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BlockListResponse &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory BlockListResponse.fromJson(Map<String, dynamic> json) => _$BlockListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BlockListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


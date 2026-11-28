//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reference_item.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReferenceItem {
  /// Returns a new [ReferenceItem] instance.
  ReferenceItem({

    required  this.key,

    required  this.label,
  });

  @JsonKey(
    
    name: r'key',
    required: true,
    includeIfNull: false,
  )


  final String key;



  @JsonKey(
    
    name: r'label',
    required: true,
    includeIfNull: false,
  )


  final String label;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ReferenceItem &&
      other.key == key &&
      other.label == label;

    @override
    int get hashCode =>
        key.hashCode +
        label.hashCode;

  factory ReferenceItem.fromJson(Map<String, dynamic> json) => _$ReferenceItemFromJson(json);

  Map<String, dynamic> toJson() => _$ReferenceItemToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


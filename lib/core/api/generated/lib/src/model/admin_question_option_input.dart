//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_question_option_input.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminQuestionOptionInput {
  /// Returns a new [AdminQuestionOptionInput] instance.
  AdminQuestionOptionInput({

    required  this.optionKey,

    required  this.label,

    required  this.orderIndex,
  });

  @JsonKey(
    
    name: r'optionKey',
    required: true,
    includeIfNull: false,
  )


  final String optionKey;



  @JsonKey(
    
    name: r'label',
    required: true,
    includeIfNull: false,
  )


  final String label;



          // minimum: 1
  @JsonKey(
    
    name: r'orderIndex',
    required: true,
    includeIfNull: false,
  )


  final int orderIndex;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminQuestionOptionInput &&
      other.optionKey == optionKey &&
      other.label == label &&
      other.orderIndex == orderIndex;

    @override
    int get hashCode =>
        optionKey.hashCode +
        label.hashCode +
        orderIndex.hashCode;

  factory AdminQuestionOptionInput.fromJson(Map<String, dynamic> json) => _$AdminQuestionOptionInputFromJson(json);

  Map<String, dynamic> toJson() => _$AdminQuestionOptionInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


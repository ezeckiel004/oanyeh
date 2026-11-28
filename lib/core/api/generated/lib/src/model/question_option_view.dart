//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'question_option_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class QuestionOptionView {
  /// Returns a new [QuestionOptionView] instance.
  QuestionOptionView({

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



  @JsonKey(
    
    name: r'orderIndex',
    required: true,
    includeIfNull: false,
  )


  final int orderIndex;





    @override
    bool operator ==(Object other) => identical(this, other) || other is QuestionOptionView &&
      other.optionKey == optionKey &&
      other.label == label &&
      other.orderIndex == orderIndex;

    @override
    int get hashCode =>
        optionKey.hashCode +
        label.hashCode +
        orderIndex.hashCode;

  factory QuestionOptionView.fromJson(Map<String, dynamic> json) => _$QuestionOptionViewFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionOptionViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


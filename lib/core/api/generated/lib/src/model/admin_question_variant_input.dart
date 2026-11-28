//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/admin_question_option_input.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_question_variant_input.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminQuestionVariantInput {
  /// Returns a new [AdminQuestionVariantInput] instance.
  AdminQuestionVariantInput({

    required  this.promptText,

     this.helperText,

    required  this.options,
  });

  @JsonKey(
    
    name: r'promptText',
    required: true,
    includeIfNull: false,
  )


  final String promptText;



  @JsonKey(
    
    name: r'helperText',
    required: false,
    includeIfNull: false,
  )


  final String? helperText;



  @JsonKey(
    
    name: r'options',
    required: true,
    includeIfNull: false,
  )


  final List<AdminQuestionOptionInput> options;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminQuestionVariantInput &&
      other.promptText == promptText &&
      other.helperText == helperText &&
      other.options == options;

    @override
    int get hashCode =>
        promptText.hashCode +
        (helperText == null ? 0 : helperText.hashCode) +
        options.hashCode;

  factory AdminQuestionVariantInput.fromJson(Map<String, dynamic> json) => _$AdminQuestionVariantInputFromJson(json);

  Map<String, dynamic> toJson() => _$AdminQuestionVariantInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


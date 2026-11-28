//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'answer_public_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AnswerPublicView {
  /// Returns a new [AnswerPublicView] instance.
  AnswerPublicView({

    required  this.answerId,

     this.selectedOptionKey,

     this.selectedOptionLabel,

     this.textResponse,

    required  this.submittedAt,
  });

  @JsonKey(
    
    name: r'answerId',
    required: true,
    includeIfNull: false,
  )


  final String answerId;



  @JsonKey(
    
    name: r'selectedOptionKey',
    required: false,
    includeIfNull: false,
  )


  final String? selectedOptionKey;



  @JsonKey(
    
    name: r'selectedOptionLabel',
    required: false,
    includeIfNull: false,
  )


  final String? selectedOptionLabel;



  @JsonKey(
    
    name: r'textResponse',
    required: false,
    includeIfNull: false,
  )


  final String? textResponse;



  @JsonKey(
    
    name: r'submittedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime submittedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AnswerPublicView &&
      other.answerId == answerId &&
      other.selectedOptionKey == selectedOptionKey &&
      other.selectedOptionLabel == selectedOptionLabel &&
      other.textResponse == textResponse &&
      other.submittedAt == submittedAt;

    @override
    int get hashCode =>
        answerId.hashCode +
        (selectedOptionKey == null ? 0 : selectedOptionKey.hashCode) +
        (selectedOptionLabel == null ? 0 : selectedOptionLabel.hashCode) +
        (textResponse == null ? 0 : textResponse.hashCode) +
        submittedAt.hashCode;

  factory AnswerPublicView.fromJson(Map<String, dynamic> json) => _$AnswerPublicViewFromJson(json);

  Map<String, dynamic> toJson() => _$AnswerPublicViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


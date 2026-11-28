//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exported_own_answer_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ExportedOwnAnswerView {
  /// Returns a new [ExportedOwnAnswerView] instance.
  ExportedOwnAnswerView({

    required  this.journeyId,

    required  this.tierNumber,

    required  this.promptText,

     this.selectedOptionLabel,

     this.textResponse,

    required  this.submittedAt,
  });

  @JsonKey(
    
    name: r'journeyId',
    required: true,
    includeIfNull: false,
  )


  final String journeyId;



  @JsonKey(
    
    name: r'tierNumber',
    required: true,
    includeIfNull: false,
  )


  final int tierNumber;



  @JsonKey(
    
    name: r'promptText',
    required: true,
    includeIfNull: false,
  )


  final String promptText;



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
    bool operator ==(Object other) => identical(this, other) || other is ExportedOwnAnswerView &&
      other.journeyId == journeyId &&
      other.tierNumber == tierNumber &&
      other.promptText == promptText &&
      other.selectedOptionLabel == selectedOptionLabel &&
      other.textResponse == textResponse &&
      other.submittedAt == submittedAt;

    @override
    int get hashCode =>
        journeyId.hashCode +
        tierNumber.hashCode +
        promptText.hashCode +
        (selectedOptionLabel == null ? 0 : selectedOptionLabel.hashCode) +
        (textResponse == null ? 0 : textResponse.hashCode) +
        submittedAt.hashCode;

  factory ExportedOwnAnswerView.fromJson(Map<String, dynamic> json) => _$ExportedOwnAnswerViewFromJson(json);

  Map<String, dynamic> toJson() => _$ExportedOwnAnswerViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


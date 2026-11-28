//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'submit_answer_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubmitAnswerRequest {
  /// Returns a new [SubmitAnswerRequest] instance.
  SubmitAnswerRequest({

     this.selectedOptionKey,

     this.textResponse,
  });

  @JsonKey(
    
    name: r'selectedOptionKey',
    required: false,
    includeIfNull: false,
  )


  final String? selectedOptionKey;



  @JsonKey(
    
    name: r'textResponse',
    required: false,
    includeIfNull: false,
  )


  final String? textResponse;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SubmitAnswerRequest &&
      other.selectedOptionKey == selectedOptionKey &&
      other.textResponse == textResponse;

    @override
    int get hashCode =>
        (selectedOptionKey == null ? 0 : selectedOptionKey.hashCode) +
        (textResponse == null ? 0 : textResponse.hashCode);

  factory SubmitAnswerRequest.fromJson(Map<String, dynamic> json) => _$SubmitAnswerRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SubmitAnswerRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


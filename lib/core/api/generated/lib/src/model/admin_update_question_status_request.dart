//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/question_status.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_update_question_status_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUpdateQuestionStatusRequest {
  /// Returns a new [AdminUpdateQuestionStatusRequest] instance.
  AdminUpdateQuestionStatusRequest({

    required  this.status,
  });

  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: QuestionStatus.unknownDefaultOpenApi,
  )


  final QuestionStatus status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUpdateQuestionStatusRequest &&
      other.status == status;

    @override
    int get hashCode =>
        status.hashCode;

  factory AdminUpdateQuestionStatusRequest.fromJson(Map<String, dynamic> json) => _$AdminUpdateQuestionStatusRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUpdateQuestionStatusRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/match_mode.dart';
import 'package:oanyeh_api/src/model/decision_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'submit_decision_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubmitDecisionRequest {
  /// Returns a new [SubmitDecisionRequest] instance.
  SubmitDecisionRequest({

    required  this.targetUserId,

    required  this.decision,

    required  this.mode,
  });

  @JsonKey(
    
    name: r'targetUserId',
    required: true,
    includeIfNull: false,
  )


  final String targetUserId;



  @JsonKey(
    
    name: r'decision',
    required: true,
    includeIfNull: false,
  unknownEnumValue: DecisionType.unknownDefaultOpenApi,
  )


  final DecisionType decision;



  @JsonKey(
    
    name: r'mode',
    required: true,
    includeIfNull: false,
  unknownEnumValue: MatchMode.unknownDefaultOpenApi,
  )


  final MatchMode mode;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SubmitDecisionRequest &&
      other.targetUserId == targetUserId &&
      other.decision == decision &&
      other.mode == mode;

    @override
    int get hashCode =>
        targetUserId.hashCode +
        decision.hashCode +
        mode.hashCode;

  factory SubmitDecisionRequest.fromJson(Map<String, dynamic> json) => _$SubmitDecisionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SubmitDecisionRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


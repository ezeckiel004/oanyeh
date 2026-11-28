//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/decision_type.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'submit_decision_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubmitDecisionResponse {
  /// Returns a new [SubmitDecisionResponse] instance.
  SubmitDecisionResponse({

    required  this.decision,

    required  this.isMutualMatch,

     this.matchId,

     this.journeyId,

     this.conversationId,
  });

  @JsonKey(
    
    name: r'decision',
    required: true,
    includeIfNull: false,
  unknownEnumValue: DecisionType.unknownDefaultOpenApi,
  )


  final DecisionType decision;



  @JsonKey(
    
    name: r'isMutualMatch',
    required: true,
    includeIfNull: false,
  )


  final bool isMutualMatch;



  @JsonKey(
    
    name: r'matchId',
    required: false,
    includeIfNull: false,
  )


  final String? matchId;



  @JsonKey(
    
    name: r'journeyId',
    required: false,
    includeIfNull: false,
  )


  final String? journeyId;



  @JsonKey(
    
    name: r'conversationId',
    required: false,
    includeIfNull: false,
  )


  final String? conversationId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SubmitDecisionResponse &&
      other.decision == decision &&
      other.isMutualMatch == isMutualMatch &&
      other.matchId == matchId &&
      other.journeyId == journeyId &&
      other.conversationId == conversationId;

    @override
    int get hashCode =>
        decision.hashCode +
        isMutualMatch.hashCode +
        (matchId == null ? 0 : matchId.hashCode) +
        (journeyId == null ? 0 : journeyId.hashCode) +
        (conversationId == null ? 0 : conversationId.hashCode);

  factory SubmitDecisionResponse.fromJson(Map<String, dynamic> json) => _$SubmitDecisionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SubmitDecisionResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/match_mode.dart';
import 'package:oanyeh_api/src/model/public_partner_profile_summary.dart';
import 'package:oanyeh_api/src/model/match_status.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'match_item_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MatchItemView {
  /// Returns a new [MatchItemView] instance.
  MatchItemView({

    required  this.matchId,

    required  this.journeyId,

    required  this.conversationId,

    required  this.effectiveMode,

    required  this.status,

    required  this.matchedAt,

    required  this.partner,
  });

  @JsonKey(
    
    name: r'matchId',
    required: true,
    includeIfNull: false,
  )


  final String matchId;



  @JsonKey(
    
    name: r'journeyId',
    required: true,
    includeIfNull: true,
  )


  final String? journeyId;



  @JsonKey(
    
    name: r'conversationId',
    required: true,
    includeIfNull: true,
  )


  final String? conversationId;



  @JsonKey(
    
    name: r'effectiveMode',
    required: true,
    includeIfNull: false,
  unknownEnumValue: MatchMode.unknownDefaultOpenApi,
  )


  final MatchMode effectiveMode;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: MatchStatus.unknownDefaultOpenApi,
  )


  final MatchStatus status;



  @JsonKey(
    
    name: r'matchedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime matchedAt;



  @JsonKey(
    
    name: r'partner',
    required: true,
    includeIfNull: false,
  )


  final PublicPartnerProfileSummary partner;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MatchItemView &&
      other.matchId == matchId &&
      other.journeyId == journeyId &&
      other.conversationId == conversationId &&
      other.effectiveMode == effectiveMode &&
      other.status == status &&
      other.matchedAt == matchedAt &&
      other.partner == partner;

    @override
    int get hashCode =>
        matchId.hashCode +
        (journeyId == null ? 0 : journeyId.hashCode) +
        (conversationId == null ? 0 : conversationId.hashCode) +
        effectiveMode.hashCode +
        status.hashCode +
        matchedAt.hashCode +
        partner.hashCode;

  factory MatchItemView.fromJson(Map<String, dynamic> json) => _$MatchItemViewFromJson(json);

  Map<String, dynamic> toJson() => _$MatchItemViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/summary_source.dart';
import 'package:oanyeh_api/src/model/summary_status.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tier_summary_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TierSummaryResponse {
  /// Returns a new [TierSummaryResponse] instance.
  TierSummaryResponse({

    required  this.journeyId,

    required  this.tierNumber,

    required  this.status,

    required  this.source_,

     this.headline,

     this.summaryText,

    required  this.sharedPoints,

    required  this.topicsToExplore,

    required  this.suggestedIcebreakers,

     this.convergencePercentage,

     this.generatedAt,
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
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: SummaryStatus.unknownDefaultOpenApi,
  )


  final SummaryStatus status;



  @JsonKey(
    
    name: r'source',
    required: true,
    includeIfNull: false,
  unknownEnumValue: SummarySource.unknownDefaultOpenApi,
  )


  final SummarySource source_;



  @JsonKey(
    
    name: r'headline',
    required: false,
    includeIfNull: false,
  )


  final String? headline;



  @JsonKey(
    
    name: r'summaryText',
    required: false,
    includeIfNull: false,
  )


  final String? summaryText;



  @JsonKey(
    
    name: r'sharedPoints',
    required: true,
    includeIfNull: false,
  )


  final List<String> sharedPoints;



  @JsonKey(
    
    name: r'topicsToExplore',
    required: true,
    includeIfNull: false,
  )


  final List<String> topicsToExplore;



  @JsonKey(
    
    name: r'suggestedIcebreakers',
    required: true,
    includeIfNull: false,
  )


  final List<String> suggestedIcebreakers;



      /// Indice thématique de points communs affiché à la révélation (D3 : systématiquement renseigné de 0 à 100 dès que status = READY ; null uniquement pendant PENDING/FAILED ; jamais une note morale — R5) 
          // minimum: 0
          // maximum: 100
  @JsonKey(
    
    name: r'convergencePercentage',
    required: false,
    includeIfNull: false,
  )


  final int? convergencePercentage;



  @JsonKey(
    
    name: r'generatedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? generatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TierSummaryResponse &&
      other.journeyId == journeyId &&
      other.tierNumber == tierNumber &&
      other.status == status &&
      other.source_ == source_ &&
      other.headline == headline &&
      other.summaryText == summaryText &&
      other.sharedPoints == sharedPoints &&
      other.topicsToExplore == topicsToExplore &&
      other.suggestedIcebreakers == suggestedIcebreakers &&
      other.convergencePercentage == convergencePercentage &&
      other.generatedAt == generatedAt;

    @override
    int get hashCode =>
        journeyId.hashCode +
        tierNumber.hashCode +
        status.hashCode +
        source_.hashCode +
        (headline == null ? 0 : headline.hashCode) +
        (summaryText == null ? 0 : summaryText.hashCode) +
        sharedPoints.hashCode +
        topicsToExplore.hashCode +
        suggestedIcebreakers.hashCode +
        (convergencePercentage == null ? 0 : convergencePercentage.hashCode) +
        (generatedAt == null ? 0 : generatedAt.hashCode);

  factory TierSummaryResponse.fromJson(Map<String, dynamic> json) => _$TierSummaryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TierSummaryResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


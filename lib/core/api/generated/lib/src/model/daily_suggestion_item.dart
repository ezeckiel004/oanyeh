//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/public_partner_profile_summary.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'daily_suggestion_item.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DailySuggestionItem {
  /// Returns a new [DailySuggestionItem] instance.
  DailySuggestionItem({

    required  this.suggestionId,

    required  this.rank,

    required  this.reasonTags,

    required  this.decided,

    required  this.profile,
  });

  @JsonKey(
    
    name: r'suggestionId',
    required: true,
    includeIfNull: false,
  )


  final String suggestionId;



  @JsonKey(
    
    name: r'rank',
    required: true,
    includeIfNull: false,
  )


  final int rank;



  @JsonKey(
    
    name: r'reasonTags',
    required: true,
    includeIfNull: false,
  )


  final List<String> reasonTags;



  @JsonKey(
    
    name: r'decided',
    required: true,
    includeIfNull: false,
  )


  final bool decided;



  @JsonKey(
    
    name: r'profile',
    required: true,
    includeIfNull: false,
  )


  final PublicPartnerProfileSummary profile;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DailySuggestionItem &&
      other.suggestionId == suggestionId &&
      other.rank == rank &&
      other.reasonTags == reasonTags &&
      other.decided == decided &&
      other.profile == profile;

    @override
    int get hashCode =>
        suggestionId.hashCode +
        rank.hashCode +
        reasonTags.hashCode +
        decided.hashCode +
        profile.hashCode;

  factory DailySuggestionItem.fromJson(Map<String, dynamic> json) => _$DailySuggestionItemFromJson(json);

  Map<String, dynamic> toJson() => _$DailySuggestionItemToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


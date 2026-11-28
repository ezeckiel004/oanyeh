//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/daily_suggestion_item.dart';
import 'package:oanyeh_api/src/model/page_pagination_meta.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'daily_suggestions_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DailySuggestionsResponse {
  /// Returns a new [DailySuggestionsResponse] instance.
  DailySuggestionsResponse({

    required  this.suggestionDateUtc,

    required  this.dailyLimit,

    required  this.remainingQuota,

    required  this.items,

    required  this.pagination,
  });

  @JsonKey(
    
    name: r'suggestionDateUtc',
    required: true,
    includeIfNull: false,
  )


  final DateTime suggestionDateUtc;



  @JsonKey(
    
    name: r'dailyLimit',
    required: true,
    includeIfNull: false,
  )


  final int dailyLimit;



  @JsonKey(
    
    name: r'remainingQuota',
    required: true,
    includeIfNull: false,
  )


  final int remainingQuota;



  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<DailySuggestionItem> items;



  @JsonKey(
    
    name: r'pagination',
    required: true,
    includeIfNull: false,
  )


  final PagePaginationMeta pagination;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DailySuggestionsResponse &&
      other.suggestionDateUtc == suggestionDateUtc &&
      other.dailyLimit == dailyLimit &&
      other.remainingQuota == remainingQuota &&
      other.items == items &&
      other.pagination == pagination;

    @override
    int get hashCode =>
        suggestionDateUtc.hashCode +
        dailyLimit.hashCode +
        remainingQuota.hashCode +
        items.hashCode +
        pagination.hashCode;

  factory DailySuggestionsResponse.fromJson(Map<String, dynamic> json) => _$DailySuggestionsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DailySuggestionsResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


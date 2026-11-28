//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/page_pagination_meta.dart';
import 'package:oanyeh_api/src/model/admin_question_view.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_question_list_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminQuestionListResponse {
  /// Returns a new [AdminQuestionListResponse] instance.
  AdminQuestionListResponse({

    required  this.items,

    required  this.pagination,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AdminQuestionView> items;



  @JsonKey(
    
    name: r'pagination',
    required: true,
    includeIfNull: false,
  )


  final PagePaginationMeta pagination;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminQuestionListResponse &&
      other.items == items &&
      other.pagination == pagination;

    @override
    int get hashCode =>
        items.hashCode +
        pagination.hashCode;

  factory AdminQuestionListResponse.fromJson(Map<String, dynamic> json) => _$AdminQuestionListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AdminQuestionListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


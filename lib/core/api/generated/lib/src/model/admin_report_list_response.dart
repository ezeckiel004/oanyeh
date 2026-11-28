//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/admin_report_summary_view.dart';
import 'package:oanyeh_api/src/model/page_pagination_meta.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_report_list_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminReportListResponse {
  /// Returns a new [AdminReportListResponse] instance.
  AdminReportListResponse({

    required  this.items,

    required  this.pagination,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AdminReportSummaryView> items;



  @JsonKey(
    
    name: r'pagination',
    required: true,
    includeIfNull: false,
  )


  final PagePaginationMeta pagination;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminReportListResponse &&
      other.items == items &&
      other.pagination == pagination;

    @override
    int get hashCode =>
        items.hashCode +
        pagination.hashCode;

  factory AdminReportListResponse.fromJson(Map<String, dynamic> json) => _$AdminReportListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AdminReportListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


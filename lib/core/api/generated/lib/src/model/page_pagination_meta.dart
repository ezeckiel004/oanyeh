//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'page_pagination_meta.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PagePaginationMeta {
  /// Returns a new [PagePaginationMeta] instance.
  PagePaginationMeta({

    required  this.page,

    required  this.limit,

    required  this.total,

    required  this.totalPages,
  });

  @JsonKey(
    
    name: r'page',
    required: true,
    includeIfNull: false,
  )


  final int page;



  @JsonKey(
    
    name: r'limit',
    required: true,
    includeIfNull: false,
  )


  final int limit;



  @JsonKey(
    
    name: r'total',
    required: true,
    includeIfNull: false,
  )


  final int total;



  @JsonKey(
    
    name: r'totalPages',
    required: true,
    includeIfNull: false,
  )


  final int totalPages;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PagePaginationMeta &&
      other.page == page &&
      other.limit == limit &&
      other.total == total &&
      other.totalPages == totalPages;

    @override
    int get hashCode =>
        page.hashCode +
        limit.hashCode +
        total.hashCode +
        totalPages.hashCode;

  factory PagePaginationMeta.fromJson(Map<String, dynamic> json) => _$PagePaginationMetaFromJson(json);

  Map<String, dynamic> toJson() => _$PagePaginationMetaToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


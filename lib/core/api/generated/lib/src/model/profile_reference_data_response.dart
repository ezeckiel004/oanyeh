//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/reference_item.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_reference_data_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProfileReferenceDataResponse {
  /// Returns a new [ProfileReferenceDataResponse] instance.
  ProfileReferenceDataResponse({

    required  this.values,

    required  this.intentions,
  });

  @JsonKey(
    
    name: r'values',
    required: true,
    includeIfNull: false,
  )


  final List<ReferenceItem> values;



  @JsonKey(
    
    name: r'intentions',
    required: true,
    includeIfNull: false,
  )


  final List<ReferenceItem> intentions;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProfileReferenceDataResponse &&
      other.values == values &&
      other.intentions == intentions;

    @override
    int get hashCode =>
        values.hashCode +
        intentions.hashCode;

  factory ProfileReferenceDataResponse.fromJson(Map<String, dynamic> json) => _$ProfileReferenceDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileReferenceDataResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


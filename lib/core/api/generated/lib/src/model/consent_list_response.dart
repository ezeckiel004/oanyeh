//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/user_consent_view.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'consent_list_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ConsentListResponse {
  /// Returns a new [ConsentListResponse] instance.
  ConsentListResponse({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<UserConsentView> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ConsentListResponse &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory ConsentListResponse.fromJson(Map<String, dynamic> json) => _$ConsentListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ConsentListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


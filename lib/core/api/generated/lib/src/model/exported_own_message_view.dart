//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exported_own_message_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ExportedOwnMessageView {
  /// Returns a new [ExportedOwnMessageView] instance.
  ExportedOwnMessageView({

    required  this.conversationId,

    required  this.body,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'conversationId',
    required: true,
    includeIfNull: false,
  )


  final String conversationId;



  @JsonKey(
    
    name: r'body',
    required: true,
    includeIfNull: false,
  )


  final String body;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ExportedOwnMessageView &&
      other.conversationId == conversationId &&
      other.body == body &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        conversationId.hashCode +
        body.hashCode +
        createdAt.hashCode;

  factory ExportedOwnMessageView.fromJson(Map<String, dynamic> json) => _$ExportedOwnMessageViewFromJson(json);

  Map<String, dynamic> toJson() => _$ExportedOwnMessageViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


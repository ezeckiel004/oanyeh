//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'message_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MessageView {
  /// Returns a new [MessageView] instance.
  MessageView({

    required  this.messageId,

    required  this.conversationId,

    required  this.senderId,

    required  this.body,

     this.readAt,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'messageId',
    required: true,
    includeIfNull: false,
  )


  final String messageId;



  @JsonKey(
    
    name: r'conversationId',
    required: true,
    includeIfNull: false,
  )


  final String conversationId;



  @JsonKey(
    
    name: r'senderId',
    required: true,
    includeIfNull: false,
  )


  final String senderId;



  @JsonKey(
    
    name: r'body',
    required: true,
    includeIfNull: false,
  )


  final String body;



  @JsonKey(
    
    name: r'readAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? readAt;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MessageView &&
      other.messageId == messageId &&
      other.conversationId == conversationId &&
      other.senderId == senderId &&
      other.body == body &&
      other.readAt == readAt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        messageId.hashCode +
        conversationId.hashCode +
        senderId.hashCode +
        body.hashCode +
        (readAt == null ? 0 : readAt.hashCode) +
        createdAt.hashCode;

  factory MessageView.fromJson(Map<String, dynamic> json) => _$MessageViewFromJson(json);

  Map<String, dynamic> toJson() => _$MessageViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


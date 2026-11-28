//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/public_partner_profile_summary.dart';
import 'package:oanyeh_api/src/model/message_view.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'conversation_list_item_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ConversationListItemView {
  /// Returns a new [ConversationListItemView] instance.
  ConversationListItemView({

    required  this.conversationId,

    required  this.matchId,

    required  this.isReadOnly,

    required  this.unreadCount,

     this.lastMessage,

     this.lastMessageAt,

    required  this.partner,
  });

  @JsonKey(
    
    name: r'conversationId',
    required: true,
    includeIfNull: false,
  )


  final String conversationId;



  @JsonKey(
    
    name: r'matchId',
    required: true,
    includeIfNull: false,
  )


  final String matchId;



  @JsonKey(
    
    name: r'isReadOnly',
    required: true,
    includeIfNull: false,
  )


  final bool isReadOnly;



  @JsonKey(
    
    name: r'unreadCount',
    required: true,
    includeIfNull: false,
  )


  final int unreadCount;



  @JsonKey(
    
    name: r'lastMessage',
    required: false,
    includeIfNull: false,
  )


  final MessageView? lastMessage;



  @JsonKey(
    
    name: r'lastMessageAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastMessageAt;



  @JsonKey(
    
    name: r'partner',
    required: true,
    includeIfNull: false,
  )


  final PublicPartnerProfileSummary partner;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ConversationListItemView &&
      other.conversationId == conversationId &&
      other.matchId == matchId &&
      other.isReadOnly == isReadOnly &&
      other.unreadCount == unreadCount &&
      other.lastMessage == lastMessage &&
      other.lastMessageAt == lastMessageAt &&
      other.partner == partner;

    @override
    int get hashCode =>
        conversationId.hashCode +
        matchId.hashCode +
        isReadOnly.hashCode +
        unreadCount.hashCode +
        lastMessage.hashCode +
        (lastMessageAt == null ? 0 : lastMessageAt.hashCode) +
        partner.hashCode;

  factory ConversationListItemView.fromJson(Map<String, dynamic> json) => _$ConversationListItemViewFromJson(json);

  Map<String, dynamic> toJson() => _$ConversationListItemViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


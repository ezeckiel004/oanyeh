//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/exported_own_answer_view.dart';
import 'package:oanyeh_api/src/model/exported_own_message_view.dart';
import 'package:oanyeh_api/src/model/my_profile_response.dart';
import 'package:oanyeh_api/src/model/auth_user_view.dart';
import 'package:oanyeh_api/src/model/user_consent_view.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_data_export_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UserDataExportResponse {
  /// Returns a new [UserDataExportResponse] instance.
  UserDataExportResponse({

    required  this.exportedAt,

    required  this.account,

    required  this.profile,

    required  this.consents,

    required  this.ownAnswers,

    required  this.ownMessages,
  });

  @JsonKey(
    
    name: r'exportedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime exportedAt;



  @JsonKey(
    
    name: r'account',
    required: true,
    includeIfNull: false,
  )


  final AuthUserView account;



  @JsonKey(
    
    name: r'profile',
    required: true,
    includeIfNull: false,
  )


  final MyProfileResponse profile;



  @JsonKey(
    
    name: r'consents',
    required: true,
    includeIfNull: false,
  )


  final List<UserConsentView> consents;



  @JsonKey(
    
    name: r'ownAnswers',
    required: true,
    includeIfNull: false,
  )


  final List<ExportedOwnAnswerView> ownAnswers;



  @JsonKey(
    
    name: r'ownMessages',
    required: true,
    includeIfNull: false,
  )


  final List<ExportedOwnMessageView> ownMessages;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UserDataExportResponse &&
      other.exportedAt == exportedAt &&
      other.account == account &&
      other.profile == profile &&
      other.consents == consents &&
      other.ownAnswers == ownAnswers &&
      other.ownMessages == ownMessages;

    @override
    int get hashCode =>
        exportedAt.hashCode +
        account.hashCode +
        profile.hashCode +
        consents.hashCode +
        ownAnswers.hashCode +
        ownMessages.hashCode;

  factory UserDataExportResponse.fromJson(Map<String, dynamic> json) => _$UserDataExportResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataExportResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


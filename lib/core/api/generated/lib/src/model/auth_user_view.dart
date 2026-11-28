//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:oanyeh_api/src/model/account_role.dart';
import 'package:oanyeh_api/src/model/account_status.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_user_view.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AuthUserView {
  /// Returns a new [AuthUserView] instance.
  AuthUserView({

    required  this.id,

    required  this.email,

    required  this.role,

    required  this.status,

    required  this.emailVerified,

    required  this.phoneVerified,

    required  this.hasCompletedProfile,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'email',
    required: true,
    includeIfNull: false,
  )


  final String email;



  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  unknownEnumValue: AccountRole.unknownDefaultOpenApi,
  )


  final AccountRole role;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  unknownEnumValue: AccountStatus.unknownDefaultOpenApi,
  )


  final AccountStatus status;



  @JsonKey(
    
    name: r'emailVerified',
    required: true,
    includeIfNull: false,
  )


  final bool emailVerified;



  @JsonKey(
    
    name: r'phoneVerified',
    required: true,
    includeIfNull: false,
  )


  final bool phoneVerified;



  @JsonKey(
    
    name: r'hasCompletedProfile',
    required: true,
    includeIfNull: false,
  )


  final bool hasCompletedProfile;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AuthUserView &&
      other.id == id &&
      other.email == email &&
      other.role == role &&
      other.status == status &&
      other.emailVerified == emailVerified &&
      other.phoneVerified == phoneVerified &&
      other.hasCompletedProfile == hasCompletedProfile &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        email.hashCode +
        role.hashCode +
        status.hashCode +
        emailVerified.hashCode +
        phoneVerified.hashCode +
        hasCompletedProfile.hashCode +
        createdAt.hashCode;

  factory AuthUserView.fromJson(Map<String, dynamic> json) => _$AuthUserViewFromJson(json);

  Map<String, dynamic> toJson() => _$AuthUserViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


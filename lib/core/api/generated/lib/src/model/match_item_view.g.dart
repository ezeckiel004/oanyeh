// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_item_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MatchItemViewCWProxy {
  MatchItemView matchId(String matchId);

  MatchItemView journeyId(String? journeyId);

  MatchItemView conversationId(String? conversationId);

  MatchItemView effectiveMode(MatchMode effectiveMode);

  MatchItemView status(MatchStatus status);

  MatchItemView matchedAt(DateTime matchedAt);

  MatchItemView partner(PublicPartnerProfileSummary partner);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MatchItemView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MatchItemView(...).copyWith(id: 12, name: "My name")
  /// ````
  MatchItemView call({
    String matchId,
    String? journeyId,
    String? conversationId,
    MatchMode effectiveMode,
    MatchStatus status,
    DateTime matchedAt,
    PublicPartnerProfileSummary partner,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfMatchItemView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfMatchItemView.copyWith.fieldName(...)`
class _$MatchItemViewCWProxyImpl implements _$MatchItemViewCWProxy {
  const _$MatchItemViewCWProxyImpl(this._value);

  final MatchItemView _value;

  @override
  MatchItemView matchId(String matchId) => this(matchId: matchId);

  @override
  MatchItemView journeyId(String? journeyId) => this(journeyId: journeyId);

  @override
  MatchItemView conversationId(String? conversationId) =>
      this(conversationId: conversationId);

  @override
  MatchItemView effectiveMode(MatchMode effectiveMode) =>
      this(effectiveMode: effectiveMode);

  @override
  MatchItemView status(MatchStatus status) => this(status: status);

  @override
  MatchItemView matchedAt(DateTime matchedAt) => this(matchedAt: matchedAt);

  @override
  MatchItemView partner(PublicPartnerProfileSummary partner) =>
      this(partner: partner);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MatchItemView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MatchItemView(...).copyWith(id: 12, name: "My name")
  /// ````
  MatchItemView call({
    Object? matchId = const $CopyWithPlaceholder(),
    Object? journeyId = const $CopyWithPlaceholder(),
    Object? conversationId = const $CopyWithPlaceholder(),
    Object? effectiveMode = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? matchedAt = const $CopyWithPlaceholder(),
    Object? partner = const $CopyWithPlaceholder(),
  }) {
    return MatchItemView(
      matchId: matchId == const $CopyWithPlaceholder()
          ? _value.matchId
          // ignore: cast_nullable_to_non_nullable
          : matchId as String,
      journeyId: journeyId == const $CopyWithPlaceholder()
          ? _value.journeyId
          // ignore: cast_nullable_to_non_nullable
          : journeyId as String?,
      conversationId: conversationId == const $CopyWithPlaceholder()
          ? _value.conversationId
          // ignore: cast_nullable_to_non_nullable
          : conversationId as String?,
      effectiveMode: effectiveMode == const $CopyWithPlaceholder()
          ? _value.effectiveMode
          // ignore: cast_nullable_to_non_nullable
          : effectiveMode as MatchMode,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as MatchStatus,
      matchedAt: matchedAt == const $CopyWithPlaceholder()
          ? _value.matchedAt
          // ignore: cast_nullable_to_non_nullable
          : matchedAt as DateTime,
      partner: partner == const $CopyWithPlaceholder()
          ? _value.partner
          // ignore: cast_nullable_to_non_nullable
          : partner as PublicPartnerProfileSummary,
    );
  }
}

extension $MatchItemViewCopyWith on MatchItemView {
  /// Returns a callable class that can be used as follows: `instanceOfMatchItemView.copyWith(...)` or like so:`instanceOfMatchItemView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MatchItemViewCWProxy get copyWith => _$MatchItemViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MatchItemView _$MatchItemViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MatchItemView', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'matchId',
          'journeyId',
          'conversationId',
          'effectiveMode',
          'status',
          'matchedAt',
          'partner',
        ],
      );
      final val = MatchItemView(
        matchId: $checkedConvert('matchId', (v) => v as String),
        journeyId: $checkedConvert('journeyId', (v) => v as String?),
        conversationId: $checkedConvert('conversationId', (v) => v as String?),
        effectiveMode: $checkedConvert(
          'effectiveMode',
          (v) => $enumDecode(
            _$MatchModeEnumMap,
            v,
            unknownValue: MatchMode.unknownDefaultOpenApi,
          ),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(
            _$MatchStatusEnumMap,
            v,
            unknownValue: MatchStatus.unknownDefaultOpenApi,
          ),
        ),
        matchedAt: $checkedConvert(
          'matchedAt',
          (v) => DateTime.parse(v as String),
        ),
        partner: $checkedConvert(
          'partner',
          (v) =>
              PublicPartnerProfileSummary.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MatchItemViewToJson(MatchItemView instance) =>
    <String, dynamic>{
      'matchId': instance.matchId,
      'journeyId': instance.journeyId,
      'conversationId': instance.conversationId,
      'effectiveMode': _$MatchModeEnumMap[instance.effectiveMode]!,
      'status': _$MatchStatusEnumMap[instance.status]!,
      'matchedAt': instance.matchedAt.toIso8601String(),
      'partner': instance.partner.toJson(),
    };

const _$MatchModeEnumMap = {
  MatchMode.DATING: 'DATING',
  MatchMode.FRIENDSHIP: 'FRIENDSHIP',
  MatchMode.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$MatchStatusEnumMap = {
  MatchStatus.ACTIVE: 'ACTIVE',
  MatchStatus.UNMATCHED: 'UNMATCHED',
  MatchStatus.BLOCKED: 'BLOCKED',
  MatchStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

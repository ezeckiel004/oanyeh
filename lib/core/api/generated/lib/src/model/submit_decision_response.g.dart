// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_decision_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SubmitDecisionResponseCWProxy {
  SubmitDecisionResponse decision(DecisionType decision);

  SubmitDecisionResponse isMutualMatch(bool isMutualMatch);

  SubmitDecisionResponse matchId(String? matchId);

  SubmitDecisionResponse journeyId(String? journeyId);

  SubmitDecisionResponse conversationId(String? conversationId);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `SubmitDecisionResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// SubmitDecisionResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  SubmitDecisionResponse call({
    DecisionType decision,
    bool isMutualMatch,
    String? matchId,
    String? journeyId,
    String? conversationId,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfSubmitDecisionResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfSubmitDecisionResponse.copyWith.fieldName(...)`
class _$SubmitDecisionResponseCWProxyImpl
    implements _$SubmitDecisionResponseCWProxy {
  const _$SubmitDecisionResponseCWProxyImpl(this._value);

  final SubmitDecisionResponse _value;

  @override
  SubmitDecisionResponse decision(DecisionType decision) =>
      this(decision: decision);

  @override
  SubmitDecisionResponse isMutualMatch(bool isMutualMatch) =>
      this(isMutualMatch: isMutualMatch);

  @override
  SubmitDecisionResponse matchId(String? matchId) => this(matchId: matchId);

  @override
  SubmitDecisionResponse journeyId(String? journeyId) =>
      this(journeyId: journeyId);

  @override
  SubmitDecisionResponse conversationId(String? conversationId) =>
      this(conversationId: conversationId);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `SubmitDecisionResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// SubmitDecisionResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  SubmitDecisionResponse call({
    Object? decision = const $CopyWithPlaceholder(),
    Object? isMutualMatch = const $CopyWithPlaceholder(),
    Object? matchId = const $CopyWithPlaceholder(),
    Object? journeyId = const $CopyWithPlaceholder(),
    Object? conversationId = const $CopyWithPlaceholder(),
  }) {
    return SubmitDecisionResponse(
      decision: decision == const $CopyWithPlaceholder()
          ? _value.decision
          // ignore: cast_nullable_to_non_nullable
          : decision as DecisionType,
      isMutualMatch: isMutualMatch == const $CopyWithPlaceholder()
          ? _value.isMutualMatch
          // ignore: cast_nullable_to_non_nullable
          : isMutualMatch as bool,
      matchId: matchId == const $CopyWithPlaceholder()
          ? _value.matchId
          // ignore: cast_nullable_to_non_nullable
          : matchId as String?,
      journeyId: journeyId == const $CopyWithPlaceholder()
          ? _value.journeyId
          // ignore: cast_nullable_to_non_nullable
          : journeyId as String?,
      conversationId: conversationId == const $CopyWithPlaceholder()
          ? _value.conversationId
          // ignore: cast_nullable_to_non_nullable
          : conversationId as String?,
    );
  }
}

extension $SubmitDecisionResponseCopyWith on SubmitDecisionResponse {
  /// Returns a callable class that can be used as follows: `instanceOfSubmitDecisionResponse.copyWith(...)` or like so:`instanceOfSubmitDecisionResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SubmitDecisionResponseCWProxy get copyWith =>
      _$SubmitDecisionResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitDecisionResponse _$SubmitDecisionResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SubmitDecisionResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['decision', 'isMutualMatch']);
  final val = SubmitDecisionResponse(
    decision: $checkedConvert(
      'decision',
      (v) => $enumDecode(
        _$DecisionTypeEnumMap,
        v,
        unknownValue: DecisionType.unknownDefaultOpenApi,
      ),
    ),
    isMutualMatch: $checkedConvert('isMutualMatch', (v) => v as bool),
    matchId: $checkedConvert('matchId', (v) => v as String?),
    journeyId: $checkedConvert('journeyId', (v) => v as String?),
    conversationId: $checkedConvert('conversationId', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$SubmitDecisionResponseToJson(
  SubmitDecisionResponse instance,
) => <String, dynamic>{
  'decision': _$DecisionTypeEnumMap[instance.decision]!,
  'isMutualMatch': instance.isMutualMatch,
  'matchId': ?instance.matchId,
  'journeyId': ?instance.journeyId,
  'conversationId': ?instance.conversationId,
};

const _$DecisionTypeEnumMap = {
  DecisionType.INTERESTED: 'INTERESTED',
  DecisionType.PASS: 'PASS',
  DecisionType.unknownDefaultOpenApi: 'unknown_default_open_api',
};

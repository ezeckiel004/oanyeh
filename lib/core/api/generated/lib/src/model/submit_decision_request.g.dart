// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_decision_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SubmitDecisionRequestCWProxy {
  SubmitDecisionRequest targetUserId(String targetUserId);

  SubmitDecisionRequest decision(DecisionType decision);

  SubmitDecisionRequest mode(MatchMode mode);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `SubmitDecisionRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// SubmitDecisionRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  SubmitDecisionRequest call({
    String targetUserId,
    DecisionType decision,
    MatchMode mode,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfSubmitDecisionRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfSubmitDecisionRequest.copyWith.fieldName(...)`
class _$SubmitDecisionRequestCWProxyImpl
    implements _$SubmitDecisionRequestCWProxy {
  const _$SubmitDecisionRequestCWProxyImpl(this._value);

  final SubmitDecisionRequest _value;

  @override
  SubmitDecisionRequest targetUserId(String targetUserId) =>
      this(targetUserId: targetUserId);

  @override
  SubmitDecisionRequest decision(DecisionType decision) =>
      this(decision: decision);

  @override
  SubmitDecisionRequest mode(MatchMode mode) => this(mode: mode);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `SubmitDecisionRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// SubmitDecisionRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  SubmitDecisionRequest call({
    Object? targetUserId = const $CopyWithPlaceholder(),
    Object? decision = const $CopyWithPlaceholder(),
    Object? mode = const $CopyWithPlaceholder(),
  }) {
    return SubmitDecisionRequest(
      targetUserId: targetUserId == const $CopyWithPlaceholder()
          ? _value.targetUserId
          // ignore: cast_nullable_to_non_nullable
          : targetUserId as String,
      decision: decision == const $CopyWithPlaceholder()
          ? _value.decision
          // ignore: cast_nullable_to_non_nullable
          : decision as DecisionType,
      mode: mode == const $CopyWithPlaceholder()
          ? _value.mode
          // ignore: cast_nullable_to_non_nullable
          : mode as MatchMode,
    );
  }
}

extension $SubmitDecisionRequestCopyWith on SubmitDecisionRequest {
  /// Returns a callable class that can be used as follows: `instanceOfSubmitDecisionRequest.copyWith(...)` or like so:`instanceOfSubmitDecisionRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SubmitDecisionRequestCWProxy get copyWith =>
      _$SubmitDecisionRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitDecisionRequest _$SubmitDecisionRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SubmitDecisionRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['targetUserId', 'decision', 'mode']);
  final val = SubmitDecisionRequest(
    targetUserId: $checkedConvert('targetUserId', (v) => v as String),
    decision: $checkedConvert(
      'decision',
      (v) => $enumDecode(
        _$DecisionTypeEnumMap,
        v,
        unknownValue: DecisionType.unknownDefaultOpenApi,
      ),
    ),
    mode: $checkedConvert(
      'mode',
      (v) => $enumDecode(
        _$MatchModeEnumMap,
        v,
        unknownValue: MatchMode.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$SubmitDecisionRequestToJson(
  SubmitDecisionRequest instance,
) => <String, dynamic>{
  'targetUserId': instance.targetUserId,
  'decision': _$DecisionTypeEnumMap[instance.decision]!,
  'mode': _$MatchModeEnumMap[instance.mode]!,
};

const _$DecisionTypeEnumMap = {
  DecisionType.INTERESTED: 'INTERESTED',
  DecisionType.PASS: 'PASS',
  DecisionType.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$MatchModeEnumMap = {
  MatchMode.DATING: 'DATING',
  MatchMode.FRIENDSHIP: 'FRIENDSHIP',
  MatchMode.unknownDefaultOpenApi: 'unknown_default_open_api',
};

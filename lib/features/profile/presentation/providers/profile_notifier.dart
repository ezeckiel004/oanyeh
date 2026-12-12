import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/app_failure.dart';
import '../../../../core/widgets/oanyeh_avatar.dart';
import '../../data/profile_data_providers.dart';
import '../../domain/entities/profile_enums.dart';
import '../../domain/entities/profile_policy.dart';
import '../../domain/entities/reference_item.dart';
import '../../domain/entities/upsert_profile_input.dart';
import '../../domain/entities/user_consent.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';

enum ProfileLoadStatus { initial, loading, ready, error }

enum ProfileConsentFeedback { faithGranted, faithRevoked, updated }

/// Presentation state for profile setup/edit, reference catalog, and consents.
class ProfileState {
  const ProfileState({
    this.status = ProfileLoadStatus.initial,
    this.profile,
    this.referenceData,
    this.consents = const <UserConsent>[],
    this.profileLoadedVersion = 0,
    this.isSavingProfile = false,
    this.isUploadingAvatar = false,
    this.isUpdatingConsent = false,
    this.profileSavedSuccess = false,
    this.avatarSavedSuccess = false,
    this.consentFeedback,
    this.failure,
  });

  final ProfileLoadStatus status;
  final UserProfile? profile;
  final ProfileReferenceData? referenceData;
  final List<UserConsent> consents;
  final int profileLoadedVersion;
  final bool isSavingProfile;
  final bool isUploadingAvatar;
  final bool isUpdatingConsent;
  final bool profileSavedSuccess;
  final bool avatarSavedSuccess;
  final ProfileConsentFeedback? consentFeedback;
  final AppFailure? failure;

  bool get isLoading => status == ProfileLoadStatus.loading;
  bool get hasProfile => profile != null;

  bool get hasFaithConsent => ProfilePolicy.hasActiveConsent(
        consents,
        ProfileConsentType.sensitiveDataFaithAndValues,
      );

  bool get hasAiSummaryConsent => ProfilePolicy.hasActiveConsent(
        consents,
        ProfileConsentType.aiSummaryProcessing,
      );

  UserConsent? consentFor(ProfileConsentType type) {
    for (final consent in consents) {
      if (consent.consentType == type) {
        return consent;
      }
    }
    return null;
  }

  ProfileState copyWith({
    ProfileLoadStatus? status,
    UserProfile? profile,
    bool clearProfile = false,
    ProfileReferenceData? referenceData,
    List<UserConsent>? consents,
    int? profileLoadedVersion,
    bool? isSavingProfile,
    bool? isUploadingAvatar,
    bool? isUpdatingConsent,
    bool? profileSavedSuccess,
    bool? avatarSavedSuccess,
    ProfileConsentFeedback? consentFeedback,
    bool clearConsentFeedback = false,
    AppFailure? failure,
    bool clearFailure = false,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: clearProfile ? null : (profile ?? this.profile),
      referenceData: referenceData ?? this.referenceData,
      consents: consents ?? this.consents,
      profileLoadedVersion: profileLoadedVersion ?? this.profileLoadedVersion,
      isSavingProfile: isSavingProfile ?? this.isSavingProfile,
      isUploadingAvatar: isUploadingAvatar ?? this.isUploadingAvatar,
      isUpdatingConsent: isUpdatingConsent ?? this.isUpdatingConsent,
      profileSavedSuccess: profileSavedSuccess ?? this.profileSavedSuccess,
      avatarSavedSuccess: avatarSavedSuccess ?? this.avatarSavedSuccess,
      consentFeedback: clearConsentFeedback
          ? null
          : (consentFeedback ?? this.consentFeedback),
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}

/// Manages profile editing, reference data loading, and RGPD consents (F2).
class ProfileNotifier extends Notifier<ProfileState> {
  ProfileRepository get _repository => ref.read(profileRepositoryProvider);

  @override
  ProfileState build() => const ProfileState();

  void clearFeedback() {
    state = state.copyWith(
      clearFailure: true,
      profileSavedSuccess: false,
      avatarSavedSuccess: false,
      clearConsentFeedback: true,
    );
  }

  Future<bool> uploadAvatar(Uint8List bytes, String filename) async {
    state = state.copyWith(
      isUploadingAvatar: true,
      avatarSavedSuccess: false,
      clearFailure: true,
    );

    try {
      final avatarUrl = await _repository.uploadAvatar(bytes, filename);
      final current = state.profile;
      if (current != null) {
        OanyehAvatar.clearCacheForUser(current.userId);
      }
      state = state.copyWith(
        profile: current?.copyWith(avatarUrl: avatarUrl),
        isUploadingAvatar: false,
        avatarSavedSuccess: true,
        clearFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isUploadingAvatar: false,
        avatarSavedSuccess: false,
        failure: failure,
      );
      return false;
    }
  }

  Future<bool> deleteAvatar() async {
    state = state.copyWith(
      isUploadingAvatar: true,
      avatarSavedSuccess: false,
      clearFailure: true,
    );

    try {
      await _repository.deleteAvatar();
      final current = state.profile;
      if (current != null) {
        OanyehAvatar.clearCacheForUser(current.userId);
      }
      state = state.copyWith(
        profile: current?.copyWith(clearAvatarUrl: true),
        isUploadingAvatar: false,
        clearFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isUploadingAvatar: false,
        failure: failure,
      );
      return false;
    }
  }

  Future<void> loadInitial() async {
    state = state.copyWith(
      status: ProfileLoadStatus.loading,
      clearFailure: true,
      profileSavedSuccess: false,
      clearConsentFeedback: true,
    );

    try {
      final referenceData = await _repository.getReferenceData();
      final profile = await _repository.getMyProfile();
      final consents = await _repository.listConsents();

      state = state.copyWith(
        status: ProfileLoadStatus.ready,
        referenceData: referenceData,
        profile: profile,
        clearProfile: profile == null,
        consents: consents,
        profileLoadedVersion: state.profileLoadedVersion + 1,
        clearFailure: true,
      );
    } on AppFailure catch (failure) {
      state = state.copyWith(
        status: ProfileLoadStatus.error,
        failure: failure,
      );
    }
  }

  Future<void> refreshConsents() async {
    state = state.copyWith(
      isUpdatingConsent: true,
      clearFailure: true,
    );

    try {
      final consents = await _repository.listConsents();
      state = state.copyWith(
        status: state.referenceData != null
            ? ProfileLoadStatus.ready
            : state.status,
        consents: consents,
        isUpdatingConsent: false,
        clearFailure: true,
      );
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isUpdatingConsent: false,
        failure: failure,
      );
    }
  }

  Future<bool> saveProfile(UpsertProfileInput input) async {
    state = state.copyWith(
      isSavingProfile: true,
      clearFailure: true,
      profileSavedSuccess: false,
      clearConsentFeedback: true,
    );

    try {
      final saved = await _repository.upsertMyProfile(input);
      state = state.copyWith(
        status: ProfileLoadStatus.ready,
        profile: saved,
        isSavingProfile: false,
        profileSavedSuccess: true,
        clearFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isSavingProfile: false,
        profileSavedSuccess: false,
        failure: failure,
      );
      return false;
    }
  }

  Future<bool> recordConsent({
    required ProfileConsentType consentType,
    required bool granted,
    String policyVersion = ProfilePolicy.currentPolicyVersion,
  }) async {
    state = state.copyWith(
      isUpdatingConsent: true,
      clearFailure: true,
      profileSavedSuccess: false,
      clearConsentFeedback: true,
    );

    try {
      final updated = await _repository.recordConsent(
        RecordConsentInput(
          consentType: consentType,
          policyVersion: policyVersion,
          granted: granted,
        ),
      );

      final updatedConsents = <UserConsent>[
        for (final existing in state.consents)
          if (existing.consentType != updated.consentType) existing,
        updated,
      ];

      var nextProfile = state.profile;
      if (nextProfile != null) {
        final effectiveFaith = ProfilePolicy.faithPreferenceAfterConsentChange(
          currentFaith: nextProfile.faithPreference,
          consentType: consentType,
          granted: granted,
        );
        if (effectiveFaith != nextProfile.faithPreference) {
          nextProfile = nextProfile.copyWith(faithPreference: effectiveFaith);
        }
      }

      final feedback = switch (consentType) {
        ProfileConsentType.sensitiveDataFaithAndValues => granted
            ? ProfileConsentFeedback.faithGranted
            : ProfileConsentFeedback.faithRevoked,
        _ => ProfileConsentFeedback.updated,
      };

      state = state.copyWith(
        consents: updatedConsents,
        profile: nextProfile,
        isUpdatingConsent: false,
        consentFeedback: feedback,
        clearFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isUpdatingConsent: false,
        failure: failure,
      );
      return false;
    }
  }

  Future<bool> grantFaithConsentAndSaveProfile({
    required UpsertProfileInput input,
    String policyVersion = ProfilePolicy.currentPolicyVersion,
  }) async {
    final consentOk = await recordConsent(
      consentType: ProfileConsentType.sensitiveDataFaithAndValues,
      granted: true,
      policyVersion: policyVersion,
    );
    if (!consentOk) {
      return false;
    }
    return saveProfile(input);
  }
}

final profileNotifierProvider = NotifierProvider<ProfileNotifier, ProfileState>(
  ProfileNotifier.new,
);

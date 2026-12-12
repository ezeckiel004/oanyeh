import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_animations.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/loading_dots.dart';
import '../../../../core/widgets/oanyeh_avatar.dart';
import '../../../../core/widgets/oanyeh_bottom_nav_bar.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/country_option.dart';
import '../../domain/entities/profile_enums.dart';
import '../../domain/entities/profile_policy.dart';
import '../../domain/entities/upsert_profile_input.dart';
import '../../domain/entities/user_profile.dart';
import '../providers/profile_notifier.dart';
import '../widgets/faith_consent_dialog.dart';
import '../widgets/location_picker_sheets.dart';
import '../widgets/profile_chip_selector.dart';
import '../widgets/profile_feedback_banner.dart';
import '../widgets/profile_section_card.dart';

/// Complete profile setup and edit screen (identity, location D7, mode/faith R3,
/// intentions 1..3, values 1..5, age range >= 18).
class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({this.isSetupMode = false, super.key});

  final bool isSetupMode;

  static const Key displayNameFieldKey = Key('profile_display_name_field');
  static const Key bioFieldKey = Key('profile_bio_field');
  static const Key countryCodeFieldKey = Key('profile_country_code_field');
  static const Key cityFieldKey = Key('profile_city_field');
  static const Key radiusToggleKey = Key('profile_radius_toggle');
  static const Key radiusSliderKey = Key('profile_radius_slider');
  static const Key latitudeFieldKey = Key('profile_latitude_field');
  static const Key longitudeFieldKey = Key('profile_longitude_field');
  static const Key modeDatingKey = Key('profile_mode_dating');
  static const Key modeFriendshipKey = Key('profile_mode_friendship');
  static const Key modeBothKey = Key('profile_mode_both');
  static const Key faithWithKey = Key('profile_faith_with');
  static const Key faithWithoutKey = Key('profile_faith_without');
  static const Key ageRangeSliderKey = Key('profile_age_range_slider');
  static const Key discoverableToggleKey = Key('profile_discoverable_toggle');
  static const Key manageConsentsButtonKey =
      Key('profile_manage_consents_button');
  static const Key pickAvatarButtonKey = Key('profile_pick_avatar_button');
  static const Key deleteAvatarButtonKey = Key('profile_delete_avatar_button');
  static const Key saveButtonKey = Key('profile_save_button');
  static const Key retryButtonKey = Key('profile_retry_button');

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _displayNameController = TextEditingController();
  final _bioController = TextEditingController();
  final _countryCodeController = TextEditingController(
    text: ProfilePolicy.defaultCountryCode,
  );
  final _cityController = TextEditingController();
  final _latitudeController = TextEditingController();
  final _longitudeController = TextEditingController();

  late final int _targetLoadVersion;
  int _hydratedLoadedVersion = 0;
  bool _submittedOnce = false;

  ProfileGender _gender = ProfileGender.woman;
  List<ProfileGender> _seekingGenders = <ProfileGender>[];
  ProfileRelationshipMode _relationshipMode = ProfileRelationshipMode.dating;
  ProfileFaithPreference _faithPreference = ProfileFaithPreference.withoutFaith;
  List<String> _selectedIntentions = <String>[];
  List<String> _selectedValues = <String>[];
  bool _useRadiusFilter = false;
  int _searchRadiusKm = 50;
  int _ageRangeMin = ProfilePolicy.minAge;
  int _ageRangeMax = ProfilePolicy.maxAge;
  bool _isDiscoverable = true;

  @override
  void initState() {
    super.initState();
    _targetLoadVersion =
        ref.read(profileNotifierProvider).profileLoadedVersion + 1;
    Future<void>.microtask(() {
      if (mounted) {
        return ref.read(profileNotifierProvider.notifier).loadInitial();
      }
      return Future<void>.value();
    });
  }

  @override
  void dispose() {
    _displayNameController.dispose();
    _bioController.dispose();
    _countryCodeController.dispose();
    _cityController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    super.dispose();
  }

  bool _shouldHydrate(ProfileState state) {
    return state.status == ProfileLoadStatus.ready &&
        state.referenceData != null &&
        state.profileLoadedVersion >= _targetLoadVersion &&
        _hydratedLoadedVersion < state.profileLoadedVersion;
  }

  void _hydrateFromProfile(UserProfile? profile, int loadedVersion) {
    if (_hydratedLoadedVersion >= loadedVersion) {
      return;
    }
    _hydratedLoadedVersion = loadedVersion;
    if (profile == null) {
      return;
    }
    _displayNameController.text = profile.displayName;
    _bioController.text = profile.bio ?? '';
    _countryCodeController.text = profile.countryCode;
    _cityController.text = profile.city ?? '';
    _gender =
        profile.gender == ProfileGender.man ||
            profile.gender == ProfileGender.woman
        ? profile.gender
        : ProfileGender.woman;
    _seekingGenders = profile.seekingGenders
        .where(
          (ProfileGender g) =>
              g == ProfileGender.woman || g == ProfileGender.man,
        )
        .toList();
    _relationshipMode =
        profile.relationshipMode == ProfileRelationshipMode.unknown
            ? ProfileRelationshipMode.dating
            : profile.relationshipMode;
    _faithPreference =
        profile.faithPreference == ProfileFaithPreference.withFaith
            ? ProfileFaithPreference.withFaith
            : ProfileFaithPreference.withoutFaith;
    _selectedIntentions = List<String>.from(profile.intentions);
    _selectedValues = List<String>.from(profile.values);
    _useRadiusFilter = profile.searchRadiusKm != null;
    _searchRadiusKm = profile.searchRadiusKm ?? 50;
    _ageRangeMin = profile.ageRangeMin.clamp(
      ProfilePolicy.minAge,
      ProfilePolicy.maxAge,
    );
    _ageRangeMax = profile.ageRangeMax.clamp(
      _ageRangeMin,
      ProfilePolicy.maxAge,
    );
    _isDiscoverable = profile.isDiscoverable;
  }

  Future<void> _onSelectFaithPreference(ProfileFaithPreference target) async {
    ref.read(profileNotifierProvider.notifier).clearFeedback();
    if (target == ProfileFaithPreference.withoutFaith) {
      setState(() => _faithPreference = ProfileFaithPreference.withoutFaith);
      return;
    }

    final state = ref.read(profileNotifierProvider);
    final needsModal = ProfilePolicy.requiresFaithConsentModal(
      desiredFaith: ProfileFaithPreference.withFaith,
      consents: state.consents,
    );

    if (!needsModal) {
      setState(() => _faithPreference = ProfileFaithPreference.withFaith);
      return;
    }

    final accepted = await showFaithConsentDialog(context);
    if (!accepted || !mounted) {
      setState(() => _faithPreference = ProfileFaithPreference.withoutFaith);
      return;
    }

    final recorded = await ref
        .read(profileNotifierProvider.notifier)
        .recordConsent(
          consentType: ProfileConsentType.sensitiveDataFaithAndValues,
          granted: true,
        );
    if (recorded && mounted) {
      setState(() => _faithPreference = ProfileFaithPreference.withFaith);
    }
  }

  void _toggleSeekingGender(ProfileGender gender) {
    setState(() {
      if (_seekingGenders.contains(gender)) {
        _seekingGenders =
            _seekingGenders.where((ProfileGender g) => g != gender).toList();
      } else {
        _seekingGenders = <ProfileGender>[..._seekingGenders, gender];
      }
    });
  }

  void _toggleIntention(String key) {
    setState(() {
      if (_selectedIntentions.contains(key)) {
        _selectedIntentions =
            _selectedIntentions.where((String k) => k != key).toList();
      } else if (_selectedIntentions.length <
          ProfilePolicy.maxIntentionsCount) {
        _selectedIntentions = <String>[..._selectedIntentions, key];
      }
    });
  }

  void _toggleValue(String key) {
    setState(() {
      if (_selectedValues.contains(key)) {
        _selectedValues =
            _selectedValues.where((String k) => k != key).toList();
      } else if (_selectedValues.length < ProfilePolicy.maxValuesCount) {
        _selectedValues = <String>[..._selectedValues, key];
      }
    });
  }

  double? _parseOptionalCoordinate(String raw) {
    final normalized = raw.trim().replaceAll(',', '.');
    if (normalized.isEmpty) {
      return null;
    }
    return double.tryParse(normalized);
  }

  Future<void> _pickAndUploadAvatar() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
      imageQuality: 85,
    );
    if (picked == null || !mounted) {
      return;
    }
    final bytes = await picked.readAsBytes();
    if (!mounted || bytes.isEmpty) {
      return;
    }
    await ref
        .read(profileNotifierProvider.notifier)
        .uploadAvatar(bytes, picked.name);
  }

  Future<void> _submit() async {
    setState(() => _submittedOnce = true);
    ref.read(profileNotifierProvider.notifier).clearFeedback();

    final formValid = _formKey.currentState?.validate() ?? false;
    final intentionsValid =
        ProfilePolicy.validateIntentions(_selectedIntentions) == null;
    final valuesValid = ProfilePolicy.validateValues(_selectedValues) == null;
    final ageValid =
        ProfilePolicy.validateAgeRange(_ageRangeMin, _ageRangeMax) == null;

    if (!formValid || !intentionsValid || !valuesValid || !ageValid) {
      return;
    }

    final double? latitude = _useRadiusFilter
        ? _parseOptionalCoordinate(_latitudeController.text)
        : null;
    final double? longitude = _useRadiusFilter
        ? _parseOptionalCoordinate(_longitudeController.text)
        : null;

    final input = UpsertProfileInput(
      displayName: _displayNameController.text.trim(),
      bio: _bioController.text.trim().isEmpty
          ? null
          : _bioController.text.trim(),
      city: _cityController.text.trim().isEmpty
          ? null
          : _cityController.text.trim(),
      countryCode: _countryCodeController.text.trim().toUpperCase(),
      latitude: latitude,
      longitude: longitude,
      searchRadiusKm: _useRadiusFilter ? _searchRadiusKm : null,
      avatarUrl: ref.read(profileNotifierProvider).profile?.avatarUrl,
      gender: _gender,
      seekingGenders: _seekingGenders,
      relationshipMode: _relationshipMode,
      faithPreference: _faithPreference,
      intentions: _selectedIntentions,
      values: _selectedValues,
      ageRangeMin: _ageRangeMin,
      ageRangeMax: _ageRangeMax,
      isDiscoverable: _isDiscoverable,
    );

    final state = ref.read(profileNotifierProvider);
    final notifier = ref.read(profileNotifierProvider.notifier);

    final bool saved;
    if (ProfilePolicy.requiresFaithConsentModal(
      desiredFaith: _faithPreference,
      consents: state.consents,
    )) {
      final accepted = await showFaithConsentDialog(context);
      if (!accepted || !mounted) {
        setState(() => _faithPreference = ProfileFaithPreference.withoutFaith);
        return;
      }
      saved = await notifier.grantFaithConsentAndSaveProfile(input: input);
    } else {
      saved = await notifier.saveProfile(input);
    }

    if (saved && mounted && widget.isSetupMode) {
      context.go(AppRoutes.discovery);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final profileState = ref.watch(profileNotifierProvider);

    ref.listen<ProfileState>(profileNotifierProvider, (
      ProfileState? previous,
      ProfileState next,
    ) {
      if (_shouldHydrate(next)) {
        _hydrateFromProfile(next.profile, next.profileLoadedVersion);
      }
      final shouldRevertFaith =
          next.consentFeedback == ProfileConsentFeedback.faithRevoked ||
              !next.hasFaithConsent;
      if (shouldRevertFaith &&
          _faithPreference == ProfileFaithPreference.withFaith) {
        setState(() => _faithPreference = ProfileFaithPreference.withoutFaith);
      }
    });

    if (_shouldHydrate(profileState)) {
      _hydrateFromProfile(
        profileState.profile,
        profileState.profileLoadedVersion,
      );
    }

    final pageTitle = widget.isSetupMode
        ? l10n.profileSetupTitle
        : l10n.profileEditTitle;
    final pageSubtitle = widget.isSetupMode
        ? l10n.profileSetupSubtitle
        : l10n.profileEditSubtitle;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: widget.isSetupMode,
        title: Text(pageTitle),
        actions: <Widget>[
          IconButton(
            tooltip: l10n.profileConsentsTitle,
            onPressed: () => context.push(AppRoutes.consents),
            icon: const Icon(Icons.verified_user_outlined),
          ),
        ],
      ),
      bottomNavigationBar: widget.isSetupMode
          ? null
          : const OanyehBottomNavBar(currentTab: OanyehNavTab.profile),
      body: SafeArea(
        child: switch (profileState.status) {
          ProfileLoadStatus.initial || ProfileLoadStatus.loading => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const LoadingDots(color: OanyehColors.bordeaux, dotSize: 10),
                  const SizedBox(height: 14),
                  Text(
                    l10n.commonLoading,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: OanyehColors.bordeaux,
                    ),
                  ),
                ],
              ),
            ),
          ProfileLoadStatus.error when profileState.referenceData == null =>
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      l10n.profileLoadErrorTitle,
                      style: theme.textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 14),
                    if (profileState.failure != null)
                      ProfileFeedbackBanner(
                        message: profileState.failure!.toLocalizedMessage(l10n),
                        tone: ProfileBannerTone.error,
                      ),
                    const SizedBox(height: 20),
                    OanyehButton(
                      key: ProfilePage.retryButtonKey,
                      label: l10n.commonRetry,
                      onPressed: () => ref
                          .read(profileNotifierProvider.notifier)
                          .loadInitial(),
                    ),
                  ],
                ),
              ),
            ),
          ProfileLoadStatus.ready || ProfileLoadStatus.error =>
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      pageSubtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: OanyehColors.bordeaux,
                      ),
                    ),
                    if (profileState.failure != null) ...<Widget>[
                      const SizedBox(height: 16),
                      ProfileFeedbackBanner(
                        message: profileState.failure!.toLocalizedMessage(l10n),
                        tone: ProfileBannerTone.error,
                      ),
                    ],
                    if (profileState.profileSavedSuccess) ...<Widget>[
                      const SizedBox(height: 16),
                      ProfileFeedbackBanner(
                        message: l10n.profileSavedSuccessBanner,
                        tone: ProfileBannerTone.success,
                        actionLabel: l10n.profileGoToDiscoveryAction,
                        onActionPressed: () => context.go(AppRoutes.discovery),
                      ),
                    ],
                    if (profileState.avatarSavedSuccess) ...<Widget>[
                      const SizedBox(height: 16),
                      ProfileFeedbackBanner(
                        message: l10n.profilePhotoUploadedBanner,
                        tone: ProfileBannerTone.success,
                      ),
                    ],
                    if (profileState.consentFeedback ==
                        ProfileConsentFeedback.faithRevoked) ...<Widget>[
                      const SizedBox(height: 16),
                      ProfileFeedbackBanner(
                        message: l10n.profileConsentFaithRevokedBanner,
                        tone: ProfileBannerTone.info,
                      ),
                    ],
                    const SizedBox(height: 18),
                    _buildPhotoSection(l10n, theme, profileState),
                    const SizedBox(height: 16),
                    _buildIdentitySection(l10n, theme),
                    const SizedBox(height: 16),
                    _buildLocationSection(l10n, theme, profileState.profile),
                    const SizedBox(height: 16),
                    _buildModeAndFaithSection(l10n, theme, profileState),
                    const SizedBox(height: 16),
                    _buildIntentionsSection(l10n, theme, profileState),
                    const SizedBox(height: 16),
                    _buildValuesSection(l10n, theme, profileState),
                    const SizedBox(height: 16),
                    _buildPreferencesSection(l10n, theme),
                    const SizedBox(height: 18),
                    OutlinedButton.icon(
                      key: ProfilePage.manageConsentsButtonKey,
                      onPressed: () => context.push(AppRoutes.consents),
                      icon: const Icon(Icons.shield_outlined),
                      label: Text(l10n.profileManageConsentsButton),
                    ),
                    const SizedBox(height: 12),
                    OanyehButton(
                      key: ProfilePage.saveButtonKey,
                      label: widget.isSetupMode
                          ? l10n.profileSaveSetupButton
                          : l10n.profileSaveEditButton,
                      isLoading: profileState.isSavingProfile ||
                          profileState.isUpdatingConsent,
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
        },
      ),
    );
  }

  Widget _buildPhotoSection(
    AppLocalizations l10n,
    ThemeData theme,
    ProfileState profileState,
  ) {
    final avatarUrl = profileState.profile?.avatarUrl;
    final hasAvatar = avatarUrl != null && avatarUrl.trim().isNotEmpty;
    final rawName = _displayNameController.text.trim();
    final initials = rawName.isEmpty
        ? (profileState.profile?.displayName.isNotEmpty == true
            ? profileState.profile!.displayName.substring(0, 1).toUpperCase()
            : '?')
        : rawName.substring(0, 1).toUpperCase();

    return ProfileSectionCard(
      title: l10n.profilePhotoSectionTitle,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          OanyehAvatar(
            avatarUrl: avatarUrl,
            initials: initials,
            radius: 36,
            borderWidth: 1.8,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.profilePhotoHint,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: OanyehColors.nuit.withValues(alpha: 0.78),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    OutlinedButton.icon(
                      key: ProfilePage.pickAvatarButtonKey,
                      onPressed: profileState.isUploadingAvatar
                          ? null
                          : () => unawaited(_pickAndUploadAvatar()),
                      icon: profileState.isUploadingAvatar
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.photo_camera_outlined, size: 17),
                      label: Text(
                        hasAvatar
                            ? l10n.profilePhotoChangeAction
                            : l10n.profilePhotoPickAction,
                      ),
                    ),
                    if (hasAvatar)
                      TextButton(
                        key: ProfilePage.deleteAvatarButtonKey,
                        onPressed: profileState.isUploadingAvatar
                            ? null
                            : () => unawaited(
                                  ref
                                      .read(profileNotifierProvider.notifier)
                                      .deleteAvatar(),
                                ),
                        style: TextButton.styleFrom(
                          foregroundColor: OanyehColors.rubis,
                        ),
                        child: Text(l10n.profilePhotoDeleteAction),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdentitySection(AppLocalizations l10n, ThemeData theme) {
    return ProfileSectionCard(
      title: l10n.profileSectionIdentity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          TextFormField(
            key: ProfilePage.displayNameFieldKey,
            controller: _displayNameController,
            textInputAction: TextInputAction.next,
            maxLength: ProfilePolicy.maxDisplayNameLength,
            decoration: InputDecoration(
              labelText: l10n.profileDisplayNameLabel,
              hintText: l10n.profileDisplayNameHint,
              counterText: '',
            ),
            validator: (String? value) {
              return switch (ProfilePolicy.validateDisplayName(value ?? '')) {
                ProfileValidationIssue.displayNameRequired =>
                  l10n.profileValidationDisplayNameRequired,
                ProfileValidationIssue.displayNameTooShort =>
                  l10n.profileValidationDisplayNameTooShort,
                ProfileValidationIssue.displayNameTooLong =>
                  l10n.profileValidationDisplayNameTooLong,
                _ => null,
              };
            },
          ),
          const SizedBox(height: 14),
          TextFormField(
            key: ProfilePage.bioFieldKey,
            controller: _bioController,
            maxLines: 4,
            maxLength: ProfilePolicy.maxBioLength,
            decoration: InputDecoration(
              labelText: l10n.profileBioLabel,
              hintText: l10n.profileBioHint,
              alignLabelWithHint: true,
            ),
            validator: (String? value) {
              if (ProfilePolicy.validateBio(value) ==
                  ProfileValidationIssue.bioTooLong) {
                return l10n.profileValidationBioTooLong;
              }
              return null;
            },
          ),
          const SizedBox(height: 14),
          Text(
            l10n.profileGenderLabel,
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _selectableGenders.map((ProfileGender g) {
              final selected = _gender == g;
              return ChoiceChip(
                key: Key('profile_gender_${g.wireName}'),
                label: Text(_genderLabel(l10n, g)),
                selected: selected,
                selectedColor: OanyehColors.rubis,
                labelStyle: theme.textTheme.bodyMedium?.copyWith(
                  color: selected ? OanyehColors.creme : OanyehColors.nuit,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
                onSelected: (_) => setState(() => _gender = g),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.profileSeekingGendersLabel,
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: 4),
          Text(
            l10n.profileSeekingGendersHelper,
            style: theme.textTheme.bodySmall?.copyWith(
              color: OanyehColors.bordeaux,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _selectableGenders.map((ProfileGender g) {
              final selected = _seekingGenders.contains(g);
              return FilterChip(
                key: Key('profile_seeking_${g.wireName}'),
                label: Text(_genderLabel(l10n, g)),
                selected: selected,
                selectedColor: OanyehColors.rubis,
                checkmarkColor: OanyehColors.creme,
                labelStyle: theme.textTheme.bodyMedium?.copyWith(
                  color: selected ? OanyehColors.creme : OanyehColors.nuit,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
                onSelected: (_) => _toggleSeekingGender(g),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationSection(
    AppLocalizations l10n,
    ThemeData theme,
    UserProfile? currentProfile,
  ) {
    return ProfileSectionCard(
      title: l10n.profileSectionLocation,
      subtitle: l10n.profileLocationDefaultNote,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          FormField<String>(
            key: ProfilePage.countryCodeFieldKey,
            initialValue: _countryCodeController.text,
            validator: (String? _) {
              if (ProfilePolicy.validateCountryCode(_countryCodeController.text) ==
                  ProfileValidationIssue.countryCodeInvalid) {
                return l10n.profileValidationCountryInvalid;
              }
              return null;
            },
            builder: (FormFieldState<String> field) {
              final selectedCountry = CountryOption.findByCode(
                _countryCodeController.text,
              );
              final displayCountry =
                  selectedCountry?.displayLabel ??
                  _countryCodeController.text.trim().toUpperCase();
              return InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () async {
                  final picked = await showCountryPickerSheet(
                    context: context,
                    selectedCode: _countryCodeController.text,
                  );
                  if (picked == null || !mounted) {
                    return;
                  }
                  setState(() {
                    if (_countryCodeController.text.trim().toUpperCase() !=
                        picked.code) {
                      _cityController.clear();
                    }
                    _countryCodeController.text = picked.code;
                  });
                  field.didChange(picked.code);
                },
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.profileCountryCodeLabel,
                    hintText: l10n.profileCountryCodeHint,
                    errorText: field.errorText,
                    prefixIcon: const Icon(Icons.public),
                    suffixIcon: const Icon(Icons.keyboard_arrow_down),
                  ),
                  child: Text(
                    displayCountry.isEmpty
                        ? l10n.profileCountryCodeHint
                        : displayCountry,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: ProfilePage.cityFieldKey,
            controller: _cityController,
            readOnly: true,
            maxLength: ProfilePolicy.maxCityLength,
            decoration: InputDecoration(
              labelText: l10n.profileCityLabel,
              hintText: l10n.profileCityHint,
              counterText: '',
              prefixIcon: const Icon(Icons.location_city_outlined),
              suffixIcon: _cityController.text.trim().isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        setState(() => _cityController.clear());
                      },
                    )
                  : const Icon(Icons.search),
            ),
            onTap: () async {
              final picked = await showCityPickerSheet(
                context: context,
                countryCode: _countryCodeController.text,
                initialCity: _cityController.text,
              );
              if (picked == null || !mounted) {
                return;
              }
              setState(() {
                _cityController.text = picked.name;
                if (picked.latitude != null && picked.longitude != null) {
                  _latitudeController.text = picked.latitude!.toStringAsFixed(4);
                  _longitudeController.text = picked.longitude!.toStringAsFixed(4);
                }
              });
            },
            validator: (String? value) {
              if (ProfilePolicy.validateCity(value) ==
                  ProfileValidationIssue.cityTooLong) {
                return l10n.profileValidationCityTooLong;
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          SwitchListTile.adaptive(
            key: ProfilePage.radiusToggleKey,
            contentPadding: EdgeInsets.zero,
            activeTrackColor: OanyehColors.rubis,
            title: Text(
              l10n.profileRadiusToggleTitle,
              style: theme.textTheme.titleSmall,
            ),
            subtitle: Text(
              l10n.profileRadiusToggleSubtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: OanyehColors.bordeaux,
              ),
            ),
            value: _useRadiusFilter,
            onChanged: (bool value) {
              setState(() => _useRadiusFilter = value);
            },
          ),
          if (_useRadiusFilter) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              l10n.profileSearchRadiusLabel(_searchRadiusKm),
              style: theme.textTheme.titleSmall?.copyWith(
                color: OanyehColors.bordeaux,
              ),
            ),
            Slider(
              key: ProfilePage.radiusSliderKey,
              min: ProfilePolicy.minSearchRadiusKm.toDouble(),
              max: ProfilePolicy.maxSearchRadiusKm.toDouble(),
              divisions: 99,
              activeColor: OanyehColors.rubis,
              value: _searchRadiusKm.toDouble(),
              label: '$_searchRadiusKm km',
              onChanged: (double value) {
                setState(() => _searchRadiusKm = value.round());
              },
            ),
            const SizedBox(height: 6),
            Text(
              l10n.profileCoordinatesTitle,
              style: theme.textTheme.titleSmall,
            ),
            if (currentProfile?.hasCoordinates ?? false) ...<Widget>[
              const SizedBox(height: 6),
              ProfileFeedbackBanner(
                message: l10n.profileCoordinatesRecordedBadge,
                tone: ProfileBannerTone.info,
              ),
            ],
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Expanded(
                  child: TextFormField(
                    key: ProfilePage.latitudeFieldKey,
                    controller: _latitudeController,
                    keyboardType: const TextInputType.numberWithOptions(
                      signed: true,
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.profileLatitudeLabel,
                      hintText: l10n.profileLatitudeHint,
                    ),
                    validator: _validateLatitudeField,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    key: ProfilePage.longitudeFieldKey,
                    controller: _longitudeController,
                    keyboardType: const TextInputType.numberWithOptions(
                      signed: true,
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.profileLongitudeLabel,
                      hintText: l10n.profileLongitudeHint,
                    ),
                    validator: _validateLongitudeField,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  String? _validateLatitudeField(String? raw) {
    final trimmed = raw?.trim() ?? '';
    final lonTrimmed = _longitudeController.text.trim();
    if (trimmed.isEmpty && lonTrimmed.isEmpty) {
      return null;
    }
    if (trimmed.isEmpty && lonTrimmed.isNotEmpty) {
      return l10nForValidation.profileValidationCoordinatesPair;
    }
    final parsed = _parseOptionalCoordinate(trimmed);
    if (parsed == null || !parsed.isFinite || parsed < -90 || parsed > 90) {
      return l10nForValidation.profileValidationLatitudeInvalid;
    }
    return null;
  }

  String? _validateLongitudeField(String? raw) {
    final trimmed = raw?.trim() ?? '';
    final latTrimmed = _latitudeController.text.trim();
    if (trimmed.isEmpty && latTrimmed.isEmpty) {
      return null;
    }
    if (trimmed.isEmpty && latTrimmed.isNotEmpty) {
      return l10nForValidation.profileValidationCoordinatesPair;
    }
    final parsed = _parseOptionalCoordinate(trimmed);
    if (parsed == null || !parsed.isFinite || parsed < -180 || parsed > 180) {
      return l10nForValidation.profileValidationLongitudeInvalid;
    }
    return null;
  }

  AppLocalizations get l10nForValidation => AppLocalizations.of(context);

  Widget _buildModeAndFaithSection(
    AppLocalizations l10n,
    ThemeData theme,
    ProfileState state,
  ) {
    return ProfileSectionCard(
      title: l10n.profileSectionModeAndFaith,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            l10n.profileRelationshipModeLabel,
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <(ProfileRelationshipMode, Key, String)>[
              (
                ProfileRelationshipMode.dating,
                ProfilePage.modeDatingKey,
                l10n.profileModeDating,
              ),
              (
                ProfileRelationshipMode.friendship,
                ProfilePage.modeFriendshipKey,
                l10n.profileModeFriendship,
              ),
              (
                ProfileRelationshipMode.both,
                ProfilePage.modeBothKey,
                l10n.profileModeBoth,
              ),
            ].map((item) {
              final (mode, key, label) = item;
              final selected = _relationshipMode == mode;
              return ChoiceChip(
                key: key,
                label: Text(label),
                selected: selected,
                selectedColor: OanyehColors.rubis,
                labelStyle: theme.textTheme.bodyMedium?.copyWith(
                  color: selected ? OanyehColors.creme : OanyehColors.nuit,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
                onSelected: (_) => setState(() => _relationshipMode = mode),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.profileFaithLabel,
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          _FaithOptionCard(
            key: ProfilePage.faithWithKey,
            title: l10n.profileFaithWithTitle,
            subtitle: l10n.profileFaithWithSubtitle,
            badgeText: state.hasFaithConsent
                ? l10n.profileFaithConsentBadgeGranted
                : l10n.profileFaithConsentBadgeMissing,
            selected: _faithPreference == ProfileFaithPreference.withFaith,
            onTap: () =>
                _onSelectFaithPreference(ProfileFaithPreference.withFaith),
          ),
          const SizedBox(height: 10),
          _FaithOptionCard(
            key: ProfilePage.faithWithoutKey,
            title: l10n.profileFaithWithoutTitle,
            subtitle: l10n.profileFaithWithoutSubtitle,
            selected: _faithPreference == ProfileFaithPreference.withoutFaith,
            onTap: () =>
                _onSelectFaithPreference(ProfileFaithPreference.withoutFaith),
          ),
        ],
      ),
    );
  }

  Widget _buildIntentionsSection(
    AppLocalizations l10n,
    ThemeData theme,
    ProfileState state,
  ) {
    final items = state.referenceData?.intentions ?? const [];
    final showError = _submittedOnce &&
        ProfilePolicy.validateIntentions(_selectedIntentions) != null;

    return ProfileSectionCard(
      title: l10n.profileSectionIntentions,
      subtitle: l10n.profileIntentionsSubtitle,
      trailing: _CounterBadge(
        text: l10n.profileSelectionCounter(
          _selectedIntentions.length,
          ProfilePolicy.maxIntentionsCount,
        ),
        isValid: _selectedIntentions.isNotEmpty,
      ),
      child: ProfileChipSelector(
        items: items,
        selectedKeys: _selectedIntentions,
        maxSelection: ProfilePolicy.maxIntentionsCount,
        onToggle: _toggleIntention,
        emptyLabel: l10n.profileReferenceEmpty,
        keyPrefix: 'profile_intention',
        errorText: showError ? l10n.profileValidationIntentionsRequired : null,
      ),
    );
  }

  Widget _buildValuesSection(
    AppLocalizations l10n,
    ThemeData theme,
    ProfileState state,
  ) {
    final items = state.referenceData?.values ?? const [];
    final showError =
        _submittedOnce && ProfilePolicy.validateValues(_selectedValues) != null;

    return ProfileSectionCard(
      title: l10n.profileSectionValues,
      subtitle: l10n.profileValuesSubtitle,
      trailing: _CounterBadge(
        text: l10n.profileSelectionCounter(
          _selectedValues.length,
          ProfilePolicy.maxValuesCount,
        ),
        isValid: _selectedValues.isNotEmpty,
      ),
      child: ProfileChipSelector(
        items: items,
        selectedKeys: _selectedValues,
        maxSelection: ProfilePolicy.maxValuesCount,
        onToggle: _toggleValue,
        emptyLabel: l10n.profileReferenceEmpty,
        keyPrefix: 'profile_value',
        errorText: showError ? l10n.profileValidationValuesRequired : null,
      ),
    );
  }

  Widget _buildPreferencesSection(AppLocalizations l10n, ThemeData theme) {
    return ProfileSectionCard(
      title: l10n.profileSectionPreferences,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            l10n.profileAgeRangeLabel(_ageRangeMin, _ageRangeMax),
            style: theme.textTheme.titleSmall?.copyWith(
              color: OanyehColors.nuit,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.profileAgeRangeHelper,
            style: theme.textTheme.bodySmall?.copyWith(
              color: OanyehColors.bordeaux,
            ),
          ),
          RangeSlider(
            key: ProfilePage.ageRangeSliderKey,
            min: ProfilePolicy.minAge.toDouble(),
            max: ProfilePolicy.maxAge.toDouble(),
            divisions: ProfilePolicy.maxAge - ProfilePolicy.minAge,
            activeColor: OanyehColors.rubis,
            values: RangeValues(
              _ageRangeMin.toDouble(),
              _ageRangeMax.toDouble(),
            ),
            labels: RangeLabels('$_ageRangeMin', '$_ageRangeMax'),
            onChanged: (RangeValues values) {
              setState(() {
                _ageRangeMin = values.start.round().clamp(
                      ProfilePolicy.minAge,
                      ProfilePolicy.maxAge,
                    );
                _ageRangeMax = values.end.round().clamp(
                      _ageRangeMin,
                      ProfilePolicy.maxAge,
                    );
              });
            },
          ),
          const SizedBox(height: 6),
          SwitchListTile.adaptive(
            key: ProfilePage.discoverableToggleKey,
            contentPadding: EdgeInsets.zero,
            activeTrackColor: OanyehColors.rubis,
            title: Text(
              l10n.profileDiscoverableTitle,
              style: theme.textTheme.titleSmall,
            ),
            subtitle: Text(
              l10n.profileDiscoverableSubtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: OanyehColors.bordeaux,
              ),
            ),
            value: _isDiscoverable,
            onChanged: (bool value) => setState(() => _isDiscoverable = value),
          ),
        ],
      ),
    );
  }

  static const List<ProfileGender> _selectableGenders = <ProfileGender>[
    ProfileGender.woman,
    ProfileGender.man,
  ];

  String _genderLabel(AppLocalizations l10n, ProfileGender gender) {
    return switch (gender) {
      ProfileGender.woman => l10n.profileGenderWoman,
      ProfileGender.man => l10n.profileGenderMan,
      ProfileGender.nonBinary => l10n.profileGenderNonBinary,
      ProfileGender.preferNotToSay ||
      ProfileGender.unknown =>
        l10n.profileGenderPreferNotToSay,
    };
  }
}

class _CounterBadge extends StatelessWidget {
  const _CounterBadge({required this.text, required this.isValid});

  final String text;
  final bool isValid;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isValid
            ? OanyehColors.orDoux.withValues(alpha: 0.22)
            : OanyehColors.rose.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: theme.textTheme.labelSmall?.copyWith(
          color: OanyehColors.nuit,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _FaithOptionCard extends StatelessWidget {
  const _FaithOptionCard({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
    this.badgeText,
    super.key,
  });

  final String title;
  final String subtitle;
  final String? badgeText;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      selected: selected,
      label: title,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: OanyehAnimations.fast,
          curve: OanyehAnimations.selectionCurve,
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: selected
                ? OanyehColors.bordeaux.withValues(alpha: 0.08)
                : OanyehColors.creme,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? OanyehColors.rubis : OanyehColors.rose,
              width: selected ? 1.5 : 1.0,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: selected ? OanyehColors.rubis : OanyehColors.bordeaux,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: OanyehColors.nuit,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: OanyehColors.bordeaux,
                      ),
                    ),
                    if (badgeText != null) ...<Widget>[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: OanyehColors.orDoux.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          badgeText!,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: OanyehColors.nuit,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

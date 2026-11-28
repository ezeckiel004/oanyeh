import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/loading_dots.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/profile_enums.dart';
import '../../domain/entities/user_consent.dart';
import '../providers/profile_notifier.dart';
import '../widgets/faith_consent_dialog.dart';
import '../widgets/profile_feedback_banner.dart';

/// Dedicated RGPD consent management screen (`/profile/consents`, R3 & R4).
class ConsentsPage extends ConsumerStatefulWidget {
  const ConsentsPage({super.key});

  static Key cardKey(ProfileConsentType type) =>
      Key('consent_card_${type.wireName}');

  static Key toggleButtonKey(ProfileConsentType type) =>
      Key('consent_toggle_button_${type.wireName}');

  @override
  ConsumerState<ConsentsPage> createState() => _ConsentsPageState();
}

class _ConsentsPageState extends ConsumerState<ConsentsPage> {
  static const List<ProfileConsentType> _orderedTypes = <ProfileConsentType>[
    ProfileConsentType.sensitiveDataFaithAndValues,
    ProfileConsentType.aiSummaryProcessing,
    ProfileConsentType.termsOfService,
    ProfileConsentType.privacyPolicy,
    ProfileConsentType.ageDeclaration18Plus,
  ];

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() {
      if (!mounted) {
        return Future<void>.value();
      }
      final state = ref.read(profileNotifierProvider);
      if (state.status == ProfileLoadStatus.initial) {
        return ref.read(profileNotifierProvider.notifier).refreshConsents();
      }
      return Future<void>.value();
    });
  }

  Future<void> _handleToggleOptionalConsent({
    required ProfileConsentType consentType,
    required bool currentlyGranted,
  }) async {
    final notifier = ref.read(profileNotifierProvider.notifier);
    notifier.clearFeedback();

    if (consentType == ProfileConsentType.sensitiveDataFaithAndValues) {
      if (currentlyGranted) {
        final confirmed = await showFaithConsentRevokeDialog(context);
        if (!confirmed || !mounted) {
          return;
        }
        await notifier.recordConsent(
          consentType: consentType,
          granted: false,
        );
      } else {
        final accepted = await showFaithConsentDialog(context);
        if (!accepted || !mounted) {
          return;
        }
        await notifier.recordConsent(
          consentType: consentType,
          granted: true,
        );
      }
      return;
    }

    await notifier.recordConsent(
      consentType: consentType,
      granted: !currentlyGranted,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(profileNotifierProvider);

    final feedbackBanner = _buildFeedbackBanner(l10n, state);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profileConsentsTitle),
      ),
      body: SafeArea(
        child: (state.isLoading || state.isUpdatingConsent) &&
                state.consents.isEmpty
            ? Center(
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
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  if (state.failure != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                      child: ProfileFeedbackBanner(
                        message: state.failure!.toLocalizedMessage(l10n),
                        tone: ProfileBannerTone.error,
                      ),
                    ),
                  if (feedbackBanner != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                      child: feedbackBanner,
                    ),
                  Expanded(
                    child: RefreshIndicator(
                      color: OanyehColors.rubis,
                      onRefresh: () => ref
                          .read(profileNotifierProvider.notifier)
                          .refreshConsents(),
                      child: ListView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        children: <Widget>[
                          Text(
                            l10n.profileConsentsSubtitle,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: OanyehColors.bordeaux,
                            ),
                          ),
                          const SizedBox(height: 18),
                          for (final type in _orderedTypes) ...<Widget>[
                            _ConsentCard(
                              key: ConsentsPage.cardKey(type),
                              type: type,
                              consent: state.consentFor(type),
                              isBusy: state.isUpdatingConsent,
                              onToggle: type.isMandatory
                                  ? null
                                  : () => _handleToggleOptionalConsent(
                                        consentType: type,
                                        currentlyGranted: state
                                                .consentFor(type)
                                                ?.isActive ??
                                            false,
                                      ),
                            ),
                            const SizedBox(height: 12),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget? _buildFeedbackBanner(AppLocalizations l10n, ProfileState state) {
    return switch (state.consentFeedback) {
      ProfileConsentFeedback.faithGranted => ProfileFeedbackBanner(
          message: l10n.profileConsentFaithGrantedBanner,
          tone: ProfileBannerTone.success,
        ),
      ProfileConsentFeedback.faithRevoked => ProfileFeedbackBanner(
          message: l10n.profileConsentFaithRevokedBanner,
          tone: ProfileBannerTone.info,
        ),
      ProfileConsentFeedback.updated => ProfileFeedbackBanner(
          message: l10n.profileConsentUpdatedBanner,
          tone: ProfileBannerTone.success,
        ),
      null => null,
    };
  }
}

class _ConsentCard extends StatelessWidget {
  const _ConsentCard({
    required this.type,
    required this.consent,
    required this.isBusy,
    required this.onToggle,
    super.key,
  });

  final ProfileConsentType type;
  final UserConsent? consent;
  final bool isBusy;
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final isActive = consent?.isActive ?? false;
    final isRevoked = consent != null && !isActive;

    final String statusLabel;
    final Color statusBackground;
    final Color statusForeground;

    if (isActive) {
      statusLabel = l10n.profileConsentStatusGranted;
      statusBackground = OanyehColors.orDoux.withValues(alpha: 0.25);
      statusForeground = OanyehColors.nuit;
    } else if (isRevoked) {
      statusLabel = l10n.profileConsentStatusRevoked;
      statusBackground = OanyehColors.rose.withValues(alpha: 0.5);
      statusForeground = OanyehColors.bordeaux;
    } else {
      statusLabel = l10n.profileConsentStatusUnset;
      statusBackground = OanyehColors.creme;
      statusForeground = OanyehColors.bordeaux;
    }

    final (String title, String description) = switch (type) {
      ProfileConsentType.termsOfService => (
          l10n.profileConsentTermsTitle,
          l10n.profileConsentTermsDesc,
        ),
      ProfileConsentType.privacyPolicy => (
          l10n.profileConsentPrivacyTitle,
          l10n.profileConsentPrivacyDesc,
        ),
      ProfileConsentType.ageDeclaration18Plus => (
          l10n.profileConsentAgeTitle,
          l10n.profileConsentAgeDesc,
        ),
      ProfileConsentType.sensitiveDataFaithAndValues => (
          l10n.profileConsentFaithTitle,
          l10n.profileConsentFaithDesc,
        ),
      ProfileConsentType.aiSummaryProcessing ||
      ProfileConsentType.unknown => (
          l10n.profileConsentAiTitle,
          l10n.profileConsentAiDesc,
        ),
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: OanyehColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isActive ? OanyehColors.orDoux : OanyehColors.rose,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: OanyehColors.nuit,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusBackground,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  statusLabel,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: statusForeground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: theme.textTheme.bodySmall?.copyWith(
              color: OanyehColors.bordeaux,
            ),
          ),
          if (consent != null) ...<Widget>[
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 4,
              children: <Widget>[
                Text(
                  l10n.profileConsentPolicyVersionLabel(consent!.policyVersion),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: OanyehColors.nuit.withValues(alpha: 0.72),
                  ),
                ),
                Text(
                  l10n.profileConsentGrantedAtLabel(
                    _formatDate(consent!.grantedAt),
                  ),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: OanyehColors.nuit.withValues(alpha: 0.72),
                  ),
                ),
                if (consent!.revokedAt != null)
                  Text(
                    l10n.profileConsentRevokedAtLabel(
                      _formatDate(consent!.revokedAt!),
                    ),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: OanyehColors.rubis,
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          if (type.isMandatory)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: OanyehColors.creme,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                l10n.profileConsentMandatoryBadge,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: OanyehColors.bordeaux,
                ),
              ),
            )
          else
            Align(
              alignment: Alignment.centerRight,
              child: isActive
                  ? OutlinedButton(
                      key: ConsentsPage.toggleButtonKey(type),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(120, 40),
                      ),
                      onPressed: isBusy ? null : onToggle,
                      child: Text(l10n.profileConsentRevokeAction),
                    )
                  : ElevatedButton(
                      key: ConsentsPage.toggleButtonKey(type),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(120, 40),
                      ),
                      onPressed: isBusy ? null : onToggle,
                      child: Text(l10n.profileConsentGrantAction),
                    ),
            ),
        ],
      ),
    );
  }

  String _formatDate(DateTime dateTime) {
    final utc = dateTime.toUtc();
    final day = utc.day.toString().padLeft(2, '0');
    final month = utc.month.toString().padLeft(2, '0');
    final year = utc.year.toString().padLeft(4, '0');
    return '$day/$month/$year';
  }
}

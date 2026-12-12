import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router/app_routes.dart';
import '../../features/discovery/presentation/providers/discovery_notifier.dart';
import '../../l10n/app_localizations.dart';
import '../theme/oanyeh_colors.dart';

enum OanyehNavTab {
  discovery,
  matches,
  messages,
  profile,
}

/// Consistent, thumb-friendly bottom navigation bar across OANYEH's core hubs
/// (`Découvrir`, `Matchs`, `Messages`, `Profil`).
class OanyehBottomNavBar extends ConsumerWidget {
  const OanyehBottomNavBar({
    required this.currentTab,
    this.discoveryTabKey,
    this.matchesTabKey,
    this.messagesTabKey,
    this.profileTabKey,
    super.key,
  });

  final OanyehNavTab currentTab;
  final Key? discoveryTabKey;
  final Key? matchesTabKey;
  final Key? messagesTabKey;
  final Key? profileTabKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final incomingCount = ref.watch(
      discoveryNotifierProvider.select((DiscoveryState s) => s.incomingInterests.length),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: OanyehColors.white,
        border: const Border(
          top: BorderSide(color: OanyehColors.rose, width: 1.0),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: OanyehColors.nuit.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: <Widget>[
              Expanded(
                child: _NavTabButton(
                  tabKey: discoveryTabKey ?? const Key('nav_tab_discovery'),
                  icon: Icons.explore_outlined,
                  activeIcon: Icons.explore_rounded,
                  label: l10n.navDiscoveryLabel,
                  isActive: currentTab == OanyehNavTab.discovery,
                  theme: theme,
                  onTap: () {
                    if (currentTab != OanyehNavTab.discovery) {
                      context.go(AppRoutes.discovery);
                    }
                  },
                ),
              ),
              Expanded(
                child: _NavTabButton(
                  tabKey: matchesTabKey ?? const Key('nav_tab_matches'),
                  icon: Icons.favorite_outline_rounded,
                  activeIcon: Icons.favorite_rounded,
                  label: l10n.navMatchesLabel,
                  badgeCount: incomingCount,
                  isActive: currentTab == OanyehNavTab.matches,
                  theme: theme,
                  onTap: () {
                    if (currentTab != OanyehNavTab.matches) {
                      context.go(AppRoutes.matches);
                    }
                  },
                ),
              ),
              Expanded(
                child: _NavTabButton(
                  tabKey: messagesTabKey ?? const Key('nav_tab_messages'),
                  icon: Icons.chat_bubble_outline_rounded,
                  activeIcon: Icons.chat_bubble_rounded,
                  label: l10n.navMessagesLabel,
                  isActive: currentTab == OanyehNavTab.messages,
                  theme: theme,
                  onTap: () {
                    if (currentTab != OanyehNavTab.messages) {
                      context.go(AppRoutes.conversations);
                    }
                  },
                ),
              ),
              Expanded(
                child: _NavTabButton(
                  tabKey: profileTabKey ?? const Key('nav_tab_profile'),
                  icon: Icons.person_outline_rounded,
                  activeIcon: Icons.person_rounded,
                  label: l10n.navProfileLabel,
                  isActive: currentTab == OanyehNavTab.profile,
                  theme: theme,
                  onTap: () {
                    if (currentTab != OanyehNavTab.profile) {
                      context.go(AppRoutes.profile);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTabButton extends StatelessWidget {
  const _NavTabButton({
    required this.tabKey,
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isActive,
    required this.theme,
    required this.onTap,
    this.badgeCount = 0,
  });

  final Key tabKey;
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isActive;
  final ThemeData theme;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final foreground = isActive
        ? OanyehColors.bordeaux
        : OanyehColors.nuit.withValues(alpha: 0.62);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: tabKey,
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          constraints: const BoxConstraints(minHeight: 50),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          decoration: BoxDecoration(
            color: isActive
                ? OanyehColors.bordeaux.withValues(alpha: 0.10)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Icon(
                    isActive ? activeIcon : icon,
                    size: 22,
                    color: foreground,
                  ),
                  if (badgeCount > 0)
                    Positioned(
                      right: -10,
                      top: -5,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1.5,
                        ),
                        decoration: BoxDecoration(
                          color: OanyehColors.rubis,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          badgeCount > 9 ? '9+' : '$badgeCount',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: OanyehColors.creme,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            height: 1.1,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: foreground,
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

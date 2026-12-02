import 'package:flutter/material.dart';

import '../../core/accessibility/accessible_icon_button.dart';
import '../../core/design_system.dart';
import '../../core/navigation/app_navigation.dart';
import '../../core/theme/theme_controller.dart';

/// Data for one Stitch bottom tab.
@immutable
class BottomTab {
  const BottomTab({
    required this.label,
    required this.filledIcon,
    required this.outlinedIcon,
  });

  final String label;
  final IconData filledIcon;
  final IconData outlinedIcon;
}

const List<BottomTab> kBottomTabs = [
  BottomTab(
    label: 'Home',
    filledIcon: Icons.home_rounded,
    outlinedIcon: Icons.home_outlined,
  ),
  BottomTab(
    label: 'Accounts',
    filledIcon: Icons.account_balance_wallet_rounded,
    outlinedIcon: Icons.account_balance_wallet_outlined,
  ),
  BottomTab(
    label: 'Alerts',
    filledIcon: Icons.notifications_rounded,
    outlinedIcon: Icons.notifications_none_rounded,
  ),
  BottomTab(
    label: 'Profile',
    filledIcon: Icons.person_rounded,
    outlinedIcon: Icons.person_outline_rounded,
  ),
  BottomTab(
    label: 'Settings',
    filledIcon: Icons.settings_rounded,
    outlinedIcon: Icons.settings_outlined,
  ),
];

/// Five-destination bottom navigation bar with comfortable touch targets.
/// Used as the permanent bottom navigation across main app sections.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    this.currentIndex,
    this.showNotificationDot,
    this.onTap,
  });

  final int? currentIndex;
  final bool? showNotificationDot;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    final nav = AppNavigation.current;
    final resolvedIndex = currentIndex ?? nav?.tabIndex ?? 0;
    final resolvedDot = showNotificationDot ?? nav?.showNotificationDot ?? false;
    final resolvedOnTap = onTap ?? (nav != null ? nav.openTab : (_) {});

    final palette = AppColors.of(context);
    final inactiveColor = palette.isDark
        ? StitchColors.slate400
        : StitchColors.slate500;

    return Container(
      decoration: BoxDecoration(
        color: palette.surface.withValues(alpha: 0.95),
        border: Border(top: BorderSide(color: palette.border)),
        boxShadow: AppShadows.bottomNav,
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: AppSpacing.xs),
        child: SizedBox(
          height: AppSpacing.bottomNavHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              for (var i = 0; i < kBottomTabs.length; i++)
                _NavItem(
                  tab: kBottomTabs[i],
                  selected: resolvedIndex == i,
                  showNotificationDot: i == 2 && resolvedDot,
                  activeColor: palette.primary,
                  inactiveColor: inactiveColor,
                  onTap: () => resolvedOnTap(i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.tab,
    required this.selected,
    required this.showNotificationDot,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  final BottomTab tab;
  final bool selected;
  final bool showNotificationDot;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? activeColor : inactiveColor;

    return semanticallyLabeledNavItem(
      label: showNotificationDot
          ? '${tab.label}, unread notifications'
          : tab.label,
      selected: selected,
      child: SizedBox(
        width: 72,
        height: AppSpacing.bottomNavHeight,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.md),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 28,
                  height: 28,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        selected ? tab.filledIcon : tab.outlinedIcon,
                        size: 26,
                        color: color,
                      ),
                      if (showNotificationDot)
                        Positioned(
                          top: -1,
                          right: -1,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: StitchColors.notifRose,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tab.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style:
                      (selected
                              ? AppTypography.navLabelActive
                              : AppTypography.navLabel)
                          .copyWith(color: color),
                ),
                const SizedBox(height: 3),
                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: selected ? activeColor : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

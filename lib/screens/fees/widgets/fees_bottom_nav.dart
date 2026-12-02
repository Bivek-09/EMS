import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Translucent four-tab bar from the reference. Accounts is the active tab;
/// the other three tabs keep the existing app navigation reachable.
class FeesBottomNav extends StatelessWidget {
  const FeesBottomNav({
    super.key,
    required this.onHomeTap,
    required this.onCalendarTap,
    required this.onMoreTap,
  });

  final VoidCallback onHomeTap;
  final VoidCallback onCalendarTap;
  final VoidCallback onMoreTap;

  static const List<(String label, IconData icon)> _tabs = [
    ('Home', Icons.home),
    ('Calendar', Icons.calendar_month),
    ('Accounts', Icons.account_balance_wallet),
    ('More', Icons.grid_view),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    const activeIndex = 2;
    final actions = [onHomeTap, onCalendarTap, () {}, onMoreTap];

    return Container(
      decoration: BoxDecoration(
        color: palette.feesCard.withValues(alpha: 0.9),
        boxShadow: AppShadows.feesNav,
      ),
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.paddingOf(context).bottom,
            ),
            child: SizedBox(
              height: 64,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  for (var i = 0; i < _tabs.length; i++)
                    _NavItem(
                      label: _tabs[i].$1,
                      icon: _tabs[i].$2,
                      active: i == activeIndex,
                      color: i == activeIndex
                          ? palette.feesPrimaryInk
                          : palette.feesMuted,
                      onTap: actions[i],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.active,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool active;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          constraints: const BoxConstraints(minWidth: 56, minHeight: 48),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 24, color: color),
              const SizedBox(height: 2),
              Text(
                label,
                style: AppTypography.feesNavLabel.copyWith(
                  color: color,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (active) ...[
                const SizedBox(height: 4),
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

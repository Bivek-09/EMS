import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Translucent four-tab bar from the reference. Calendar is the active tab;
/// the other three open screens that already exist in the application.
class HolidaysBottomNav extends StatelessWidget {
  const HolidaysBottomNav({
    super.key,
    required this.onHomeTap,
    required this.onCalendarTap,
    required this.onAccountTap,
    required this.onMoreTap,
  });

  final VoidCallback onHomeTap;
  final VoidCallback onCalendarTap;
  final VoidCallback onAccountTap;
  final VoidCallback onMoreTap;

  static const List<(String label, IconData icon)> _tabs = [
    ('Home', Icons.home),
    ('Calendar', Icons.calendar_month),
    ('Account', Icons.account_balance_wallet),
    ('More', Icons.grid_view),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    const activeIndex = 1;
    final actions = [onHomeTap, onCalendarTap, onAccountTap, onMoreTap];

    return Container(
      decoration: BoxDecoration(
        color: palette.holidaysCard.withValues(alpha: 0.92),
        boxShadow: AppShadows.holidaysNav,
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
                          ? palette.primary
                          : palette.holidaysMuted,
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
          constraints: const BoxConstraints(minWidth: 56, minHeight: 44),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 22, color: color),
              const SizedBox(height: 2),
              Text(
                label,
                style: AppTypography.holidaysNavLabel.copyWith(color: color),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

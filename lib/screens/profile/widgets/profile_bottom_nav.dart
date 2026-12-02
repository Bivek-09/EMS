import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Translucent four-tab bar with Account selected, matching the reference.
class ProfileBottomNav extends StatelessWidget {
  const ProfileBottomNav({
    super.key,
    required this.labels,
    required this.onHomeTap,
    required this.onCalendarTap,
    required this.onMoreTap,
  });

  final Map<String, String> labels;
  final VoidCallback onHomeTap;
  final VoidCallback onCalendarTap;
  final VoidCallback onMoreTap;

  static const List<(String key, String label, IconData icon)> _tabs = [
    ('home', 'Home', Icons.home),
    ('account', 'Account', Icons.person),
    ('calendar', 'Calendar', Icons.calendar_today),
    ('more', 'More', Icons.grid_view),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    const activeIndex = 1;
    final actions = [onHomeTap, () {}, onCalendarTap, onMoreTap];

    return Container(
      decoration: BoxDecoration(
        color: palette.profileCard.withValues(alpha: 0.95),
        boxShadow: AppShadows.profileNav,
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
                children: [
                  for (var i = 0; i < _tabs.length; i++)
                    _NavItem(
                      label: labels[_tabs[i].$1] ?? _tabs[i].$2,
                      icon: _tabs[i].$3,
                      active: i == activeIndex,
                      color: i == activeIndex
                          ? palette.profileContainerInk
                          : palette.profileMuted,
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
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 24, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                style: AppTypography.profileLabelMd.copyWith(
                  color: color,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                ),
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

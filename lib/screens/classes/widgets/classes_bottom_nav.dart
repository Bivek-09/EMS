import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// The reference's fixed four-item bottom bar with a translucent blurred
/// surface. "Classes" is the active tab; every tab reports its index so the
/// host can reuse the screens already built in this application.
class ClassesBottomNav extends StatelessWidget {
  const ClassesBottomNav({super.key, required this.onTabSelected});

  final ValueChanged<int> onTabSelected;

  static const List<(String label, IconData icon)> _tabs = [
    ('Home', Icons.home),
    ('Account', Icons.account_circle),
    ('Classes', Icons.menu_book),
    ('More', Icons.grid_view),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    const activeIndex = 2;

    return Container(
      height: 80 + MediaQuery.paddingOf(context).bottom,
      decoration: BoxDecoration(
        color: palette.classesLowest.withValues(alpha: 0.95),
        boxShadow: AppShadows.classesNav,
      ),
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.paddingOf(context).bottom,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (var i = 0; i < _tabs.length; i++)
                  _NavItem(
                    label: _tabs[i].$1,
                    icon: _tabs[i].$2,
                    active: i == activeIndex,
                    palette: palette,
                    onTap: () => onTabSelected(i),
                  ),
              ],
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
    required this.palette,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool active;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? palette.primary : palette.classesVariant;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          constraints: const BoxConstraints(minWidth: 64),
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 24, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                style: AppTypography.classesLabelSm.copyWith(
                  color: color,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

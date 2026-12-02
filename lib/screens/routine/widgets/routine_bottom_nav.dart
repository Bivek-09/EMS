import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// The Routine reference's four-tab bar. "Alerts" from the previous shell is
/// not present in this design; the existing shell remains reachable through
/// the Home, Account and More tabs via [onTabSelected].
class RoutineBottomNav extends StatelessWidget {
  const RoutineBottomNav({
    super.key,
    required this.activeIndex,
    required this.onTabSelected,
  });

  final int activeIndex;
  final ValueChanged<int> onTabSelected;

  static const List<(String label, IconData icon)> _tabs = [
    ('Home', Icons.home),
    ('Account', Icons.person),
    ('Routine', Icons.calendar_month),
    ('More', Icons.more_horiz),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: EdgeInsets.fromLTRB(
        24,
        8,
        24,
        8 + MediaQuery.paddingOf(context).bottom,
      ),
      decoration: BoxDecoration(
        color: palette.surface,
        border: Border(top: BorderSide(color: palette.border)),
        boxShadow: AppShadows.routineNav,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (var i = 0; i < _tabs.length; i++)
            _NavItem(
              label: _tabs[i].$1,
              icon: _tabs[i].$2,
              active: i == activeIndex,
              onTap: () => onTabSelected(i),
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final color = active
        ? palette.primary
        : (palette.isDark ? palette.textMuted : StitchColors.gray400);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: FittedBox(child: Icon(icon, size: 20, color: color)),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style:
                  (active
                          ? AppTypography.routineNavLabelActive
                          : AppTypography.routineNavLabel)
                      .copyWith(color: color),
            ),
            const SizedBox(height: 2),
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: active ? palette.primary : Colors.transparent,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

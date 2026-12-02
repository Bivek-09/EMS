import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// The reference's `data-purpose="bottom-navigation-bar"` plus the iOS home
/// indicator directly beneath it. Activities is the active tab; the other
/// three tabs navigate to the screens already built in this application.
class ActivitiesBottomNav extends StatelessWidget {
  const ActivitiesBottomNav({super.key, required this.onTabSelected});

  final ValueChanged<int> onTabSelected;

  static const List<(String label, IconData icon)> _tabs = [
    ('Home', Icons.home_outlined),
    ('Account', Icons.person_outline),
    ('Activities', Icons.calendar_month_outlined),
    ('More', Icons.menu),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    const activeIndex = 2;

    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        border: Border(top: BorderSide(color: palette.border)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              8,
              16,
              8 + MediaQuery.paddingOf(context).bottom,
            ),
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
                        : (palette.isDark
                              ? palette.textMuted
                              : StitchColors.slate400),
                    onTap: () => onTabSelected(i),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              width: 128,
              height: 4,
              decoration: BoxDecoration(
                color: StitchColors.slate200,
                borderRadius: BorderRadius.circular(AppRadii.pill),
              ),
            ),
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
    final palette = AppColors.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Center(child: Icon(icon, size: 20, color: color)),
                  if (active)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: Border.all(color: palette.surface, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style:
                  (active
                          ? AppTypography.activitiesNavLabelActive
                          : AppTypography.activitiesNavLabel)
                      .copyWith(color: color),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

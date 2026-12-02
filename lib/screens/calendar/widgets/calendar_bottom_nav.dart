import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// The four-tab bottom bar from the reference. "Calendar" is the active tab;
/// the other three open the screens already present in the application.
class CalendarBottomNav extends StatelessWidget {
  const CalendarBottomNav({super.key, required this.onTabSelected});

  final ValueChanged<int> onTabSelected;

  static const List<(String label, IconData icon)> _tabs = [
    ('Home', Icons.home),
    ('Account', Icons.person),
    ('Calendar', Icons.calendar_month),
    ('More', Icons.more_horiz),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    const activeIndex = 2;

    return Container(
      decoration: BoxDecoration(
        color: palette.surface.withValues(alpha: 0.95),
        boxShadow: AppShadows.calendarNav,
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          4,
          0,
          4,
          MediaQuery.paddingOf(context).bottom,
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
                      : StitchColors.onSurfaceVariantFixed,
                  onTap: () => onTabSelected(i),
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
        borderRadius: BorderRadius.circular(8),
        child: Container(
          constraints: const BoxConstraints(minWidth: 56, minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 22, color: color),
              const SizedBox(height: 2),
              Text(
                label,
                style:
                    (active
                            ? AppTypography.calendarLabelMd
                            : AppTypography.calendarLabelSm)
                        .copyWith(color: color),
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

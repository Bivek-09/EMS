import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Homework reference bottom bar: Home, Homework, Routine, Notices (with dot)
/// and More. Painted on an opaque surface — no unclipped backdrop filter, so
/// the tab content behind it stays sharp.
class HomeworkBottomNav extends StatelessWidget {
  const HomeworkBottomNav({
    super.key,
    required this.onOpenHome,
    required this.onOpenRoutine,
    required this.onOpenNotices,
    required this.onOpenMore,
  });

  final VoidCallback onOpenHome;
  final VoidCallback onOpenRoutine;
  final VoidCallback onOpenNotices;
  final VoidCallback onOpenMore;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: EdgeInsets.fromLTRB(
        8,
        6,
        8,
        6 + MediaQuery.paddingOf(context).bottom,
      ),
      decoration: BoxDecoration(
        color: palette.surface,
        border: Border(top: BorderSide(color: palette.homeworkDivider)),
        boxShadow: AppShadows.homeworkNav,
      ),
      child: Row(
        children: [
          _NavItem(icon: Icons.home_outlined, label: 'Home', onTap: onOpenHome),
          const _NavItem(
            icon: Icons.menu_book,
            label: 'Homework',
            active: true,
          ),
          _NavItem(
            icon: Icons.calendar_month_outlined,
            label: 'Routine',
            onTap: onOpenRoutine,
          ),
          _NavItem(
            icon: Icons.notifications_none,
            label: 'Notices',
            showDot: true,
            onTap: onOpenNotices,
          ),
          _NavItem(icon: Icons.more_horiz, label: 'More', onTap: onOpenMore),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
    this.showDot = false,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final bool showDot;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final color = active ? palette.primary : palette.homeworkMuted;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.md),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(icon, size: 20, color: color),
                    if (showDot)
                      Positioned(
                        right: -1,
                        top: -1,
                        child: Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: StitchColors.homeworkRose600,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: palette.surface,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style:
                      (active
                              ? AppTypography.homeworkNavLabelActive
                              : AppTypography.homeworkNavLabel)
                          .copyWith(color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

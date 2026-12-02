import 'package:flutter/material.dart';

import '../../../core/navigation/app_navigation.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Crimson header for the Routine screen.
class RoutineHeader extends StatelessWidget {
  const RoutineHeader({
    super.key,
    this.onBack,
    required this.onCalendarTap,
  });

  final VoidCallback? onBack;
  final VoidCallback onCalendarTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    final topInset = MediaQuery.viewPaddingOf(context).top;
    return Container(
      decoration: BoxDecoration(
        color: palette.primary,
        boxShadow: AppShadows.routineHeader,
      ),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        topInset + 8,
        AppSpacing.screenHorizontal,
        12,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 44,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _HeaderButton(
                  tooltip: 'Back',
                  icon: Icons.arrow_back,
                  onTap: () => onBack != null ? onBack!() : AppNavigation.handleBack(context),
                  iconColor: palette.onPrimary,
                ),
                Text(
                  'Routine',
                  style: AppTypography.routineHeaderTitle.copyWith(
                    color: palette.onPrimary,
                  ),
                ),
                _HeaderButton(
                  tooltip: 'Class Info',
                  icon: Icons.calendar_today_outlined,
                  onTap: onCalendarTap,
                  iconColor: palette.onPrimary.withValues(alpha: 0.90),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    required this.tooltip,
    required this.icon,
    required this.onTap,
    required this.iconColor,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            width: 32,
            height: 32,
            child: Icon(icon, size: 20, color: iconColor),
          ),
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';

import '../../../core/navigation/app_navigation.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// The School Calendar reference header: `pt-safe` + a 64px crimson action
/// row with back, title, notifications (with unread dot) and profile avatar.
class CalendarHeader extends StatelessWidget {
  const CalendarHeader({
    super.key,
    this.onBack,
    required this.onNotificationsTap,
  });

  final VoidCallback? onBack;
  final VoidCallback onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    final topInset = MediaQuery.viewPaddingOf(context).top;
    return Container(
      decoration: BoxDecoration(
        color: palette.primary,
        boxShadow: AppShadows.calendarHeader,
      ),
      padding: EdgeInsets.only(top: topInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 64,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _HeaderIconButton(
                        tooltip: 'Go Back',
                        icon: Icons.arrow_back,
                        color: palette.onPrimary,
                        onTap: () => onBack != null ? onBack!() : AppNavigation.handleBack(context),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'School Calendar',
                        style: AppTypography.calendarHeadlineSm.copyWith(
                          color: palette.onPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _HeaderIconButton(
                        tooltip: 'Notifications',
                        icon: Icons.notifications,
                        color: palette.onPrimary,
                        badge: true,
                        onTap: onNotificationsTap,
                      ),
                      const SizedBox(width: 4),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: StitchColors.calendarPrimary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.person,
                          size: 18,
                          color: palette.onPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.tooltip,
    required this.icon,
    required this.color,
    required this.onTap,
    this.badge = false,
  });

  final String tooltip;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final bool badge;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          child: SizedBox(
            width: 44,
            height: 44,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Icon(icon, size: 24, color: color),
                if (badge)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: StitchColors.calendarSecondaryContainer,
                        shape: BoxShape.circle,
                        border: Border.all(color: palette.primary, width: 2),
                      ),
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

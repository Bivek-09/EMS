import 'package:flutter/material.dart';

import '../../../core/navigation/app_navigation.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Fixed `bg-primary-container` header with back, title, notifications badge
/// and the quick-edit avatar button from the Profile reference.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.title,
    this.onBack,
    required this.onNotificationsTap,
    required this.onEditTap,
    this.showNotificationDot = true,
  });

  final String title;
  final VoidCallback? onBack;
  final VoidCallback onNotificationsTap;
  final VoidCallback onEditTap;
  final bool showNotificationDot;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    final topInset = MediaQuery.viewPaddingOf(context).top;
    return Container(
      decoration: BoxDecoration(
        color: palette.profileHeaderBg,
        boxShadow: AppShadows.profileHeader,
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
                  _HeaderButton(
                    tooltip: 'Go back',
                    icon: Icons.arrow_back,
                    size: 24,
                    color: palette.onPrimary,
                    onTap: () => onBack != null ? onBack!() : AppNavigation.handleBack(context),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      style: AppTypography.profileHeadlineSm.copyWith(
                        color: palette.onPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _HeaderButton(
                    tooltip: 'Notifications',
                    icon: Icons.notifications,
                    size: 22,
                    color: palette.onPrimary,
                    showDot: showNotificationDot,
                    onTap: onNotificationsTap,
                  ),
                  const SizedBox(width: 4),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onEditTap,
                      customBorder: const CircleBorder(),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: palette.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.edit,
                          size: 18,
                          color: palette.onPrimary,
                        ),
                      ),
                    ),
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

class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    required this.tooltip,
    required this.icon,
    required this.size,
    required this.color,
    required this.onTap,
    this.showDot = false,
  });

  final String tooltip;
  final IconData icon;
  final double size;
  final Color color;
  final VoidCallback onTap;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(icon, size: size, color: color),
                if (showDot)
                  Positioned(
                    top: 11,
                    right: 11,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.of(context).profileSecondaryContainer,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.of(context).profileHeaderBg,
                          width: 2,
                        ),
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

import 'package:flutter/material.dart';

import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/accessibility/accessible_icon_button.dart';

/// Fixed crimson app bar from the Stitch shell: 44px status area + 56px action
/// row = 100px, with the subtitle updated per active tab.
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({
    super.key,
    required this.subtitle,
    required this.showNotificationDot,
    required this.onNotificationsTap,
    required this.onProfileTap,
  });

  final String subtitle;
  final bool showNotificationDot;
  final VoidCallback onNotificationsTap;
  final VoidCallback onProfileTap;

  @override
  Size get preferredSize => const Size.fromHeight(AppSpacing.headerHeight);

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final topInset = MediaQuery.viewPaddingOf(context).top;

    return Container(
      padding: EdgeInsets.only(top: topInset),
      decoration: BoxDecoration(
        color: palette.primary,
        boxShadow: AppShadows.header,
      ),
      child: SizedBox(
        height: 56,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.xs,
            AppSpacing.xl,
            AppSpacing.sm,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Brand block.
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: palette.headerIconTint,
                      borderRadius: BorderRadius.circular(AppRadii.lg),
                      border: Border.all(color: palette.headerIconBorder),
                    ),
                    child: const Icon(
                      Icons.school_rounded,
                      size: 23,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Guras EMS',
                          style: AppTypography.headerTitle.copyWith(
                            color: palette.onPrimary,
                          ),
                        ),
                        Text(
                          subtitle.toUpperCase(),
                          style: AppTypography.headerSubtitle.copyWith(
                            color: palette.headerSubtitle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  // Notification bell.
                  semanticallyLabeledNavItem(
                    label: showNotificationDot
                        ? 'Notifications, unread alerts'
                        : 'Notifications',
                    selected: false,
                    child: InkWell(
                      onTap: onNotificationsTap,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      child: SizedBox(
                        width: 40,
                        height: 40,
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: palette.headerButtonTint,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.notifications_outlined,
                                size: 22,
                                color: Colors.white,
                              ),
                            ),
                            if (showNotificationDot)
                              Positioned(
                                top: 8,
                                right: 8,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: StitchColors.headerNotifRose,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: palette.primary,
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
                  const SizedBox(width: AppSpacing.sm),
                  // Profile circle.
                  semanticallyLabeledNavItem(
                    label: 'Open student profile',
                    selected: false,
                    child: InkWell(
                      onTap: onProfileTap,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          shape: BoxShape.circle,
                          border: Border.all(color: palette.headerIconBorder),
                        ),
                        child: const Icon(
                          Icons.person_outline,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}

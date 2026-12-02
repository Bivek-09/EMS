import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/navigation/app_navigation.dart';
import '../../../core/theme/theme_controller.dart';

/// Fixed crimson app bar with the reference status area, brand block,
/// notification bell and profile button. The subtitle follows the active tab.
class PortalHeader extends StatelessWidget {
  const PortalHeader({
    super.key,
    required this.subtitle,
    required this.showNotificationDot,
    required this.onNotificationsTap,
    required this.onProfileTap,
    this.onBack,
  });

  final String subtitle;
  final bool showNotificationDot;
  final VoidCallback onNotificationsTap;
  final VoidCallback onProfileTap;

  /// Back navigation. Falls back to navigator/history-aware safe back.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final topInset = MediaQuery.viewPaddingOf(context).top;

    return Container(
      decoration: BoxDecoration(
        color: palette.primary,
        boxShadow: AppShadows.portalHeader,
      ),
      padding: EdgeInsets.only(top: topInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 56,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: Row(
                children: [
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => onBack != null
                          ? onBack!()
                          : AppNavigation.handleBack(context),
                      customBorder: const CircleBorder(),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: palette.headerButtonTint,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          size: 22,
                          color: palette.onPrimary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Guras EMS',
                          style: AppTypography.portalAppName.copyWith(
                            color: palette.onPrimary,
                          ),
                        ),
                        Text(
                          subtitle.toUpperCase(),
                          style: AppTypography.portalAppSubtitle.copyWith(
                            color: palette.headerSubtitle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Material(
                    color: palette.headerButtonTint,
                    borderRadius: BorderRadius.circular(999),
                    child: InkWell(
                      onTap: onNotificationsTap,
                      customBorder: const CircleBorder(),
                      child: SizedBox(
                        width: 40,
                        height: 40,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.notifications_none,
                              size: 22,
                              color: palette.onPrimary,
                            ),
                            if (showNotificationDot)
                              Positioned(
                                top: 8,
                                right: 8,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: StitchColors.portalHeaderDot,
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
                  const SizedBox(width: 8),
                  Material(
                    color: Colors.black.withValues(alpha: 0.20),
                    borderRadius: BorderRadius.circular(999),
                    child: InkWell(
                      onTap: onProfileTap,
                      customBorder: const CircleBorder(),
                      child: SizedBox(
                        width: 36,
                        height: 36,
                        child: Icon(
                          Icons.person_outline,
                          size: 20,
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

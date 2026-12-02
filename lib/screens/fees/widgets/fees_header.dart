import 'package:flutter/material.dart';

import '../../../core/navigation/app_navigation.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Fixed `bg-primary-container` header from the Fee And Accounts reference:
/// back, title, receipt history, notifications with a rose dot and the profile
/// avatar. Only the colours are theme-dependent.
class FeesHeader extends StatelessWidget {
  const FeesHeader({
    super.key,
    this.onBack,
    required this.onReceiptTap,
    required this.onNotificationsTap,
  });

  final VoidCallback? onBack;
  final VoidCallback onReceiptTap;
  final VoidCallback onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final topInset = MediaQuery.viewPaddingOf(context).top;
    return Container(
      decoration: BoxDecoration(
        color: palette.feesHeaderBg,
        boxShadow: AppShadows.feesHeader,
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
                    tooltip: 'Go Back',
                    icon: Icons.arrow_back,
                    size: 24,
                    color: palette.onPrimary,
                    onTap: () => onBack != null ? onBack!() : AppNavigation.handleBack(context),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      'Fee And Accounts',
                      style: AppTypography.feesTitle.copyWith(
                        color: palette.onPrimary,
                        letterSpacing: -0.4,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  _HeaderButton(
                    tooltip: 'Receipt and Payment History',
                    icon: Icons.receipt_long,
                    size: 22,
                    color: palette.onPrimary,
                    onTap: onReceiptTap,
                  ),
                  _HeaderButton(
                    tooltip: 'Notifications',
                    icon: Icons.notifications,
                    size: 22,
                    color: palette.onPrimary,
                    showDot: true,
                    onTap: onNotificationsTap,
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: palette.primary,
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
    final palette = AppColors.of(context);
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
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: palette.feesSecondaryContainer,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: palette.feesHeaderBg,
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

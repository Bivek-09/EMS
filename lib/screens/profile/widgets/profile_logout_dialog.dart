import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/floating_toast.dart';

/// `modal-logout`: centred confirmation with cancel, sign out and the sibling
/// account demo switch.
Future<void> showLogoutDialog({
  required BuildContext context,
  required VoidCallback onSwitchUser,
}) {
  return showDialog<void>(
    context: context,
    barrierColor: StitchColors.scrimModal,
    builder: (dialogContext) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: AppColors.of(dialogContext).profileCard,
        child: LogoutDialogContent(onSwitchUser: onSwitchUser),
      ),
    ),
  );
}

class LogoutDialogContent extends StatelessWidget {
  const LogoutDialogContent({super.key, required this.onSwitchUser});

  final VoidCallback onSwitchUser;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: palette.profileErrorBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.power_settings_new,
              size: 24,
              color: palette.profileErrorInk,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Confirm Sign Out',
            style: AppTypography.profileHeadlineSm.copyWith(
              color: palette.profileInk,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Are you sure you want to exit your student session on Guras EMS?',
            textAlign: TextAlign.center,
            style: AppTypography.profileBodySm.copyWith(
              color: palette.profileFaint,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ProfileDialogButton(
                  label: 'Cancel',
                  filled: false,
                  palette: palette,
                  onTap: () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ProfileDialogButton(
                  label: 'Sign Out',
                  palette: palette,
                  onTap: () {
                    Navigator.of(context).pop();
                    FloatingToast.show(
                      context,
                      'Signed out. Redirecting to login portal...',
                      bottom: true,
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                Navigator.of(context).pop();
                onSwitchUser();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  'Switch to Sibling / Another Account',
                  textAlign: TextAlign.center,
                  style: AppTypography.profileBodySm.copyWith(
                    color: palette.profileContainerInk,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileDialogButton extends StatelessWidget {
  const ProfileDialogButton({
    super.key,
    required this.label,
    required this.palette,
    required this.onTap,
    this.filled = true,
  });

  final String label;
  final AppPalette palette;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: filled ? palette.primary : palette.profileHigh,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.profileLabelMd.copyWith(
              color: filled ? palette.onPrimary : palette.profileInk,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

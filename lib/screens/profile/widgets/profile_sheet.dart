import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Opens a Profile bottom sheet with the reference blurred scrim.
Future<T?> showProfileSheet<T>({
  required BuildContext context,
  required Widget Function(BuildContext context) builder,
  double maxHeightFactor = 0.9,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: StitchColors.scrimModal,
    builder: (sheetContext) => Stack(
      children: [
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: const SizedBox.expand(),
          ),
        ),
        Align(alignment: Alignment.bottomCenter, child: builder(sheetContext)),
      ],
    ),
  );
}

/// Common chrome for every Profile sheet: drag handle, icon/title header,
/// close affordance, scrollable body and an optional full-width footer button.
class ProfileSheet extends StatelessWidget {
  const ProfileSheet({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.icon,
    this.headerTrailing,
    this.footer,
    this.maxHeightFactor = 0.9,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final Widget? headerTrailing;
  final Widget child;
  final Widget? footer;
  final double maxHeightFactor;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: 480,
        maxHeight: MediaQuery.sizeOf(context).height * maxHeightFactor,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: palette.profileCard,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 24,
              offset: Offset(0, -8),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: 20,
            bottom: 20 + MediaQuery.paddingOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 48,
                  height: 6,
                  decoration: BoxDecoration(
                    color: palette.profileDivider,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    if (icon != null) ...[
                      Icon(icon, size: 22, color: palette.profileContainerInk),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: AppTypography.profileHeadlineSm.copyWith(
                              color: palette.profileInk,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (subtitle != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              subtitle!,
                              style: AppTypography.profileBodySm.copyWith(
                                color: palette.profileFaint,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    headerTrailing ?? const ProfileCloseButton(),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: child,
                ),
              ),
              if (footer != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: footer,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Standard circular close button used by every sheet header.
class ProfileCloseButton extends StatelessWidget {
  const ProfileCloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => Navigator.of(context).pop(),
        customBorder: const CircleBorder(),
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: palette.profileChip,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.close, size: 18, color: palette.profileMuted),
        ),
      ),
    );
  }
}

/// Full-width primary action used as a sheet footer.
class ProfileFooterButton extends StatelessWidget {
  const ProfileFooterButton({
    super.key,
    required this.label,
    required this.onTap,
    this.filled = true,
  });

  final String label;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: filled ? palette.profileContainerInk : palette.profileHigh,
            borderRadius: BorderRadius.circular(12),
            boxShadow: filled
                ? const [
                    BoxShadow(
                      color: Color(0x29000000),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.profileLabelLg.copyWith(
              color: filled ? palette.onPrimary : palette.profileInk,
            ),
          ),
        ),
      ),
    );
  }
}

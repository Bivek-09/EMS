import 'package:flutter/material.dart';

import '../accessibility/accessible_icon_button.dart';
import '../design_system.dart';
import '../theme/theme_controller.dart';

/// Presents the reusable interactive modal sheet from the Stitch design.
///
/// Structure mirrors the HTML exactly: drag handle, bordered title row with a
/// tinted icon box and close button, then a scrollable content region.
Future<void> showAppBottomSheet({
  required BuildContext context,
  required String title,
  required IconData icon,
  required Widget content,
  Color? iconColor,
  Color? iconBackground,
}) {
  final palette = AppColors.of(context);

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: StitchColors.scrimSheet,
    builder: (sheetContext) => _AppBottomSheet(
      title: title,
      icon: icon,
      content: content,
      iconColor: iconColor ?? palette.primary,
      iconBackground:
          iconBackground ??
          (palette.isDark ? palette.secondary : StitchColors.rose50),
    ),
  );
}

class _AppBottomSheet extends StatelessWidget {
  const _AppBottomSheet({
    required this.title,
    required this.icon,
    required this.content,
    required this.iconColor,
    required this.iconBackground,
  });

  final String title;
  final IconData icon;
  final Widget content;
  final Color iconColor;
  final Color iconBackground;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final safeBottom = MediaQuery.paddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.86,
        ),
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppRadii.sheet),
            topRight: Radius.circular(AppRadii.sheet),
          ),
          border: Border(top: BorderSide(color: palette.border)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 32,
              offset: Offset(0, -8),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.lg,
            AppSpacing.xl,
            AppSpacing.xl + safeBottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag handle (w-12 h-1.5 rounded-full bg-slate-300 mb-4).
              Center(
                child: Container(
                  width: 48,
                  height: 6,
                  decoration: BoxDecoration(
                    color: palette.isDark
                        ? StitchColors.slate600
                        : StitchColors.slate300,
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Title row (pb-3 border-b).
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: iconBackground,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    child: Icon(icon, size: 20, color: iconColor),
                  ),
                  const SizedBox(width: AppSpacing.sm + 2),
                  Expanded(
                    child: Text(
                      title,
                      style: AppTypography.titleMedium.copyWith(
                        color: palette.textStrong,
                      ),
                    ),
                  ),
                  AccessibleIconButton(
                    label: 'Close sheet',
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: palette.isDark
                            ? palette.secondary
                            : StitchColors.slate100,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close,
                        size: 18,
                        color: palette.isDark
                            ? palette.textMuted
                            : StitchColors.slate500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Divider(
                height: 1,
                color: palette.isDark ? palette.border : StitchColors.slate100,
              ),
              // Scrollable content (py-4, max-h 70vh).
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: content,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

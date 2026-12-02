import 'package:flutter/material.dart';

import '../design_system.dart';
import '../theme/theme_controller.dart';

/// Small shared primitives for the Stitch modal sheets. They only use semantic
/// colours, so every sheet follows the active global theme automatically.
class SheetTintedBox extends StatelessWidget {
  const SheetTintedBox({
    super.key,
    required this.child,
    this.color,
    this.borderColor,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.radius = AppRadii.md,
  });

  final Widget child;
  final Color? color;
  final Color? borderColor;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? palette.secondarySubtle,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor ?? palette.border),
      ),
      child: child,
    );
  }
}

class SheetInfoRow extends StatelessWidget {
  const SheetInfoRow({
    super.key,
    required this.label,
    required this.value,
    this.emphasizeValue = true,
  });

  final String label;
  final String value;
  final bool emphasizeValue;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.bodySmall.copyWith(color: palette.textMuted),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: AppTypography.bodySmall.copyWith(
              color: palette.textStrong,
              fontWeight: emphasizeValue ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class SheetPrimaryButton extends StatelessWidget {
  const SheetPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: palette.primary,
          foregroundColor: palette.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          textStyle: const TextStyle(
            fontFamily: AppTypography.family,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        child: icon == null
            ? Text(label)
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 16),
                  const SizedBox(width: 6),
                  Text(label),
                ],
              ),
      ),
    );
  }
}

class SheetBadge extends StatelessWidget {
  const SheetBadge({
    super.key,
    required this.label,
    required this.color,
    required this.background,
  });

  final String label;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadii.sm),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: AppTypography.family,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          height: 1.2,
        ).copyWith(color: color),
      ),
    );
  }
}

/// Native equivalent of the prototype's `alert(...)` calls. No fake backend
/// state is created — the user simply receives clear feedback.
void showStitchToast(BuildContext context, String message) {
  final palette = AppColors.of(context);
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message,
        style: const TextStyle(fontFamily: AppTypography.family, fontSize: 12),
      ),
      backgroundColor: palette.isDark ? palette.surface : StitchColors.slate900,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      duration: const Duration(seconds: 2),
    ),
  );
}

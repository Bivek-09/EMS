import 'package:flutter/material.dart';

import '../design_system.dart';
import '../theme/theme_controller.dart';

/// The standard Stitch surface: white, 1px border, 20px radius, very soft
/// elevation. Used by every content section on the home screen.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.onTap,
    this.radius = AppRadii.xl,
    this.shadows = AppShadows.card,
    this.showBorder = true,
    this.color,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final double radius;
  final List<BoxShadow> shadows;
  final bool showBorder;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? palette.surface,
        borderRadius: BorderRadius.circular(radius),
        border: showBorder ? Border.all(color: palette.border) : null,
        boxShadow: shadows,
      ),
      child: child,
    );

    if (onTap == null) return card;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: card,
      ),
    );
  }
}

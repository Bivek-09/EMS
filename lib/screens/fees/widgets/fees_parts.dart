import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../fees_data.dart';

/// Shared white card used by every section of the Fee And Accounts body.
class FeeSectionCard extends StatelessWidget {
  const FeeSectionCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.shadow = AppShadows.feesCard,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final List<BoxShadow> shadow;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: palette.feesCard,
        borderRadius: BorderRadius.circular(12),
        boxShadow: shadow,
      ),
      child: child,
    );
  }
}

/// Compact rounded badge (label-sm 10/14 w700, uppercase where required).
class FeePill extends StatelessWidget {
  const FeePill({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
    this.icon,
    this.iconSize = 13,
    this.letterSpacing = 0,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
  });

  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;
  final double iconSize;
  final double letterSpacing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: iconSize, color: foreground),
            const SizedBox(width: 3),
          ],
          Text(
            label,
            style: AppTypography.feesLabelSmall.copyWith(
              color: foreground,
              letterSpacing: letterSpacing,
            ),
          ),
        ],
      ),
    );
  }
}

/// Two-part inline line: muted label followed by a strong value.
class FeeLabelValue extends StatelessWidget {
  const FeeLabelValue({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.labelColor,
    this.fontSize = 10,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final Color? labelColor;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final style = AppTypography.feesLabelSmall.copyWith(
      fontSize: fontSize,
      height: 14 / fontSize,
      fontWeight: FontWeight.w400,
    );
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: label,
            style: style.copyWith(color: labelColor ?? palette.feesMuted),
          ),
          TextSpan(
            text: value,
            style: style.copyWith(
              color: valueColor ?? palette.feesInk,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// Term progress track. The reference shows two adjoining segments (cleared +
/// due now) or a single empty scheduled segment.
class FeeProgressTrack extends StatelessWidget {
  const FeeProgressTrack({
    super.key,
    required this.paidFraction,
    required this.dueFraction,
  });

  final double paidFraction;
  final double dueFraction;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: SizedBox(
        height: 10,
        child: Row(
          children: [
            if (paidFraction > 0)
              Expanded(
                flex: (paidFraction * 1000).round(),
                child: ColoredBox(color: StitchColors.emerald600),
              ),
            if (dueFraction > 0)
              Expanded(
                flex: (dueFraction * 1000).round(),
                child: ColoredBox(color: palette.feesSecondaryContainer),
              ),
            if (paidFraction == 0 && dueFraction == 0)
              const Expanded(child: ColoredBox(color: Colors.transparent)),
          ],
        ),
      ),
    );
  }
}

/// Status colours shared by the progress rows and the term summary cards.
extension FeeTermColors on FeeTermStatus {
  Color get icon => switch (this) {
    FeeTermStatus.cleared => StitchColors.emerald600,
    FeeTermStatus.current => StitchColors.calendarSecondary,
    FeeTermStatus.upcoming => StitchColors.calendarOutline,
  };

  IconData get iconData => switch (this) {
    FeeTermStatus.cleared => Icons.check_circle,
    FeeTermStatus.current => Icons.pending_actions,
    FeeTermStatus.upcoming => Icons.event_available,
  };

  Color badgeBackgroundFor(AppPalette palette) => switch (this) {
    FeeTermStatus.cleared => StitchColors.feesEmerald100,
    FeeTermStatus.current => palette.feesErrorBg,
    FeeTermStatus.upcoming => palette.feesHigh,
  };

  Color badgeForegroundFor(AppPalette palette) => switch (this) {
    FeeTermStatus.cleared => StitchColors.emerald800,
    FeeTermStatus.current => palette.feesErrorInk,
    FeeTermStatus.upcoming => palette.feesMuted,
  };

  Color get closingColor => switch (this) {
    FeeTermStatus.cleared => StitchColors.emerald700,
    FeeTermStatus.current => StitchColors.calendarSecondary,
    FeeTermStatus.upcoming => StitchColors.calendarOutline,
  };
}

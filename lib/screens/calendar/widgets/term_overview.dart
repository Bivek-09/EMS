import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// The hero strip above the calendar card: term identity on the left and the
/// pulsing "Term Active" pill on the right. The dot is deliberately static —
/// a continuously repeating animation would prevent deterministic screenshots.
class TermOverview extends StatelessWidget {
  const TermOverview({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: StitchColors.secondaryFixed,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.event_note,
              size: 18,
              color: StitchColors.calendarOnSecondaryFixedVariant,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Academic Term 2',
                  style: AppTypography.calendarLabelSm.copyWith(
                    color: StitchColors.onSurfaceVariantFixed,
                    letterSpacing: 0.5,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Academic Year 2082–83 BS',
                  style: AppTypography.calendarHeadlineSm.copyWith(
                    color: StitchColors.onSurfaceFixed,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: StitchColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: palette.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'Term Active',
                  style: AppTypography.calendarLabelMd.copyWith(
                    color: StitchColors.calendarPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

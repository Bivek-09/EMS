import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// The reference's hidden-by-default `#empty-state`, shown when a filter or
/// search matches no activity. Its Reset Filters button is fully interactive.
class ActivitiesEmptyState extends StatelessWidget {
  const ActivitiesEmptyState({super.key, required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: palette.isDark ? palette.secondary : StitchColors.rose50,
                shape: BoxShape.circle,
                boxShadow: AppShadows.action,
              ),
              child: Icon(
                Icons.face_outlined,
                size: 28,
                color: palette.primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'No activities found',
              style: AppTypography.activitiesEmptyTitle.copyWith(
                color: palette.textStrong,
              ),
            ),
            const SizedBox(height: 4),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 220),
              child: Text(
                'Try adjusting your search keyword or switching category tabs.',
                textAlign: TextAlign.center,
                style: AppTypography.bodySmall.copyWith(
                  color: palette.textMuted,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onReset,
                borderRadius: BorderRadius.circular(AppRadii.pill),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: palette.primary,
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                    boxShadow: AppShadows.action,
                  ),
                  child: Text(
                    'Reset Filters',
                    style: AppTypography.activitiesButton.copyWith(
                      color: palette.onPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

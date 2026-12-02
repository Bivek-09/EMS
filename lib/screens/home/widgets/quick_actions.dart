import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../home_data.dart';

/// Section C — 3 x 3 Quick Actions grid.
class QuickActions extends StatelessWidget {
  const QuickActions({super.key, required this.onActionTap});

  final ValueChanged<int> onActionTap;

  static const List<String> _keys = [
    'routine',
    'homework',
    'notices',
    'attendance',
    'subjects',
    'events',
    'calendar',
    'bus',
    'more',
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Quick Actions',
                style: AppTypography.sectionTitle.copyWith(
                  color: palette.textStrong,
                ),
              ),
              Text(
                'ACADEMICS',
                style: AppTypography.sectionEyebrow.copyWith(
                  color: palette.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        LayoutBuilder(
          builder: (context, constraints) {
            // Narrow screens need taller cells for the two-line label,
            // especially with large accessibility text. The 390px design
            // canvas keeps its original 1.1 aspect ratio.
            final compact = constraints.maxWidth < 340;

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: compact ? 0.85 : 1.1,
              ),
              itemCount: HomeData.quickActions.length,
              itemBuilder: (context, index) {
                final item = HomeData.quickActions[index];
                return _ActionTile(
                  data: item,
                  onTap: () => onActionTap(index),
                  semanticKey: _keys[index],
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.data,
    required this.onTap,
    required this.semanticKey,
  });

  final QuickActionData data;
  final VoidCallback onTap;
  final String semanticKey;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        // At 320px a three-column grid cell is ~89px wide: the reference
        // 48px icon + 14px padding no longer fits. Shrink only those tiles,
        // leaving the 390px reference canvas pixel-identical.
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth < 100;

            return Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: compact ? AppSpacing.sm : 14,
              ),
              decoration: BoxDecoration(
                color: palette.surface,
                borderRadius: BorderRadius.circular(AppRadii.lg),
                border: Border.all(color: palette.border),
                boxShadow: AppShadows.action,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: compact ? 36 : 44,
                        height: compact ? 36 : 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFCE7EB),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          data.icon,
                          size: compact ? 20 : 22,
                          color: palette.primary,
                        ),
                      ),
                      if (data.hasBadge)
                        Positioned(
                          top: compact ? AppSpacing.xs : 8,
                          right: compact ? AppSpacing.xs : 8,
                          child: const _NoticeDot(),
                        ),
                    ],
                  ),
                  SizedBox(height: compact ? AppSpacing.xs : AppSpacing.sm),
                  Text(
                    data.label,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.actionLabel.copyWith(
                      color: palette.textStrong,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _NoticeDot extends StatelessWidget {
  const _NoticeDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: StitchColors.notifRose,
        shape: BoxShape.circle,
      ),
    );
  }
}

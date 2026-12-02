import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../home_data.dart';

/// Section D — Today's Classes card.
class TodaysClasses extends StatelessWidget {
  const TodaysClasses({super.key, required this.onClassTap});

  final ValueChanged<int> onClassTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        border: Border.all(color: palette.border),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Flexible title + date chip keep the heading row from
              // overflowing on narrow screens or with large text.
              Expanded(
                child: Row(
                  children: [
                    Icon(Icons.schedule, size: 20, color: palette.primary),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      child: Text(
                        "Today's Classes",
                        style: AppTypography.cardHeading.copyWith(
                          color: palette.textStrong,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: palette.isDark
                        ? palette.secondary
                        : StitchColors.slate100,
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                  child: Text(
                    HomeData.classesDate,
                    style: AppTypography.dateChip.copyWith(
                      color: palette.isDark
                          ? palette.textMuted
                          : StitchColors.slate600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ...List.generate(HomeData.todaysClasses.length, (index) {
            return Padding(
              padding: EdgeInsets.only(top: index == 0 ? 0 : 10),
              child: _ClassRow(
                data: HomeData.todaysClasses[index],
                onTap: () => onClassTap(index),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _ClassRow extends StatelessWidget {
  const _ClassRow({required this.data, required this.onTap});

  final ClassData data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: palette.secondarySubtle,
            borderRadius: BorderRadius.circular(AppRadii.md),
            border: Border.all(color: palette.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: palette.surface,
                        borderRadius: BorderRadius.circular(AppRadii.md),
                        border: Border.all(
                          color: palette.isDark
                              ? palette.border
                              : StitchColors.slate100,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x14000000),
                            blurRadius: 3,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        data.period,
                        style: AppTypography.classNumber.copyWith(
                          color: palette.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.subject,
                            style: AppTypography.classTitle.copyWith(
                              color: palette.textStrong,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            '${data.time} • ${data.room}',
                            style: AppTypography.classMeta.copyWith(
                              color: palette.textMuted,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Icon(
                Icons.chevron_right,
                size: 18,
                color: palette.isDark
                    ? StitchColors.slate500
                    : StitchColors.slate400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

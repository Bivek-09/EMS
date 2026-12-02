import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../routine_data.dart';

/// The "This Month" view: November matrix, term summary and semester progress
/// card, translated from the reference without changing composition or values.
class MonthRoutine extends StatelessWidget {
  const MonthRoutine({super.key, required this.onDateSelected});

  final ValueChanged<int> onDateSelected;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: palette.isDark ? palette.border : StitchColors.rose50At80,
            ),
            boxShadow: AppShadows.routineCard,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: palette.border)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            RoutineMonthData.title,
                            style: AppTypography.routineCardTitle.copyWith(
                              color: palette.textStrong,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            RoutineMonthData.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.routineTiny.copyWith(
                              color: palette.isDark
                                  ? palette.textMuted
                                  : StitchColors.gray500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: palette.primarySoft,
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                      ),
                      child: Text(
                        RoutineMonthData.badge,
                        style: AppTypography.routineTiny.copyWith(
                          color: palette.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  for (final initial in RoutineMonthData.weekdayInitials) ...[
                    if (initial != RoutineMonthData.weekdayInitials.first)
                      const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        initial,
                        textAlign: TextAlign.center,
                        style: AppTypography.routineDayKey.copyWith(
                          color: palette.isDark
                              ? palette.textMuted
                              : StitchColors.gray400,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 8),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 7,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
                // 7 columns in a px-4 card: ~41px wide cells with the
                // reference's h-8 (32px) day buttons.
                childAspectRatio: 1.3,
                children: [
                  for (var day = 1; day <= RoutineMonthData.dayCount; day++)
                    _MonthDay(day: day, onTap: () => onDateSelected(day)),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.only(top: 12),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: palette.border)),
                ),
                child: Column(
                  children: [
                    for (
                      var i = 0;
                      i < RoutineMonthData.summary.length;
                      i++
                    ) ...[
                      if (i > 0) const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              RoutineMonthData.summary[i].$1,
                              style: AppTypography.routineCardMeta.copyWith(
                                color: palette.isDark
                                    ? palette.textMuted
                                    : StitchColors.gray500,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            RoutineMonthData.summary[i].$2,
                            style: AppTypography.routineCardMeta.copyWith(
                              color: i == 0
                                  ? palette.textStrong
                                  : i == 1
                                  ? palette.primary
                                  : StitchColors.amber700,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [palette.primary, palette.primaryLight],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: AppShadows.routineHeader,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      RoutineMonthData.progressEyebrow.toUpperCase(),
                      style: AppTypography.routineTiny.copyWith(
                        color: StitchColors.rose200,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      RoutineMonthData.progressTitle,
                      style: AppTypography.titleMedium.copyWith(
                        color: palette.onPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      RoutineMonthData.progressBody,
                      style: AppTypography.routineCardMeta.copyWith(
                        color: palette.onPrimary.withValues(alpha: 0.90),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: StitchColors.whiteAt10,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Text('📊', style: TextStyle(fontSize: 20)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MonthDay extends StatelessWidget {
  const _MonthDay({required this.day, required this.onTap});

  final int day;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final isSelected = day == RoutineMonthData.selectedDay;
    final isPast = day < RoutineMonthData.selectedDay;
    final isWeekend = day % 7 == 0 || day % 7 == 1;

    final background = isSelected
        ? palette.primary
        : isPast
        ? (palette.isDark
              ? palette.secondary
              : StitchColors.gray50.withValues(alpha: 0.70))
        : isWeekend
        ? StitchColors.rose50At60.withValues(alpha: 0.60)
        : Colors.transparent;
    final foreground = isSelected
        ? palette.onPrimary
        : isPast
        ? (palette.isDark ? palette.textMuted : StitchColors.gray400)
        : isWeekend
        ? const Color(0xFFFB7185)
        : (palette.isDark ? palette.textPrimary : StitchColors.gray700);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 32,
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected ? AppShadows.routineHeader : null,
          ),
          alignment: Alignment.center,
          child: Text(
            '$day',
            style: AppTypography.routineCardMeta.copyWith(
              color: foreground,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

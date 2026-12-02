import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../routine_data.dart';

/// The two segmented controls at the top of the Routine body: the Week/Month
/// pill switcher and the horizontal Monday–Saturday horizon bar.
class ViewFilters extends StatelessWidget {
  const ViewFilters({
    super.key,
    required this.isWeekView,
    required this.activeDay,
    required this.onViewModeChanged,
    required this.onDayChanged,
  });

  final bool isWeekView;
  final String activeDay;
  final ValueChanged<bool> onViewModeChanged;
  final ValueChanged<String> onDayChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: palette.isDark
                ? palette.surface
                : StitchColors.gray200.withValues(alpha: 0.80),
            borderRadius: BorderRadius.circular(AppRadii.pill),
          ),
          child: Row(
            children: [
              _PillButton(
                label: 'This Week',
                selected: isWeekView,
                onTap: () => onViewModeChanged(true),
              ),
              _PillButton(
                label: 'This Month',
                selected: !isWeekView,
                onTap: () => onViewModeChanged(false),
              ),
            ],
          ),
        ),
        if (isWeekView) ...[
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final key in RoutineData.dayOrder) ...[
                  if (key != RoutineData.dayOrder.first)
                    const SizedBox(width: 6),
                  _DayButton(
                    dayKey: key,
                    selected: key == activeDay,
                    onTap: () => onDayChanged(key),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: selected ? palette.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadii.pill),
              boxShadow: selected ? AppShadows.routineHeader : null,
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: AppTypography.routinePill.copyWith(
                color: selected
                    ? palette.onPrimary
                    : (palette.isDark
                          ? palette.textMuted
                          : StitchColors.gray600),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DayButton extends StatelessWidget {
  const _DayButton({
    required this.dayKey,
    required this.selected,
    required this.onTap,
  });

  final String dayKey;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final isSaturday = dayKey == 'sat';

    final background = selected
        ? palette.primary
        : palette.isDark
        ? palette.surface
        : isSaturday
        ? StitchColors.whiteAt70
        : palette.surface;
    final keyColor = selected
        ? palette.onPrimary.withValues(alpha: 0.90)
        : (palette.isDark ? palette.textMuted : StitchColors.gray400);
    final dateColor = selected
        ? palette.onPrimary
        : isSaturday
        ? (palette.isDark ? palette.textMuted : StitchColors.gray400)
        : (palette.isDark ? palette.textPrimary : StitchColors.gray700);

    return Opacity(
      opacity: isSaturday && !selected ? 0.80 : 1.0,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            constraints: const BoxConstraints(minWidth: 50),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(16),
              border: selected || palette.isDark
                  ? null
                  : Border.all(color: StitchColors.pink100),
              boxShadow: selected ? AppShadows.routineHeader : null,
            ),
            child: Column(
              children: [
                Text(
                  dayKey.toUpperCase(),
                  style: AppTypography.routineDayKey.copyWith(color: keyColor),
                ),
                const SizedBox(height: 2),
                Text(
                  '${RoutineData.dateNumbers[dayKey]}',
                  style: AppTypography.routineDateNumber.copyWith(
                    color: dateColor,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

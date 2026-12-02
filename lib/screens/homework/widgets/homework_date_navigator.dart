import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../homework_data.dart';

/// Date navigator card: live date title, previous/today/next controls and the
/// 15–21 November weekly strip from the reference.
class HomeworkDateNavigator extends StatelessWidget {
  const HomeworkDateNavigator({
    super.key,
    required this.selectedDay,
    required this.onDaySelected,
    required this.onStep,
  });

  final int selectedDay;
  final ValueChanged<int> onDaySelected;
  final ValueChanged<int> onStep;

  static const Map<int, String> _weekdayLabels = {
    15: 'Sun',
    16: 'Mon',
    17: 'Tue',
    18: 'Wed',
    19: 'Thu',
    20: 'Fri',
    21: 'Sat',
  };

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final day = HomeworkData.days[selectedDay]!;
    final isToday = selectedDay == HomeworkData.initialDay;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: palette.homeworkBorder),
        boxShadow: AppShadows.homeworkCard,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: isToday
                        ? palette.primary
                        : (palette.isDark
                              ? palette.textMuted
                              : StitchColors.homeworkStone300),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    day.dateStr,
                    style: AppTypography.homeworkDateTitle.copyWith(
                      color: palette.isDark
                          ? palette.textStrong
                          : StitchColors.homeworkStone800,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _SmallButton(
                  tooltip: 'Previous day',
                  icon: Icons.chevron_left,
                  color: palette.isDark
                      ? palette.textMuted
                      : StitchColors.homeworkStone500,
                  onTap: () => onStep(-1),
                ),
                const SizedBox(width: 4),
                _TodayPill(
                  isToday: isToday,
                  onTap: () => onDaySelected(HomeworkData.initialDay),
                ),
                const SizedBox(width: 4),
                _SmallButton(
                  tooltip: 'Next day',
                  icon: Icons.chevron_right,
                  color: palette.isDark
                      ? palette.textMuted
                      : StitchColors.homeworkStone500,
                  onTap: () => onStep(1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (final date in HomeworkData.dayOrder) ...[
                if (date != HomeworkData.dayOrder.first)
                  const SizedBox(width: 4),
                Expanded(
                  child: _DayButton(
                    day: date,
                    selected: date == selectedDay,
                    onTap: () => onDaySelected(date),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _SmallButton extends StatelessWidget {
  const _SmallButton({
    required this.tooltip,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            width: 24,
            height: 24,
            child: Icon(icon, size: 16, color: color),
          ),
        ),
      ),
    );
  }
}

class _TodayPill extends StatelessWidget {
  const _TodayPill({required this.isToday, required this.onTap});

  final bool isToday;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: isToday
                ? (palette.isDark
                      ? palette.secondary
                      : StitchColors.homeworkCrimson50)
                : (palette.isDark
                      ? palette.surface
                      : StitchColors.homeworkStone100),
            borderRadius: BorderRadius.circular(AppRadii.pill),
            border: Border.all(
              color: isToday
                  ? (palette.isDark
                        ? palette.primary
                        : StitchColors.homeworkCrimson200)
                  : (palette.isDark
                        ? palette.border
                        : StitchColors.homeworkStone200),
            ),
          ),
          child: Text(
            isToday ? 'Today' : 'Nov 19',
            style: AppTypography.homeworkPill.copyWith(
              color: isToday
                  ? palette.primary
                  : (palette.isDark
                        ? palette.textMuted
                        : StitchColors.homeworkStone500),
            ),
          ),
        ),
      ),
    );
  }
}

class _DayButton extends StatelessWidget {
  const _DayButton({
    required this.day,
    required this.selected,
    required this.onTap,
  });

  final int day;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: selected
                    ? palette.primary
                    : (palette.isDark ? palette.surface : Colors.transparent),
                borderRadius: BorderRadius.circular(12),
                border: selected
                    ? Border.all(
                        color: palette.primary.withValues(alpha: 0.20),
                        width: 2,
                      )
                    : null,
                boxShadow: selected ? AppShadows.action : null,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    HomeworkDateNavigator._weekdayLabels[day] ?? '',
                    style: AppTypography.homeworkDayKey.copyWith(
                      color: selected
                          ? StitchColors.homeworkCrimson100
                          : (palette.isDark
                                ? palette.textMuted
                                : StitchColors.homeworkStone400),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$day',
                    style: AppTypography.homeworkDayNumber.copyWith(
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                      color: selected
                          ? palette.onPrimary
                          : (palette.isDark
                                ? palette.textPrimary
                                : StitchColors.homeworkStone600),
                    ),
                  ),
                ],
              ),
            ),
            if (day == 20)
              Positioned(
                top: 4,
                right: 8,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: StitchColors.accent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../calendar_data.dart';

/// The white rounded calendar card: month navigation, Sun–Sat header, the
/// dynamically generated day grid with event dots and the four-item legend.
class MonthCalendarCard extends StatelessWidget {
  const MonthCalendarCard({
    super.key,
    required this.viewYear,
    required this.viewMonth,
    required this.selectedDateKey,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onDateSelected,
  });

  final int viewYear;
  final int viewMonth;
  final String selectedDateKey;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final ValueChanged<String> onDateSelected;

  bool get _isReferenceMonth =>
      viewYear == CalendarData.year && viewMonth == CalendarData.month;

  String get _monthLabel => _isReferenceMonth
      ? CalendarData.monthLabel
      : '${CalendarData.monthLongName(viewMonth)} $viewYear';

  String get _nepaliLabel => _isReferenceMonth
      ? CalendarData.nepaliLabel
      : CalendarData.alternateNepaliLabel;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final leadingBlanks = CalendarData.firstWeekdayIndex(viewYear, viewMonth);
    final dayCount = CalendarData.daysInMonth(viewYear, viewMonth);
    final totalCells = leadingBlanks + dayCount;
    final weekCount = (totalCells / 7).ceil();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppShadows.calendarCard,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Month / month navigation.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _MonthArrow(
                  tooltip: 'Previous month',
                  icon: Icons.chevron_left,
                  color: StitchColors.onSurfaceFixed,
                  onTap: onPreviousMonth,
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _monthLabel,
                      style: AppTypography.calendarHeadlineSm.copyWith(
                        color: StitchColors.onSurfaceFixed,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _nepaliLabel,
                      style: AppTypography.calendarLabelSm.copyWith(
                        color: StitchColors.onSurfaceVariantFixed,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                _MonthArrow(
                  tooltip: 'Next month',
                  icon: Icons.chevron_right,
                  color: StitchColors.onSurfaceFixed,
                  onTap: onNextMonth,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Weekday headings.
            Row(
              children: [
                for (var i = 0; i < 7; i++) ...[
                  if (i > 0) const SizedBox(width: 4),
                  Expanded(
                    child: Center(
                      child: Text(
                        CalendarData.weekdays[i],
                        style: AppTypography.calendarLabelMd.copyWith(
                          color: i == 0 || i == 6
                              ? StitchColors.calendarSecondary
                              : StitchColors.onSurfaceVariantFixed,
                          fontWeight: i == 0 || i == 6
                              ? FontWeight.w700
                              : FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),

            // Day grid — w-9 h-9 buttons centred in flexible grid columns.
            for (var week = 0; week < weekCount; week++) ...[
              if (week > 0) const SizedBox(height: 8),
              Row(
                children: [
                  for (var col = 0; col < 7; col++) ...[
                    if (col > 0) const SizedBox(width: 4),
                    Expanded(
                      child: Center(
                        child: _buildDayCell(
                          context: context,
                          palette: palette,
                          index: week * 7 + col,
                          leadingBlanks: leadingBlanks,
                          dayCount: dayCount,
                          viewYear: viewYear,
                          viewMonth: viewMonth,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],

            // Status pill legend.
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: StitchColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _LegendItem(
                    color: palette.primary,
                    size: 10,
                    label: 'Selected',
                  ),
                  const SizedBox(width: 16),
                  _LegendItem(
                    color: StitchColors.calendarSecondaryContainer,
                    size: 8,
                    label: 'Event',
                  ),
                  const SizedBox(width: 16),
                  _LegendItem(
                    color: StitchColors.calendarOnTertiaryContainer,
                    size: 8,
                    label: 'Exam',
                  ),
                  const SizedBox(width: 16),
                  _LegendItem(
                    color: StitchColors.calendarSecondary,
                    size: 8,
                    label: 'Holiday',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayCell({
    required BuildContext context,
    required AppPalette palette,
    required int index,
    required int leadingBlanks,
    required int dayCount,
    required int viewYear,
    required int viewMonth,
  }) {
    if (index < leadingBlanks || index >= leadingBlanks + dayCount) {
      return const SizedBox(width: 36, height: 36);
    }

    final day = index - leadingBlanks + 1;
    final dateKey = CalendarData.formatDateKey(viewYear, viewMonth, day);
    final isSelected = dateKey == selectedDateKey;
    final isSaturday = index % 7 == 6;
    final hasEvents = CalendarData.hasEvents(dateKey);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onDateSelected(dateKey),
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isSelected ? palette.primary : null,
            shape: isSelected ? BoxShape.circle : BoxShape.rectangle,
            boxShadow: isSelected ? AppShadows.calendarPrimaryButton : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$day',
                style: AppTypography.calendarDayNumber.copyWith(
                  color: isSelected
                      ? palette.onPrimary
                      : (isSaturday
                            ? StitchColors.calendarSecondary
                            : StitchColors.onSurfaceFixed),
                  fontWeight: isSelected
                      ? FontWeight.w700
                      : (isSaturday ? FontWeight.w600 : FontWeight.w500),
                ),
              ),
              if (hasEvents) ...[
                const SizedBox(height: 2),
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: StitchColors.calendarSecondaryContainer,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MonthArrow extends StatelessWidget {
  const _MonthArrow({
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
          borderRadius: BorderRadius.circular(18),
          child: SizedBox(
            width: 36,
            height: 36,
            child: Icon(icon, size: 20, color: color),
          ),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.color,
    required this.size,
    required this.label,
  });

  final Color color;
  final double size;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: AppTypography.calendarLabelSm.copyWith(
            color: StitchColors.onSurfaceVariantFixed,
          ),
        ),
      ],
    );
  }
}

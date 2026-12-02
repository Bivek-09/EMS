import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../routine_data.dart';

/// One day section of the weekly timetable: the heading/date chip followed by
/// the exact sequence of class cards and break dividers from the reference.
class DayScheduleGroup extends StatelessWidget {
  const DayScheduleGroup({
    super.key,
    required this.dayKey,
    required this.periods,
    required this.isPrimary,
    required this.onPeriodTap,
  });

  final String dayKey;
  final List<RoutinePeriod> periods;
  final bool isPrimary;
  final ValueChanged<int> onPeriodTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                RoutineData.dayNames[dayKey] ?? '',
                style: AppTypography.routineDayHeading.copyWith(
                  color: palette.textStrong,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: isPrimary
                      ? palette.primarySoft
                      : (palette.isDark
                            ? palette.secondary
                            : StitchColors.gray100),
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Text(
                  RoutineData.formattedDates[dayKey] ?? '',
                  style: AppTypography.routineCardMeta.copyWith(
                    color: isPrimary
                        ? palette.primary
                        : (palette.isDark
                              ? palette.textMuted
                              : StitchColors.gray600),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        for (var index = 0; index < periods.length; index++) ...[
          if (index > 0) const SizedBox(height: 10),
          periods[index].isBreak
              ? _BreakDivider(period: periods[index])
              : _ClassCard(
                  period: periods[index],
                  onTap: () => onPeriodTap(index),
                ),
        ],
      ],
    );
  }
}

class _ClassCard extends StatelessWidget {
  const _ClassCard({required this.period, required this.onTap});

  final RoutinePeriod period;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final isCompleted = period.status == 'Completed';

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: palette.isDark ? palette.border : StitchColors.rose50At80,
            ),
            boxShadow: AppShadows.routineCard,
          ),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: period.iconBackground,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.center,
                      child: period.type == RoutineSubjectType.nepali
                          ? Text(
                              'य',
                              style: TextStyle(
                                fontFamily: AppTypography.family,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: period.iconColor,
                              ),
                            )
                          : Icon(
                              _iconFor(period.type),
                              size: 20,
                              color: period.iconColor,
                            ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  period.subject,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.routineCardTitle
                                      .copyWith(color: palette.textStrong),
                                ),
                              ),
                              if (period.status == 'Ongoing' ||
                                  isCompleted) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 1,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isCompleted
                                        ? (palette.isDark
                                              ? palette.secondary
                                              : StitchColors.gray100)
                                        : StitchColors.emerald50,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    isCompleted ? 'Finished' : 'Ongoing',
                                    style: AppTypography.routineTiny.copyWith(
                                      fontSize: 10,
                                      color: isCompleted
                                          ? (palette.isDark
                                                ? palette.textMuted
                                                : StitchColors.gray500)
                                          : StitchColors.emerald700,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${period.time} • ${period.room}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.routineCardMeta.copyWith(
                              color: palette.isDark
                                  ? palette.textMuted
                                  : StitchColors.gray500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: palette.primary.withValues(
                                    alpha: 0.50,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  period.teacher,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.routineCardTeacher
                                      .copyWith(
                                        color: palette.isDark
                                            ? palette.textMuted
                                            : StitchColors.gray400,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: palette.isDark
                    ? palette.textMuted
                    : StitchColors.gray300,
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _iconFor(RoutineSubjectType type) => switch (type) {
    RoutineSubjectType.math => Icons.calculate_outlined,
    RoutineSubjectType.book => Icons.menu_book,
    RoutineSubjectType.computer => Icons.computer,
    RoutineSubjectType.science => Icons.science,
    RoutineSubjectType.social => Icons.location_on,
    RoutineSubjectType.nepali => Icons.star,
  };
}

class _BreakDivider extends StatelessWidget {
  const _BreakDivider({required this.period});

  final RoutinePeriod period;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedRoundedPainter(
        color: const Color(0xFFFDE68A),
        radius: 12,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: StitchColors.amber50At70,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.schedule, size: 14, color: Color(0xFFD97706)),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                '${period.time} • ${period.title}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.routineBreak.copyWith(
                  color: const Color(0xFF92400E),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedRoundedPainter extends CustomPainter {
  const _DashedRoundedPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)),
      );
    final metric = path.computeMetrics().first;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    const dash = 5.0;
    const gap = 4.0;
    var distance = 0.0;
    while (distance < metric.length) {
      final end = (distance + dash).clamp(0.0, metric.length);
      canvas.drawPath(metric.extractPath(distance, end), paint);
      distance = end + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRoundedPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}

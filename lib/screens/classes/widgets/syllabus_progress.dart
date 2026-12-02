import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../classes_data.dart';

/// The overall syllabus widget: an exact 48px rendering of the reference SVG
/// progress ring (r=14 in a 36 viewBox, dasharray 88 / offset 24 = 73%).
class SyllabusProgress extends StatelessWidget {
  const SyllabusProgress({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.classesLowest,
        borderRadius: BorderRadius.circular(AppRadii.md),
        boxShadow: AppShadows.classesPanel,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 48,
            height: 48,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  painter: _RingPainter(
                    value: ClassesData.overallProgress,
                    track: palette.classesContainer,
                    progress: palette.primary,
                  ),
                  size: const Size.square(48),
                ),
                Text(
                  ClassesData.overallProgressLabel,
                  style: AppTypography.classesLabelSm.copyWith(
                    color: palette.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Mid-Term Syllabus',
                        style: AppTypography.classesLabelLg.copyWith(
                          color: palette.classesFixedText,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: palette.classesSecondaryFixed.withValues(
                          alpha: 0.50,
                        ),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        ClassesData.syllabusStatus,
                        style: AppTypography.classesBodySm.copyWith(
                          color: palette.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  ClassesData.syllabusUnits,
                  style: AppTypography.classesBodySm.copyWith(
                    color: palette.classesVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.value,
    required this.track,
    required this.progress,
  });

  final double value;
  final Color track;
  final Color progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = 14 * (size.width / 36);
    final stroke = 3 * (size.width / 36);
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawCircle(center, radius, trackPaint);

    final progressPaint = Paint()
      ..color = progress
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * value,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      value != oldDelegate.value ||
      track != oldDelegate.track ||
      progress != oldDelegate.progress;
}

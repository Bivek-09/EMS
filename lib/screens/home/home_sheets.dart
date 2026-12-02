import 'package:flutter/material.dart';

import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/sheet_parts.dart';
import 'home_data.dart';

/// Content bodies for every modal declared in the Stitch Home tab script.
abstract final class HomeSheetContents {
  static Widget termProgress(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.xl),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [palette.primary, const Color(0xFF9E1B32)],
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'OVERALL GRADE',
                    style: AppTypography.labelSmall.copyWith(
                      color: StitchColors.amber300,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    '3.82 GPA',
                    style: TextStyle(
                      fontFamily: AppTypography.family,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Rank #3 in Class 10-A (Top 5%)',
                    style: TextStyle(
                      fontFamily: AppTypography.family,
                      fontSize: 12,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const Icon(
                Icons.verified_rounded,
                size: 32,
                color: StitchColors.amber300,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _StatTile(
                label: 'Term Attendance',
                value: '96.0%',
                color: palette.textStrong,
                caption: 'Exemplary record',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _StatTile(
                label: 'Assignments',
                value: '28/30',
                color: palette.textStrong,
                caption: '93.3% Completed',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SheetTintedBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Teacher's Note:",
                style: AppTypography.bodySmall.copyWith(
                  color: palette.textStrong,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '"Bivek shows great initiative in analytical problems and class participation. '
                'Keep practicing calculus revision."',
                style: AppTypography.bodySmall.copyWith(
                  color: palette.textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static Widget classDetail(BuildContext context, int index) {
    final palette = AppColors.of(context);
    final isMath = index == 0;
    final subject = isMath ? 'Mathematics' : 'English Literature';
    final time = isMath ? '08:00 AM – 08:45 AM' : '08:45 AM – 09:30 AM';
    final room = isMath ? 'Room 302 (3rd Floor)' : 'Room 204 (2nd Floor)';
    final teacher = isMath ? 'Mr. Anand Pokharel' : 'Ms. Sunita Karki';
    final topic = isMath
        ? 'Quadratic Equations by Completing the Square Method. Please bring your geometry box and graph paper.'
        : "Poetry Analysis: Robert Frost's 'The Road Not Taken'. Focus on symbolism and rhyme scheme.";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SheetTintedBox(
          color: palette.isDark ? palette.secondary : StitchColors.slate50,
          borderColor: palette.isDark ? palette.border : StitchColors.slate200,
          child: Column(
            children: [
              SheetInfoRow(label: 'Timing:', value: time),
              const SizedBox(height: 6),
              SheetInfoRow(label: 'Classroom:', value: room),
              const SizedBox(height: 6),
              SheetInfoRow(label: 'Teacher:', value: teacher),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SheetTintedBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Today's Topic:",
                style: AppTypography.bodySmall.copyWith(
                  color: palette.textStrong,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                topic,
                style: AppTypography.bodySmall.copyWith(
                  color: palette.textMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SheetPrimaryButton(
          label: 'Ask $subject Teacher a Question',
          onPressed: () => showStitchToast(context, 'Message sent to $teacher'),
        ),
      ],
    );
  }

  static Widget noticeDetail(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SheetTintedBox(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Exam Office Circular #89',
                style: AppTypography.bodySmall.copyWith(
                  color: palette.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Published: Today, 8:00 AM',
                style: AppTypography.bodySmall.copyWith(
                  color: palette.textMuted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'The Second Terminal Examination for grades 8, 9, and 10 commences from Nov 25, 2024. '
          'Students must clear any outstanding library or laboratory clearance forms prior to '
          'receiving their entry pass.',
          style: AppTypography.bodySmall.copyWith(
            color: palette.textMuted,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 12),
        SheetTintedBox(
          color: palette.isDark ? palette.secondary : StitchColors.slate50,
          borderColor: palette.isDark ? palette.border : StitchColors.slate200,
          child: const Column(
            children: [
              SheetInfoRow(
                label: 'Nov 25: Mathematics',
                value: '08:30 - 11:30 AM',
              ),
              SizedBox(height: 6),
              SheetInfoRow(
                label: 'Nov 27: Compulsory English',
                value: '08:30 - 11:30 AM',
              ),
              SizedBox(height: 6),
              SheetInfoRow(
                label: 'Nov 29: Science & Tech',
                value: '08:30 - 11:30 AM',
              ),
              SizedBox(height: 6),
              SheetInfoRow(
                label: 'Dec 02: Social Studies',
                value: '08:30 - 11:30 AM',
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SheetPrimaryButton(
          label: 'Download Schedule PDF (1.4 MB)',
          icon: Icons.download,
          onPressed: () =>
              showStitchToast(context, 'Downloading Exam_Schedule_2024.pdf...'),
        ),
      ],
    );
  }

  static Widget verified(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${HomeData.studentName} is an officially registered, verified student of '
          'Guras Secondary English Boarding School for Academic Year 2024-2025.',
          style: AppTypography.bodySmall.copyWith(
            color: palette.textMuted,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 12),
        SheetTintedBox(
          color: palette.isDark ? palette.secondary : StitchColors.emerald50,
          borderColor: palette.isDark
              ? palette.border
              : const Color(0xFFA7F3D0),
          child: Text(
            'Identity Verification: Verified via National Student Registration Board (ID #994021)',
            style: AppTypography.bodySmall.copyWith(
              color: StitchColors.emerald800,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Private building blocks
// ---------------------------------------------------------------------------

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.color,
    this.caption,
  });

  final String label;
  final String value;
  final Color color;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return SheetTintedBox(
      color: palette.isDark ? palette.surface : StitchColors.slate50,
      borderColor: palette.isDark ? palette.border : StitchColors.slate100,
      child: Column(
        children: [
          Text(
            label,
            style: AppTypography.bodySmall.copyWith(color: palette.textMuted),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: AppTypography.bodyMedium.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (caption != null)
            Text(
              caption!,
              textAlign: TextAlign.center,
              style: AppTypography.bodySmall.copyWith(
                color: StitchColors.emerald700,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}

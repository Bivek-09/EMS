import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../fees_data.dart';
import 'fees_parts.dart';

/// Student identity strip above the fee hero: portrait, active badge, class
/// line, session chip and the school ID from the reference markup.
class FeesStudentCard extends StatelessWidget {
  const FeesStudentCard({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return FeeSectionCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: palette.feesChip,
                    shape: BoxShape.circle,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.asset(
                          'assets/images/student_portrait.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                      const Positioned(
                        right: 0,
                        bottom: 0,
                        child: SizedBox(
                          width: 14,
                          height: 14,
                          child: CircleAvatar(
                            backgroundColor: StitchColors.emerald600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              FeesData.studentName,
                              style: AppTypography.feesTitle.copyWith(
                                color: palette.feesInk,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 6),
                          FeePill(
                            label: 'Active',
                            background: palette.feesBadgeBg,
                            foreground: palette.feesBadgeInk,
                            letterSpacing: 0.5,
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${FeesData.className} • ${FeesData.section} • '
                        'Roll: ${FeesData.rollNo}',
                        style: AppTypography.feesBodySmall.copyWith(
                          color: palette.feesMuted,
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
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: palette.feesHigh,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.school, size: 14, color: palette.feesPrimaryInk),
                    const SizedBox(width: 4),
                    Text(
                      FeesData.session,
                      style: AppTypography.feesLabelSmall.copyWith(
                        color: palette.feesMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'ID: ${FeesData.studentId}',
                style: AppTypography.feesLabelSmall.copyWith(
                  color: palette.feesFaint,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

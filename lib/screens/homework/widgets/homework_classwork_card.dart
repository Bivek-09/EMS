import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../homework_data.dart';

/// Daily classwork board card: orange-left rail, subject badge, board title,
/// teacher notes and the attached classroom material.
class HomeworkClassworkCard extends StatelessWidget {
  const HomeworkClassworkCard({super.key, required this.item});

  final ClassworkItem item;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.lg),
      child: Container(
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(AppRadii.lg),
          border: Border.all(color: palette.homeworkCardBorder),
          boxShadow: AppShadows.homeworkCard,
        ),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 5,
              child: ColoredBox(
                color: palette.isDark
                    ? palette.primary
                    : StitchColors.homeworkAmber500,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: palette.isDark
                              ? palette.secondary
                              : item.subjectBackground,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.class_outlined,
                          size: 18,
                          color: palette.isDark
                              ? palette.primary
                              : item.subjectForeground,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: palette.isDark
                                    ? palette.secondary
                                    : item.subjectBackground,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                item.subject.toUpperCase(),
                                style: AppTypography.homeworkBadge.copyWith(
                                  color: palette.isDark
                                      ? palette.primary
                                      : item.subjectForeground,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.time,
                              style: AppTypography.homeworkMeta.copyWith(
                                color: palette.homeworkFaint,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.title,
                    style: AppTypography.homeworkCardTitle.copyWith(
                      color: palette.isDark
                          ? palette.textStrong
                          : StitchColors.homeworkStone800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.description,
                    style: AppTypography.homeworkDescription.copyWith(
                      color: palette.homeworkMuted,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: palette.homeworkSoftTint,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: palette.homeworkBorder),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.attachment_outlined,
                          size: 16,
                          color: palette.primary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item.attachment,
                            style: AppTypography.homeworkFooter.copyWith(
                              color: palette.primary,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Icon(
                          Icons.chevron_right,
                          size: 14,
                          color: palette.primary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

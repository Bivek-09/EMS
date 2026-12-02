import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../classes_data.dart';

/// One enrolled-subject row: coloured icon tile, title/progress, metadata and
/// trailing chevron. Mirrors the reference's `active:scale-[0.99]` feedback.
class SubjectCard extends StatelessWidget {
  const SubjectCard({super.key, required this.subject, required this.onTap});

  final ClassSubject subject;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final iconColor = subject.themePrimaryIcon
        ? palette.primary
        : subject.iconForeground;

    return Material(
      color: palette.classesLowest,
      borderRadius: BorderRadius.circular(AppRadii.md),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.md),
            boxShadow: AppShadows.classesCard,
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: subject.iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: subject.icon != null
                      ? Icon(subject.icon, size: 24, color: iconColor)
                      : Text(
                          subject.glyph ?? '',
                          style: AppTypography.classesMetric.copyWith(
                            fontSize: 20,
                            color: iconColor,
                          ),
                        ),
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
                            subject.cardTitle,
                            style: AppTypography.classesSubjectTitle.copyWith(
                              color: palette.classesFixedText,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          subject.progress,
                          style: AppTypography.classesLabelSm.copyWith(
                            color: palette.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subject.cardSubtitle,
                      style: AppTypography.classesBodySm.copyWith(
                        color: palette.classesVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: palette.classesContainer,
                            borderRadius: BorderRadius.circular(AppRadii.sm),
                          ),
                          child: Text(
                            subject.periodsShort,
                            style: AppTypography.classesLabelSm.copyWith(
                              color: palette.classesVariant,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            subject.teacher,
                            style: AppTypography.classesBodyXs.copyWith(
                              color: palette.classesVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: palette.classesOutlineVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

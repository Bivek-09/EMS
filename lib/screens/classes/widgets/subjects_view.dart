import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../classes_data.dart';
import 'subject_card.dart';
import 'syllabus_progress.dart';

/// "My Subjects" panel: academic meta header, progress ring and six subjects.
class SubjectsView extends StatelessWidget {
  const SubjectsView({
    super.key,
    required this.onSubjectTap,
    this.subjects = ClassesData.subjects,
  });

  final ValueChanged<ClassSubject> onSubjectTap;
  final List<ClassSubject> subjects;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Enrolled Subjects',
                      style: AppTypography.classesHeadlineSm.copyWith(
                        color: palette.classesFixedText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Class 10 • Academic Session 2082–83 BS',
                      style: AppTypography.classesBodySm.copyWith(
                        color: palette.classesVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: palette.classesContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.filter_list,
                  size: 20,
                  color: palette.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const SyllabusProgress(),
        const SizedBox(height: 16),
        if (subjects.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: Text(
              'No subjects match your search.',
              textAlign: TextAlign.center,
              style: AppTypography.classesBodySm.copyWith(
                color: palette.classesVariant,
              ),
            ),
          )
        else
          Column(
            children: [
              for (var i = 0; i < subjects.length; i++) ...[
                SubjectCard(
                  subject: subjects[i],
                  onTap: () => onSubjectTap(subjects[i]),
                ),
                if (i != subjects.length - 1) const SizedBox(height: 8),
              ],
            ],
          ),
      ],
    );
  }
}

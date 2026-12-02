import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../classes_data.dart';

/// Native equivalent of the reference's `#subject-modal`: a translucent,
/// blurred barrier, a bottom-aligned scrollable sheet with a pull handle, a
/// metadata grid, syllabus outline, evaluation scheme and two actions.
Future<void> showSubjectDetailSheet({
  required BuildContext context,
  required ClassSubject subject,
  required VoidCallback onDownload,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close subject details',
    barrierColor: const Color(0x66000000),
    transitionDuration: const Duration(milliseconds: 280),
    pageBuilder: (context, _, _) =>
        _SubjectDetailSheet(subject: subject, onDownload: onDownload),
    transitionBuilder: (context, animation, _, child) => SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
          .animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
              reverseCurve: Curves.easeIn,
            ),
          ),
      child: child,
    ),
  );
}

class _SubjectDetailSheet extends StatelessWidget {
  const _SubjectDetailSheet({required this.subject, required this.onDownload});

  final ClassSubject subject;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
              child: const SizedBox.expand(),
            ),
          ),
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const SizedBox.expand(),
            ),
          ),
          Positioned.fill(
            child: AnimatedPadding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(context).bottom,
              ),
              duration: const Duration(milliseconds: 200),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 512,
                    maxHeight: 751,
                  ),
                  child: _SheetBody(subject: subject, onDownload: onDownload),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SheetBody extends StatelessWidget {
  const _SheetBody({required this.subject, required this.onDownload});

  final ClassSubject subject;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Material(
      color: palette.classesLowest,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 36, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: palette.classesFixed,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          subject.code,
                          style: AppTypography.classesLabelSm.copyWith(
                            color: palette.classesFixedText,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    _CloseButton(palette: palette),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  subject.name,
                  style: AppTypography.classesHeadlineMd.copyWith(
                    color: palette.classesFixedText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subject.modalType,
                  style: AppTypography.classesBodySm.copyWith(
                    color: palette.classesVariant,
                  ),
                ),
                const SizedBox(height: 16),
                _MetadataGrid(subject: subject, palette: palette),
                const SizedBox(height: 16),
                _SectionHeading(
                  icon: Icons.list_alt,
                  label: 'Curriculum Chapters',
                  palette: palette,
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: palette.classesLowest,
                    borderRadius: BorderRadius.circular(AppRadii.md),
                    boxShadow: AppShadows.classesCard,
                  ),
                  child: Text(
                    subject.topics,
                    style: AppTypography.classesBodySm.copyWith(
                      color: palette.classesVariant,
                      height: 1.7,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _SectionHeading(
                  icon: Icons.verified,
                  label: 'Marks Evaluation System',
                  palette: palette,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: _MarkCard(
                        label: 'Terminal Exams',
                        value: '75 Marks',
                        background: palette.classesContainer,
                        labelColor: palette.classesVariant,
                        valueColor: palette.classesFixedText,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _MarkCard(
                        label: 'Internal/Practical',
                        value: '25 Marks',
                        background: palette.classesSecondaryFixed.withValues(
                          alpha: 0.40,
                        ),
                        labelColor: palette.classesOnSecondaryFixed,
                        valueColor: palette.classesOnSecondaryFixed,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _PrimaryAction(
                        label: 'Download Syllabus',
                        icon: Icons.download,
                        palette: palette,
                        onTap: onDownload,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Material(
                      color: palette.classesContainer,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                      child: InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        borderRadius: BorderRadius.circular(AppRadii.md),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Text(
                            'Close',
                            style: AppTypography.classesLabelLg.copyWith(
                              color: palette.classesFixedText,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: 12,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 48,
                height: 4,
                decoration: BoxDecoration(
                  color: palette.border,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryAction extends StatelessWidget {
  const _PrimaryAction({
    required this.label,
    required this.icon,
    required this.palette,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: palette.primary,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.md),
            boxShadow: AppShadows.classesCard,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: palette.onPrimary),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTypography.classesLabelLg.copyWith(
                  color: palette.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CloseButton extends StatelessWidget {
  const _CloseButton({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: palette.classesContainer,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: () => Navigator.of(context).pop(),
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 32,
          height: 32,
          child: Icon(Icons.close, size: 20, color: palette.classesVariant),
        ),
      ),
    );
  }
}

class _MetadataGrid extends StatelessWidget {
  const _MetadataGrid({required this.subject, required this.palette});

  final ClassSubject subject;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: palette.classesLow,
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                _Meta(
                  label: 'Subject Teacher',
                  value: subject.teacher,
                  palette: palette,
                ),
                _Meta(
                  label: 'Class Location',
                  value: subject.room,
                  palette: palette,
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                _Meta(
                  label: 'Weekly Schedule',
                  value: subject.periods,
                  palette: palette,
                ),
                _Meta(
                  label: 'Syllabus Covered',
                  value: subject.progress,
                  palette: palette,
                  accent: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({
    required this.label,
    required this.value,
    required this.palette,
    this.accent = false,
  });

  final String label;
  final String value;
  final AppPalette palette;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.classesBodyXs.copyWith(
              color: palette.classesVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: AppTypography.classesLabelMd.copyWith(
              color: accent ? palette.primary : palette.classesFixedText,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.icon,
    required this.label,
    required this.palette,
  });

  final IconData icon;
  final String label;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: palette.primary),
        const SizedBox(width: 6),
        Text(
          label,
          style: AppTypography.classesLabelLg.copyWith(
            color: palette.classesFixedText,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

class _MarkCard extends StatelessWidget {
  const _MarkCard({
    required this.label,
    required this.value,
    required this.background,
    required this.labelColor,
    required this.valueColor,
  });

  final String label;
  final String value;
  final Color background;
  final Color labelColor;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadii.sm),
      ),
      child: Column(
        children: [
          Text(
            label.toUpperCase(),
            style: AppTypography.classesBodySm.copyWith(
              color: labelColor,
              fontSize: 10,
              letterSpacing: 0.8,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: AppTypography.classesLabelLg.copyWith(color: valueColor),
          ),
        ],
      ),
    );
  }
}

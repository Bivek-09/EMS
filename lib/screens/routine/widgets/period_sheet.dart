import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../routine_data.dart';

/// The slide-up period detail sheet from the reference. Implemented as a
/// general dialog so the black 50% barrier and the 2px backdrop blur match the
/// HTML exactly while remaining a fully native Flutter route.
Future<void> showPeriodDetailSheet({
  required BuildContext context,
  required RoutinePeriod period,
  required VoidCallback onContact,
  required VoidCallback onWorksheet,
  required VoidCallback onNotes,
  required VoidCallback onMarkAttendance,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close period details',
    barrierColor: StitchColors.blackAt50,
    transitionDuration: const Duration(milliseconds: 280),
    pageBuilder: (context, _, _) => _PeriodSheet(
      period: period,
      onContact: onContact,
      onWorksheet: onWorksheet,
      onNotes: onNotes,
      onMarkAttendance: onMarkAttendance,
    ),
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

class _PeriodSheet extends StatelessWidget {
  const _PeriodSheet({
    required this.period,
    required this.onContact,
    required this.onWorksheet,
    required this.onNotes,
    required this.onMarkAttendance,
  });

  final RoutinePeriod period;
  final VoidCallback onContact;
  final VoidCallback onWorksheet;
  final VoidCallback onNotes;
  final VoidCallback onMarkAttendance;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Stack(
      children: [
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
            child: const SizedBox.expand(),
          ),
        ),
        Positioned.fill(
          child: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: const SizedBox.expand(),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.85,
            ),
            child: Container(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                20 + MediaQuery.paddingOf(context).bottom,
              ),
              decoration: BoxDecoration(
                color: palette.surface,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                boxShadow: AppShadows.routineSheet,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 48,
                      height: 6,
                      decoration: BoxDecoration(
                        color: palette.isDark
                            ? StitchColors.gray500
                            : StitchColors.gray300,
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                                      style: AppTypography.routineSheetTitle
                                          .copyWith(color: palette.textStrong),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: palette.primary.withValues(
                                        alpha: 0.10,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        AppRadii.pill,
                                      ),
                                    ),
                                    child: Text(
                                      'Grade 10 - A',
                                      style: AppTypography.routineTiny.copyWith(
                                        color: palette.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${period.time} • ${period.room}',
                                style: AppTypography.routineCardMeta.copyWith(
                                  color: palette.isDark
                                      ? palette.textMuted
                                      : StitchColors.gray500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => Navigator.of(context).pop(),
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: palette.isDark
                                    ? palette.secondary
                                    : StitchColors.gray100,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.close,
                                size: 14,
                                color: palette.isDark
                                    ? palette.textMuted
                                    : StitchColors.gray500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _StatusBadge(status: period.status),
                        const SizedBox(width: 8),
                        Text(
                          period.periodNum,
                          style: AppTypography.routineTiny.copyWith(
                            color: palette.isDark
                                ? palette.textMuted
                                : StitchColors.gray400,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: palette.primaryTint,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: StitchColors.pink100),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: palette.primary,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              '👨‍🏫',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'TEACHER IN-CHARGE',
                                  style: AppTypography.routineTiny.copyWith(
                                    color: palette.isDark
                                        ? palette.textMuted
                                        : StitchColors.gray500,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  period.teacher,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.routineCardTitle
                                      .copyWith(
                                        color: palette.isDark
                                            ? palette.textPrimary
                                            : StitchColors.gray800,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: onContact,
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: palette.surface,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: StitchColors.pink100,
                                  ),
                                ),
                                child: Text(
                                  'Contact',
                                  style: AppTypography.routineActionLabel
                                      .copyWith(color: palette.primary),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: palette.isDark
                            ? palette.secondary
                            : StitchColors.gray50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: palette.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "TODAY'S TOPIC / CHAPTER",
                            style: AppTypography.routineTiny.copyWith(
                              color: palette.isDark
                                  ? palette.textMuted
                                  : StitchColors.gray400,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            period.topic,
                            style: AppTypography.routineCardTitle.copyWith(
                              color: palette.isDark
                                  ? palette.textPrimary
                                  : StitchColors.gray800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: StitchColors.rose50At60,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: StitchColors.pink100),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('📝', style: TextStyle(fontSize: 16)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'PENDING ASSIGNMENT / HOMEWORK',
                                  style: AppTypography.routineTiny.copyWith(
                                    color: palette.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  period.homework,
                                  style: AppTypography.routineCardMeta.copyWith(
                                    color: palette.isDark
                                        ? palette.textPrimary
                                        : StitchColors.gray700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: palette.isDark
                            ? palette.secondary
                            : StitchColors.gray50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: palette.border),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Syllabus Covered',
                                style: AppTypography.routineCardMeta.copyWith(
                                  color: palette.isDark
                                      ? palette.textMuted
                                      : StitchColors.gray500,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                period.progress,
                                style: AppTypography.routineCardMeta.copyWith(
                                  color: palette.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(AppRadii.pill),
                            child: LinearProgressIndicator(
                              value: period.progressPercent / 100,
                              minHeight: 8,
                              backgroundColor: palette.isDark
                                  ? palette.border
                                  : StitchColors.gray200,
                              color: palette.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _ActionButton(
                            emoji: '📥',
                            label: 'Worksheet',
                            background: palette.isDark
                                ? palette.secondary
                                : StitchColors.gray100,
                            foreground: palette.isDark
                                ? palette.textPrimary
                                : StitchColors.gray700,
                            onTap: onWorksheet,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _ActionButton(
                            emoji: '📖',
                            label: 'Lesson Notes',
                            background: StitchColors.rose50At60,
                            foreground: palette.primary,
                            border: StitchColors.pink100,
                            onTap: onNotes,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onMarkAttendance,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: palette.primary,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x1A000000),
                                blurRadius: 6,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Mark Present (08:00 AM)',
                            style: AppTypography.routineActionLabel.copyWith(
                              color: palette.onPrimary,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final completed = status == 'Completed';
    final ongoing = status == 'Ongoing';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: ongoing
            ? StitchColors.emerald50
            : completed
            ? (palette.isDark ? palette.secondary : StitchColors.gray100)
            : StitchColors.rose50At60,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status,
        style: AppTypography.routineTiny.copyWith(
          color: ongoing
              ? StitchColors.emerald700
              : completed
              ? (palette.isDark ? palette.textMuted : StitchColors.gray600)
              : palette.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.emoji,
    required this.label,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.border,
  });

  final String emoji;
  final String label;
  final Color background;
  final Color foreground;
  final Color? border;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(12),
            border: border == null ? null : Border.all(color: border!),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.routineActionLabel.copyWith(
                    color: foreground,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

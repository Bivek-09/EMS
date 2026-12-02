import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../homework_data.dart';

/// One homework assignment card: left accent rail, subject icon, subject badge,
/// title, status pill, one-line description, optional teacher remark and footer.
class HomeworkTaskCard extends StatelessWidget {
  const HomeworkTaskCard({super.key, required this.task, required this.onTap});

  final HomeworkTask task;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final visual = task.visual;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        child: ClipRRect(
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
                  width: 6,
                  child: ColoredBox(color: visual.accent),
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
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: palette.isDark
                                  ? palette.secondary
                                  : visual.iconBackground,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: palette.isDark
                                    ? palette.border
                                    : visual.iconBorder,
                              ),
                            ),
                            child: Icon(
                              visual.icon,
                              size: 20,
                              color: palette.isDark
                                  ? palette.primary
                                  : visual.iconForeground,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _Badge(
                                  label: task.subject,
                                  foreground: visual.subjectForeground,
                                  background: visual.subjectBackground,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  task.title,
                                  style: AppTypography.homeworkCardTitle
                                      .copyWith(
                                        color: palette.isDark
                                            ? palette.textStrong
                                            : StitchColors.homeworkStone800,
                                      ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 132),
                            child: _StatusBadge(task: task),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        task.description,
                        style: AppTypography.homeworkDescription.copyWith(
                          color: palette.isDark
                              ? palette.textMuted
                              : StitchColors.homeworkStone500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (task.teacherRemark != null) ...[
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: palette.isDark
                                ? palette.secondary
                                : const Color(0xB3ECFDF5), // emerald-50/70
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: palette.isDark
                                  ? palette.border
                                  : StitchColors.homeworkEmerald100,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.format_quote,
                                size: 14,
                                color: palette.isDark
                                    ? palette.primary
                                    : StitchColors.emerald700,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '"${task.teacherRemark}"',
                                  style: AppTypography.homeworkRemark.copyWith(
                                    color: palette.isDark
                                        ? palette.textPrimary
                                        : StitchColors.homeworkEmerald900,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.only(top: 12),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(color: palette.homeworkDivider),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.person_outline,
                                    size: 14,
                                    color: palette.homeworkFaint,
                                  ),
                                  const SizedBox(width: 4),
                                  Flexible(
                                    child: Text(
                                      task.teacher,
                                      style: AppTypography.homeworkFooter
                                          .copyWith(
                                            color: palette.homeworkMuted,
                                          ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '•',
                                    style: TextStyle(
                                      color: palette.homeworkFaint,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Flexible(
                                    child: Text(
                                      task.metaRight,
                                      style: AppTypography.homeworkFooter
                                          .copyWith(
                                            color: palette.primary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  task.actionText,
                                  style: AppTypography.homeworkAction.copyWith(
                                    color: palette.primary,
                                  ),
                                ),
                                const SizedBox(width: 2),
                                Icon(
                                  task.actionIcon,
                                  size: 14,
                                  color: palette.primary,
                                ),
                              ],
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
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.foreground,
    required this.background,
  });

  final String label;
  final Color foreground;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label.toUpperCase(),
        style: AppTypography.homeworkBadge.copyWith(color: foreground),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.task});

  final HomeworkTask task;

  @override
  Widget build(BuildContext context) {
    final visual = task.visual;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: visual.statusBackground,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(color: visual.statusBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(visual.statusIcon, size: 12, color: visual.statusForeground),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              task.statusText,
              style: AppTypography.homeworkStatusBadge.copyWith(
                color: visual.statusForeground,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

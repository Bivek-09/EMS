import 'package:flutter/material.dart';

import '../../../core/navigation/app_navigation.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../homework_data.dart';

/// Crimson header from the Homework & Classwork reference: simulated status
/// row, back / title / search action row and the Homework ⇄ Classwork switcher.
class HomeworkHeader extends StatelessWidget {
  const HomeworkHeader({
    super.key,
    required this.mode,
    required this.homeworkCount,
    required this.classworkCount,
    this.onBack,
    required this.onModeChanged,
    required this.onSearchTap,
  });

  final HomeworkMode mode;
  final int homeworkCount;
  final int classworkCount;
  final VoidCallback? onBack;
  final ValueChanged<HomeworkMode> onModeChanged;
  final VoidCallback onSearchTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    final topInset = MediaQuery.viewPaddingOf(context).top;
    return Container(
      decoration: BoxDecoration(
        color: palette.homeworkHeaderBackground,
        boxShadow: AppShadows.homeworkHeader,
      ),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        topInset + 8,
        AppSpacing.screenHorizontal,
        12,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 44,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _RoundButton(
                  tooltip: 'Back to Dashboard',
                  icon: Icons.chevron_left,
                  onTap: () => onBack != null ? onBack!() : AppNavigation.handleBack(context),
                  iconColor: palette.onPrimary,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Homework & Classwork',
                        style: AppTypography.homeworkHeaderTitle.copyWith(
                          color: palette.onPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${HomeworkData.classLabel} • ${HomeworkData.sectionLabel} '
                        '(${HomeworkData.studentName})',
                        style: AppTypography.homeworkHeaderSubtitle.copyWith(
                          color: StitchColors.homeworkCrimson100.withValues(
                            alpha: 0.90,
                          ),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                _RoundButton(
                  tooltip: 'Search homework',
                  icon: Icons.search,
                  onTap: onSearchTap,
                  iconColor: palette.onPrimary,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: palette.homeworkSwitcherBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                _ModeButton(
                  label: 'Homework ($homeworkCount)',
                  icon: Icons.menu_book_outlined,
                  selected: mode == HomeworkMode.homework,
                  onTap: () => onModeChanged(HomeworkMode.homework),
                ),
                _ModeButton(
                  label: 'Classwork ($classworkCount)',
                  icon: Icons.class_outlined,
                  selected: mode == HomeworkMode.classwork,
                  onTap: () => onModeChanged(HomeworkMode.classwork),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.tooltip,
    required this.icon,
    required this.onTap,
    required this.iconColor,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: palette.headerButtonTint,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 20, color: iconColor),
          ),
        ),
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: selected ? palette.surface : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              boxShadow: selected ? AppShadows.action : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 14,
                  color: selected
                      ? palette.primary
                      : StitchColors.homeworkCrimson100,
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style:
                      (selected
                              ? AppTypography.homeworkModeActive
                              : AppTypography.homeworkModeInactive)
                          .copyWith(
                            color: selected
                                ? palette.primary
                                : StitchColors.homeworkCrimson100,
                          ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


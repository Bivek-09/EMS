import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../homework_data.dart';

/// Horizontally scrollable All / Pending / Submitted / Evaluated pills with
/// live counts for the selected date.
class HomeworkStatusFilters extends StatelessWidget {
  const HomeworkStatusFilters({
    super.key,
    required this.active,
    required this.counts,
    required this.onChanged,
  });

  final HomeworkStatusFilter active;
  final Map<HomeworkStatusFilter, int> counts;
  final ValueChanged<HomeworkStatusFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final (index, entry) in HomeworkData.filters.indexed) ...[
            if (index != 0) const SizedBox(width: 8),
            _FilterPill(
              label: '${entry.$2} (${counts[entry.$1] ?? 0})',
              selected: entry.$1 == active,
              onTap: () => onChanged(entry.$1),
            ),
          ],
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final foreground = selected
        ? palette.onPrimary
        : (palette.isDark
              ? palette.textPrimary
              : StitchColors.homeworkStone600);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: selected
                ? palette.primary
                : (palette.isDark ? palette.surface : palette.surface),
            borderRadius: BorderRadius.circular(AppRadii.pill),
            border: Border.all(
              color: selected
                  ? palette.primary
                  : (palette.isDark
                        ? palette.border
                        : StitchColors.homeworkStone200),
            ),
            boxShadow: selected ? AppShadows.action : null,
          ),
          child: Text(
            label,
            style:
                (selected
                        ? AppTypography.homeworkPillActive
                        : AppTypography.homeworkPill)
                    .copyWith(color: foreground),
          ),
        ),
      ),
    );
  }
}

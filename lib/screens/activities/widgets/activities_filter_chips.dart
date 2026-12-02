import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../activities_data.dart';

/// `data-purpose="category-filter-chips"` from the reference: three pill
/// buttons with literal counts, horizontally scrollable on narrow devices so
/// the labels are never clipped.
class ActivitiesFilterChips extends StatelessWidget {
  const ActivitiesFilterChips({
    super.key,
    required this.activeKey,
    required this.onChanged,
  });

  final String activeKey;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      decoration: BoxDecoration(
        color: palette.activitiesBackground,
        border: Border(bottom: BorderSide(color: palette.border)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final filter in ActivitiesData.filters) ...[
              if (filter != ActivitiesData.filters.first)
                const SizedBox(width: 8),
              _FilterChip(
                label: filter.$2,
                count: filter.$3,
                selected: activeKey == filter.$1,
                onTap: () => onChanged(filter.$1),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: selected ? 16 : 14,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: selected ? palette.primary : palette.surface,
            borderRadius: BorderRadius.circular(AppRadii.pill),
            border: selected ? null : Border.all(color: palette.border),
            boxShadow: selected ? AppShadows.action : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style:
                    (selected
                            ? AppTypography.activitiesChipActive
                            : AppTypography.activitiesChip)
                        .copyWith(
                          color: selected
                              ? palette.onPrimary
                              : palette.textPrimary,
                        ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: selected
                      ? palette.onPrimary.withValues(alpha: 0.20)
                      : (palette.isDark
                            ? palette.secondary
                            : StitchColors.slate100),
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Text(
                  '$count',
                  style: AppTypography.activitiesChipBadge.copyWith(
                    color: selected
                        ? palette.onPrimary
                        : (palette.isDark
                              ? palette.textMuted
                              : StitchColors.slate600),
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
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

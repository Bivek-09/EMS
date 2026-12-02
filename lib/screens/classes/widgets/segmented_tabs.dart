import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// The reference's segmented `My Subjects / My Class` switch.
class SegmentedTabs extends StatelessWidget {
  const SegmentedTabs({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
    required this.subjectCount,
  });

  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final int subjectCount;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: palette.classesContainer,
        borderRadius: BorderRadius.circular(999),
        boxShadow: AppShadows.classesCard,
      ),
      child: Row(
        children: [
          Expanded(
            child: _Segment(
              label: 'My Subjects',
              icon: Icons.menu_book,
              count: subjectCount,
              active: selectedIndex == 0,
              palette: palette,
              onTap: () => onChanged(0),
            ),
          ),
          Expanded(
            child: _Segment(
              label: 'My Class',
              icon: Icons.groups,
              active: selectedIndex == 1,
              palette: palette,
              onTap: () => onChanged(1),
            ),
          ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.icon,
    required this.active,
    required this.palette,
    required this.onTap,
    this.count,
  });

  final String label;
  final IconData icon;
  final bool active;
  final AppPalette palette;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final foreground = active ? palette.onPrimary : palette.classesVariant;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: active ? palette.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
            boxShadow: active ? AppShadows.classesCard : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: foreground),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: AppTypography.classesLabelLg.copyWith(
                    color: foreground,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (active && count != null) ...[
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: palette.onPrimary.withValues(alpha: 0.20),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$count',
                    style: AppTypography.classesLabelSm.copyWith(
                      color: palette.onPrimary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

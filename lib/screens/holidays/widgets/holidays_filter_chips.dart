import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../holidays_data.dart';

/// Horizontally scrollable filter pill row. Active/inactive colours mirror the
/// reference exactly for the default palette and recolour with other themes.
class HolidaysFilterChips extends StatelessWidget {
  const HolidaysFilterChips({
    super.key,
    required this.activeCategory,
    required this.onChanged,
  });

  final String activeCategory;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: HolidaysData.filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 4),
        itemBuilder: (context, index) {
          final filter = HolidaysData.filters[index];
          final active = filter.$1 == activeCategory;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => onChanged(filter.$1),
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: active ? palette.primary : palette.holidaysCard,
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 2,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        filter.$2,
                        style: AppTypography.holidaysLabel.copyWith(
                          color: active
                              ? palette.onPrimary
                              : palette.holidaysMuted,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: active
                              ? palette.onPrimary.withValues(alpha: 0.25)
                              : palette.holidaysChip,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          '${filter.$3}',
                          style: AppTypography.holidaysBadge.copyWith(
                            color: active
                                ? palette.onPrimary
                                : palette.holidaysMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

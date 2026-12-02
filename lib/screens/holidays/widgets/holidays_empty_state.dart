import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// `#noSearchResults` — shown only when a search/filter combination matches
/// zero holidays.
class HolidaysEmptyState extends StatelessWidget {
  const HolidaysEmptyState({super.key, required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 40, 16, 40),
      decoration: BoxDecoration(
        color: palette.holidaysCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: palette.holidaysOutline.withValues(alpha: 0.3),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: palette.holidaysHigh,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.event_busy, size: 32, color: palette.secondary),
          ),
          const SizedBox(height: 12),
          Text(
            'No holidays found',
            style: AppTypography.holidaysTitle.copyWith(
              color: palette.holidaysInk,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 240),
            child: Text(
              "We couldn't find any holiday matching your search term.",
              style: AppTypography.holidaysSmall.copyWith(
                color: palette.holidaysMuted,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onReset,
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: palette.holidaysHeaderBg,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x14000000),
                      blurRadius: 2,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: Text(
                  'Reset Search',
                  style: AppTypography.holidaysLabel.copyWith(
                    color: palette.onPrimary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

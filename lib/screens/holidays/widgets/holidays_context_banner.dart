import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../holidays_data.dart';

/// Session pill bar followed by the "Next Holiday" delight widget.
class HolidaysContextBanner extends StatelessWidget {
  const HolidaysContextBanner({super.key, required this.onViewFeatured});

  final VoidCallback onViewFeatured;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SessionPill(palette: palette),
          const SizedBox(height: 8),
          _HeroCard(palette: palette, onView: onViewFeatured),
        ],
      ),
    );
  }
}

class _SessionPill extends StatelessWidget {
  const _SessionPill({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: palette.holidaysSoft,
        borderRadius: BorderRadius.circular(999),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: palette.secondary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            HolidaysData.session,
            style: AppTypography.holidaysBadge.copyWith(
              color: palette.primary,
              letterSpacing: 0.8,
            ),
          ),
          const Spacer(),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              children: [
                Text(
                  '${HolidaysData.total}',
                  style: AppTypography.holidaysLabel.copyWith(
                    color: palette.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 3),
                Text(
                  'Total',
                  style: AppTypography.holidaysBadge.copyWith(
                    color: palette.holidaysMuted,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '•',
                  style: AppTypography.holidaysBadge.copyWith(
                    color: palette.holidaysMuted.withValues(alpha: 0.4),
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '${HolidaysData.upcoming}',
                  style: AppTypography.holidaysLabel.copyWith(
                    color: palette.secondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 3),
                Text(
                  'Upcoming',
                  style: AppTypography.holidaysBadge.copyWith(
                    color: palette.holidaysMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.palette, required this.onView});

  final AppPalette palette;
  final VoidCallback onView;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              palette.holidaysHeaderBg,
              palette.secondary,
              palette.holidaysHeaderBg,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: AppShadows.holidaysHero,
        ),
        child: Stack(
          children: [
            // Decorative festive glow in the bottom-right corner.
            Positioned(
              right: -16,
              bottom: -24,
              child: Container(
                width: 112,
                height: 112,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: 12,
              top: 12,
              child: Icon(
                Icons.celebration_outlined,
                size: 64,
                color: Colors.white.withValues(alpha: 0.15),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.20),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.upcoming,
                                size: 14,
                                color: StitchColors.holidaysTertiaryFixedDim,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                HolidaysData.countdown,
                                style: AppTypography.holidaysBadge.copyWith(
                                  color: palette.onPrimary,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          HolidaysData.featuredTitle,
                          style: AppTypography.holidaysTitle.copyWith(
                            color: palette.onPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          HolidaysData.featuredMeta,
                          style: AppTypography.holidaysSmall.copyWith(
                            color: StitchColors.holidaysPrimaryFixedDim,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onView,
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: palette.holidaysCard,
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x29000000),
                              blurRadius: 6,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'View',
                              style: AppTypography.holidaysLabel.copyWith(
                                color: palette.primary,
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              size: 16,
                              color: palette.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

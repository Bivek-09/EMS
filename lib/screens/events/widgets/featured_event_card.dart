import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../events_data.dart';

/// The hero card for the annual function: image banner, floating badges and
/// a compact date/venue footer.
class FeaturedEventCard extends StatelessWidget {
  const FeaturedEventCard({
    super.key,
    required this.event,
    required this.registered,
    required this.onTap,
  });

  final EventItem event;
  final bool registered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: palette.surface,
            border: Border.all(color: palette.eventsBorder),
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.eventsCard,
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 176,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      'assets/images/activity_cultural_program.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        color: StitchColors.slate900,
                        child: Icon(
                          event.icon,
                          size: 56,
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [0, 0.5, 1],
                          colors: [
                            Colors.transparent,
                            Color(0x59000000),
                            Color(0xD9000000),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: palette.primary.withValues(alpha: 0.95),
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: AppShadows.classesCard,
                        ),
                        child: Text(
                          'FEATURED EVENT',
                          style: AppTypography.eventsBadge.copyWith(
                            color: palette.onPrimary,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: registered
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.95),
                          borderRadius: BorderRadius.circular(999),
                          border: registered
                              ? Border.all(color: StitchColors.emerald700)
                              : null,
                        ),
                        child: Text(
                          registered ? '✓ Registered' : 'Open for Entry',
                          style: AppTypography.eventsBadgeStrong.copyWith(
                            color: registered
                                ? StitchColors.emerald700
                                : palette.primary,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 12,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Grand Annual Celebration',
                            style: AppTypography.eventsHeroEyebrow.copyWith(
                              color: StitchColors.rose200,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Annual Function',
                            style: AppTypography.eventsHeroTitle.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: StitchColors.rose50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.calendar_month_outlined,
                        size: 16,
                        color: palette.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.date,
                            style: AppTypography.eventsMeta.copyWith(
                              color: palette.eventsInk,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Main School Auditorium & Campus Ground',
                            style: AppTypography.eventsMetaSmall.copyWith(
                              color: palette.eventsMuted,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: StitchColors.slate50,
                        border: Border.all(color: palette.eventsBorder),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.chevron_right,
                        size: 14,
                        color: palette.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

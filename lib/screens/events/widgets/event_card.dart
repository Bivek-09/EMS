import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../events_data.dart';

/// Compact list row for every non-featured event.
class EventCard extends StatelessWidget {
  const EventCard({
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
    final theme = event.theme;

    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: palette.surface,
            border: Border.all(color: palette.eventsBorder),
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.eventsCard,
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: theme.tile,
                  border: Border.all(color: theme.border),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(event.icon, size: 24, color: theme.foreground),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            event.title,
                            style: AppTypography.eventsCardTitle.copyWith(
                              color: palette.eventsInk,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: theme.tagBackground,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            event.typeLabel,
                            style: AppTypography.eventsBadge.copyWith(
                              color: theme.tagForeground,
                            ),
                          ),
                        ),
                        if (registered) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: StitchColors.emerald50,
                              border: Border.all(
                                color: StitchColors.emerald700,
                              ),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '✓ Registered',
                              style: AppTypography.eventsBadge.copyWith(
                                color: StitchColors.emerald700,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${event.date} • ${event.nepaliDate}',
                      style: AppTypography.eventsMeta.copyWith(
                        color: palette.eventsMuted,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 1),
                    Text(
                      event.venue,
                      style: AppTypography.eventsMetaSmall.copyWith(
                        color: palette.eventsFaint,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, size: 16, color: palette.eventsFaint),
            ],
          ),
        ),
      ),
    );
  }
}

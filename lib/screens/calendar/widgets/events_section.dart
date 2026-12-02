import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../calendar_data.dart';
import 'calendar_event_icon.dart';

/// The date-aware events section: heading + short-date badge, View All action,
/// a list of event cards or the warm empty state.
class EventsSection extends StatelessWidget {
  const EventsSection({
    super.key,
    required this.dateKey,
    required this.events,
    required this.onEventTap,
    required this.onViewAll,
    required this.onReturnToReferenceDate,
  });

  final String dateKey;
  final List<CalendarEvent> events;
  final ValueChanged<CalendarEvent> onEventTap;
  final VoidCallback onViewAll;
  final VoidCallback onReturnToReferenceDate;

  String get _title => dateKey == CalendarData.selectedDateKey
      ? "Today's Events"
      : 'Scheduled Events';

  @override
  Widget build(BuildContext context) {
    final parts = dateKey.split('-');
    final badge =
        '${CalendarData.monthShortName(int.parse(parts[1]))} ${int.parse(parts[2])}';

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    _title,
                    style: AppTypography.calendarHeadlineSm.copyWith(
                      color: StitchColors.onSurfaceFixed,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: StitchColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      badge,
                      style: AppTypography.calendarLabelSm.copyWith(
                        color: StitchColors.calendarPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onViewAll,
                  borderRadius: BorderRadius.circular(8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View All',
                        style: AppTypography.calendarLabelLg.copyWith(
                          color: StitchColors.calendarSecondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 2),
                      const Icon(
                        Icons.arrow_forward,
                        size: 18,
                        color: StitchColors.calendarSecondary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (events.isEmpty)
            _EmptyState(onReturn: onReturnToReferenceDate)
          else
            for (var i = 0; i < events.length; i++) ...[
              if (i > 0) const SizedBox(height: 8),
              _EventCard(event: events[i], onTap: () => onEventTap(events[i])),
            ],
        ],
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event, required this.onTap});

  final CalendarEvent event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.calendarEventCard,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      CalendarEventIcon(event: event),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              event.title,
                              style: AppTypography.calendarLabelLg.copyWith(
                                color: StitchColors.onSurfaceFixed,
                                fontWeight: FontWeight.w700,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${event.time} • ${event.location}',
                              style: AppTypography.calendarBodySm.copyWith(
                                color: StitchColors.onSurfaceVariantFixed,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.chevron_right,
                  size: 22,
                  color: StitchColors.calendarOutlineVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onReturn});

  final VoidCallback onReturn;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.calendarEmpty,
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: StitchColors.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.event_available,
              size: 24,
              color: StitchColors.onSurfaceVariantFixed,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'No Events Scheduled',
            style: AppTypography.calendarHeadlineSm.copyWith(
              color: StitchColors.onSurfaceFixed,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: 240,
            child: Text(
              'Regular classroom routines and standard lecture schedule apply '
              'for this day.',
              textAlign: TextAlign.center,
              style: AppTypography.calendarBodySm.copyWith(
                color: StitchColors.onSurfaceVariantFixed,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onReturn,
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: StitchColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Return to Nov 19',
                  style: AppTypography.calendarLabelMd.copyWith(
                    color: StitchColors.calendarPrimary,
                    fontWeight: FontWeight.w700,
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

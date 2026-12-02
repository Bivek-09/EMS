import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../calendar_data.dart';

/// Native equivalent of the reference `#allEventsModal`: a scrollable
/// month-schedule sheet capped at 777px. Tapping a row closes this sheet and
/// opens that event's detail sheet via [onEventSelected].
Future<void> showCalendarAllEventsSheet({
  required BuildContext context,
  required List<CalendarEvent> events,
  required ValueChanged<CalendarEvent> onEventSelected,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Monthly schedule',
    barrierColor: StitchColors.calendarBlackOverlay,
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (context, animation, secondaryAnimation) =>
        _AllEventsSheet(events: events, onEventSelected: onEventSelected),
  );
}

class _AllEventsSheet extends StatelessWidget {
  const _AllEventsSheet({required this.events, required this.onEventSelected});

  final List<CalendarEvent> events;
  final ValueChanged<CalendarEvent> onEventSelected;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
              child: const SizedBox.expand(),
            ),
          ),
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const SizedBox.expand(),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 512, maxHeight: 777),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: palette.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                boxShadow: AppShadows.calendarSheet,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Container(
                      width: 48,
                      height: 6,
                      decoration: BoxDecoration(
                        color: StitchColors.calendarSurfaceVariant,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${CalendarData.monthLabel} Schedule',
                              style: AppTypography.calendarHeadlineSm.copyWith(
                                color: StitchColors.onSurfaceFixed,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'All scheduled exams, celebrations & activities',
                              style: AppTypography.calendarBodySm.copyWith(
                                color: StitchColors.onSurfaceVariantFixed,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => Navigator.of(context).pop(),
                          borderRadius: BorderRadius.circular(18),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: StitchColors.surfaceContainer,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close,
                              size: 20,
                              color: StitchColors.onSurfaceFixed,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: ListView.separated(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: events.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) => _ScheduleRow(
                        event: events[index],
                        onTap: () {
                          Navigator.of(context).pop();
                          onEventSelected(events[index]);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleRow extends StatelessWidget {
  const _ScheduleRow({required this.event, required this.onTap});

  final CalendarEvent event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final parts = event.dateKey.split('-');
    final day = int.parse(parts[2]);

    return Container(
      decoration: BoxDecoration(
        color: StitchColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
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
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: palette.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              CalendarData.monthShortName(int.parse(parts[1]))
                                  .toUpperCase(),
                              style: AppTypography.calendarLabelSm.copyWith(
                                color: palette.onPrimary,
                                fontWeight: FontWeight.w700,
                                height: 1.0,
                              ),
                            ),
                            Text(
                              '$day',
                              style: AppTypography.calendarHeadlineSm.copyWith(
                                color: palette.onPrimary,
                                fontWeight: FontWeight.w700,
                                height: 1.1,
                              ),
                            ),
                          ],
                        ),
                      ),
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
                              '${event.time} • ${event.category}',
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
                  size: 20,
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

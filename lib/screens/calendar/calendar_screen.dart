import 'package:flutter/material.dart';

import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/floating_toast.dart';
import 'calendar_data.dart';
import 'widgets/all_events_sheet.dart';
import '../shell/app_bottom_nav.dart';
import 'widgets/calendar_header.dart';
import 'widgets/events_section.dart';
import 'widgets/event_detail_sheet.dart';
import 'widgets/month_calendar_card.dart';
import 'widgets/term_highlights.dart';
import 'widgets/term_overview.dart';

/// The application's first screen — a native Flutter re-engineering of the
/// School Calendar Stitch reference. The legacy four-tab shell, Routine,
/// Activities and Appearance screens remain reachable through the navigation.
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({
    super.key,
    required this.onOpenHome,
    required this.onOpenAccount,
    required this.onOpenMore,
    this.onBack,
  });

  final VoidCallback onOpenHome;
  final VoidCallback onOpenAccount;
  final VoidCallback onOpenMore;

  /// Falls back to [onOpenHome] when omitted, preserving standalone use.
  final VoidCallback? onBack;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _viewMonth = DateTime(CalendarData.year, CalendarData.month);
  String _selectedDateKey = CalendarData.selectedDateKey;
  final Set<String> _reminders = <String>{};

  void _changeMonth(int delta) {
    setState(() {
      _viewMonth = DateTime(_viewMonth.year, _viewMonth.month + delta);
      // The reference calls updateEventsList() for day 1 after paging.
      _selectedDateKey = CalendarData.formatDateKey(
        _viewMonth.year,
        _viewMonth.month,
        1,
      );
    });
  }

  void _selectDate(String dateKey) {
    setState(() {
      _selectedDateKey = dateKey;
      final parts = dateKey.split('-').map(int.parse).toList();
      if (parts[0] != _viewMonth.year || parts[1] != _viewMonth.month) {
        _viewMonth = DateTime(parts[0], parts[1]);
      }
    });
  }

  List<CalendarEvent> get _eventsForSelectedDate =>
      CalendarData.eventsFor(_selectedDateKey);

  void _openEvent(CalendarEvent event) {
    showCalendarEventSheet(
      context: context,
      event: event,
      initiallySet: _reminders.contains(event.id),
      onReminderChanged: (isSet) {
        setState(() {
          if (isSet) {
            _reminders.add(event.id);
          } else {
            _reminders.remove(event.id);
          }
        });
        FloatingToast.show(
          context,
          isSet ? 'Reminder set for ${event.title}' : 'Reminder removed',
          icon: isSet ? '🔔' : 'ℹ',
        );
      },
    );
  }

  void _openAllEvents() {
    final sorted = [...CalendarData.events]
      ..sort((a, b) => a.dateKey.compareTo(b.dateKey));
    showCalendarAllEventsSheet(
      context: context,
      events: sorted,
      onEventSelected: (event) {
        _selectDate(event.dateKey);
        _openEvent(event);
      },
    );
  }

  void _openHighlight(String eventId) {
    final event = CalendarData.events.firstWhere((item) => item.id == eventId);
    _selectDate(event.dateKey);
    _openEvent(event);
  }


  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final background = palette.isDark
        ? palette.background
        : palette.primary == StitchColors.primary
        ? StitchColors.background
        : palette.background;

    return Scaffold(
      backgroundColor: background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CalendarHeader(
            onBack: widget.onBack ?? widget.onOpenHome,
            onNotificationsTap: () => FloatingToast.show(
              context,
              'You are all caught up',
              icon: '🔔',
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                const TermOverview(),
                MonthCalendarCard(
                  viewYear: _viewMonth.year,
                  viewMonth: _viewMonth.month,
                  selectedDateKey: _selectedDateKey,
                  onPreviousMonth: () => _changeMonth(-1),
                  onNextMonth: () => _changeMonth(1),
                  onDateSelected: _selectDate,
                ),
                EventsSection(
                  dateKey: _selectedDateKey,
                  events: _eventsForSelectedDate,
                  onEventTap: _openEvent,
                  onViewAll: _openAllEvents,
                  onReturnToReferenceDate: () =>
                      _selectDate(CalendarData.selectedDateKey),
                ),
                TermHighlights(
                  onAnnualSportsTap: () => _openHighlight('ev-20'),
                  onPtmTap: () => _openHighlight('ev-27'),
                ),
              ],
            ),
          ),
          const AppBottomNav(),
        ],
      ),
    );
  }
}

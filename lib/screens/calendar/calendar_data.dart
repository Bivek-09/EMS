import 'package:flutter/material.dart';

import '../../core/design_system.dart';

/// Foreground role of an event's 44x44 icon tile, transcribed from the
/// `categoryColor` classes in the Stitch calendar data repository.
enum CalendarEventTone {
  primaryContainer,
  primary,
  onSecondaryFixedVariant,
  onTertiaryFixedVariant,
}

/// Background role of an event's 44x44 icon tile.
enum CalendarEventSurface {
  secondaryFixed,
  tertiaryFixed,
  surfaceContainerHigh,
}

/// A single event from the Stitch `CALENDAR_DATA.events` repository.
@immutable
class CalendarEvent {
  const CalendarEvent({
    required this.id,
    required this.dateKey,
    required this.title,
    required this.time,
    required this.location,
    required this.category,
    required this.icon,
    required this.tone,
    required this.surface,
    required this.coordinator,
    required this.description,
  });

  final String id;
  final String dateKey;
  final String title;
  final String time;
  final String location;
  final String category;
  final IconData icon;
  final CalendarEventTone tone;
  final CalendarEventSurface surface;
  final String coordinator;
  final String description;

  /// `Nov 19` — the short badge shown next to the section heading.
  String get shortDate {
    final parts = dateKey.split('-');
    return '${CalendarData.monthShortName(int.parse(parts[1]))} ${int.parse(parts[2])}';
  }
}

/// Faithful transcription of the reference `CALENDAR_DATA` repository. All
/// content is static prototype data; no backend or network layer is implied.
abstract final class CalendarData {
  static const int year = 2026;
  static const int month = 11;
  static const String monthLabel = 'November 2026';
  static const String nepaliLabel = 'Kartik / Mangsir 2082 BS';
  static const String alternateNepaliLabel = 'Bikram Sambat 2082 Academic';
  static const String selectedDateKey = '2026-11-19';

  static const List<String> weekdays = [
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
  ];

  static const List<CalendarEvent> events = [
    CalendarEvent(
      id: 'ev-10',
      dateKey: '2026-11-10',
      title: 'Sports Day - Heats & Relays',
      time: '08:30 AM – 03:00 PM',
      location: 'Main Sports Ground',
      category: 'Athletics',
      icon: Icons.sports_soccer,
      tone: CalendarEventTone.onTertiaryFixedVariant,
      surface: CalendarEventSurface.tertiaryFixed,
      coordinator: 'Coach R. Thapa (Physical Ed)',
      description:
          'Preliminary heats for inter-house track competitions, shot put, and '
          'sprint relays for Middle and High School batches.',
    ),
    CalendarEvent(
      id: 'ev-14',
      dateKey: '2026-11-14',
      title: "Children's Day & Special Assembly",
      time: '09:00 AM – 11:30 AM',
      location: 'Assembly Hall',
      category: 'Celebration',
      icon: Icons.celebration,
      tone: CalendarEventTone.onSecondaryFixedVariant,
      surface: CalendarEventSurface.secondaryFixed,
      coordinator: 'Student Council & House Prefects',
      description:
          'Special morning assembly, musical tribute, creative arts '
          'presentation, and token distribution honoring our students.',
    ),
    CalendarEvent(
      id: 'ev-15',
      dateKey: '2026-11-15',
      title: 'Pre-Exhibition Model Submission',
      time: '10:00 AM – 01:00 PM',
      location: 'STEM Laboratory Block',
      category: 'Academic',
      icon: Icons.science,
      tone: CalendarEventTone.primary,
      surface: CalendarEventSurface.surfaceContainerHigh,
      coordinator: 'Mrs. Manandhar (Science Lab Head)',
      description:
          'All student teams must submit their finalized hardware prototypes '
          'and poster abstracts for the upcoming Science Exhibition.',
    ),
    CalendarEvent(
      id: 'ev-19',
      dateKey: '2026-11-19',
      title: 'Science Exhibition',
      time: '10:00 AM – 12:00 PM',
      location: 'Auditorium & Lab Corridors',
      category: 'Flagship Event',
      icon: Icons.calendar_month,
      tone: CalendarEventTone.primaryContainer,
      surface: CalendarEventSurface.secondaryFixed,
      coordinator: 'Prof. A. Shakya & Student Innovators',
      description:
          'Grand annual Science Exhibition highlighting automation, renewable '
          'energy models, eco-science, and interactive coding labs.',
    ),
    CalendarEvent(
      id: 'ev-20',
      dateKey: '2026-11-20',
      title: 'Sports Day Finals',
      time: '09:00 AM – 04:00 PM',
      location: 'Guras Athletic Complex',
      category: 'Sports Finals',
      icon: Icons.emoji_events,
      tone: CalendarEventTone.onTertiaryFixedVariant,
      surface: CalendarEventSurface.tertiaryFixed,
      coordinator: 'Sports Committee & Principal',
      description:
          'Championship day for football final, badminton doubles, and medal '
          'ceremony for all house champions.',
    ),
    CalendarEvent(
      id: 'ev-25',
      dateKey: '2026-11-25',
      title: 'Debate Competition & Cultural Showcase',
      time: '11:00 AM – 02:30 PM',
      location: 'Multimedia Hall B',
      category: 'Co-curricular',
      icon: Icons.mic,
      tone: CalendarEventTone.primary,
      surface: CalendarEventSurface.surfaceContainerHigh,
      coordinator: 'Literary & Cultural Society',
      description:
          'Inter-school bilingual parliamentary debate followed by traditional '
          'instrumental performances.',
    ),
    CalendarEvent(
      id: 'ev-27',
      dateKey: '2026-11-27',
      title: 'Parent-Teacher Meeting (PTM)',
      time: '11:00 AM – 02:00 PM',
      location: 'Respective Classrooms',
      category: 'Parent Meeting',
      icon: Icons.groups,
      tone: CalendarEventTone.primaryContainer,
      surface: CalendarEventSurface.secondaryFixed,
      coordinator: 'Class Teachers - Grades 1 to 10',
      description:
          "Mandatory Term 2 progress meeting. Parents can collect student "
          "portfolios, attendance logs, and teachers' guidance notes.",
    ),
  ];

  static String formatDateKey(int year, int month, int day) {
    final mm = month.toString().padLeft(2, '0');
    final dd = day.toString().padLeft(2, '0');
    return '$year-$mm-$dd';
  }

  static List<CalendarEvent> eventsFor(String dateKey) =>
      events.where((event) => event.dateKey == dateKey).toList();

  static bool hasEvents(String dateKey) =>
      events.any((event) => event.dateKey == dateKey);

  static String monthShortName(int month) {
    const names = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return names[(month - 1) % 12];
  }

  static String monthLongName(int month) {
    const names = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return names[(month - 1) % 12];
  }

  static int daysInMonth(int year, int month) {
    // Day 0 of the following month is the last day of this one.
    return DateTime(year, month + 1, 0).day;
  }

  static int firstWeekdayIndex(int year, int month) =>
      DateTime(year, month, 1).weekday % 7;

  /// Resolves the event icon background from the fixed Stitch tokens.
  static Color surfaceColor(CalendarEventSurface surface) {
    switch (surface) {
      case CalendarEventSurface.secondaryFixed:
        return StitchColors.secondaryFixed;
      case CalendarEventSurface.tertiaryFixed:
        return StitchColors.calendarTertiaryFixed;
      case CalendarEventSurface.surfaceContainerHigh:
        return StitchColors.surfaceContainerHigh;
    }
  }

  /// Resolves the event icon foreground. Only the primary roles follow the
  /// active theme — everything else is a fixed Material 3 token.
  static Color foregroundColor(CalendarEventTone tone, AppPalette palette) {
    switch (tone) {
      case CalendarEventTone.primaryContainer:
        return palette.primary;
      case CalendarEventTone.primary:
        return StitchColors.calendarPrimary;
      case CalendarEventTone.onSecondaryFixedVariant:
        return StitchColors.calendarOnSecondaryFixedVariant;
      case CalendarEventTone.onTertiaryFixedVariant:
        return StitchColors.calendarOnTertiaryFixedVariant;
    }
  }
}

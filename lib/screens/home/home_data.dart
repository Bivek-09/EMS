import 'package:flutter/material.dart';

/// Real app destinations behind the dashboard quick-action icons.
enum DashboardDestination {
  routine,
  homework,
  notices,
  attendance,
  subjects,
  events,
  calendar,
  transport,
  more,
}

/// Static content from the Stitch Home tab. Kept in one place so the UI widgets
/// stay purely presentational. In a later phase these objects can be populated
/// by repositories without touching any layout code.
abstract final class HomeData {
  static const String studentName = 'Bivek Don';
  static const String studentClass = 'Class 10';
  static const String studentSection = 'Section A';
  static const String portraitAsset = 'assets/images/student_portrait.jpg';

  static const List<QuickActionData> quickActions = [
    QuickActionData(
      'Routine',
      Icons.calendar_month_rounded,
      DashboardDestination.routine,
    ),
    QuickActionData(
      'Homework',
      Icons.menu_book_rounded,
      DashboardDestination.homework,
    ),
    QuickActionData(
      'Notices',
      Icons.campaign_rounded,
      DashboardDestination.notices,
      hasBadge: true,
    ),
    QuickActionData(
      'Attendance',
      Icons.event_available_rounded,
      DashboardDestination.attendance,
    ),
    QuickActionData(
      'Subjects',
      Icons.auto_stories_rounded,
      DashboardDestination.subjects,
    ),
    QuickActionData(
      'Events',
      Icons.celebration_rounded,
      DashboardDestination.events,
    ),
    QuickActionData(
      'Calendar',
      Icons.date_range_rounded,
      DashboardDestination.calendar,
    ),
    QuickActionData(
      'Bus Info',
      Icons.directions_bus_rounded,
      DashboardDestination.transport,
    ),
    QuickActionData('More', Icons.grid_view_rounded, DashboardDestination.more),
  ];

  static const List<ClassData> todaysClasses = [
    ClassData(
      period: '01',
      subject: 'Mathematics',
      time: '08:00 AM – 08:45 AM',
      room: 'Room 302',
    ),
    ClassData(
      period: '02',
      subject: 'English Literature',
      time: '08:45 AM – 09:30 AM',
      room: 'Room 204',
    ),
  ];

  static const String classesDate = 'Mon, Nov 16';

  static const String noticeTitle = 'Mid-Term Examination Routine';
  static const String noticeTime = 'Today';
  static const String noticeBody =
      'The routine for the upcoming second terminal examination has been published. '
      'Please review your exam schedule carefully.';
}

@immutable
class QuickActionData {
  const QuickActionData(
    this.label,
    this.icon,
    this.destination, {
    this.hasBadge = false,
  });

  final String label;
  final IconData icon;
  final DashboardDestination destination;
  final bool hasBadge;
}

@immutable
class ClassData {
  const ClassData({
    required this.period,
    required this.subject,
    required this.time,
    required this.room,
  });

  final String period;
  final String subject;
  final String time;
  final String room;
}

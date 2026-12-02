import 'package:flutter/material.dart';

import '../../core/design_system.dart';

/// The complete timetable transcribed from the Routine Stitch reference's
/// `weekRoutineData` object. No values are invented and no backend is faked:
/// these are the exact strings, times, rooms, teachers and progress values
/// supplied by the approved design.
abstract final class RoutineData {
  static const List<String> dayOrder = [
    'mon',
    'tue',
    'wed',
    'thu',
    'fri',
    'sat',
  ];

  static const Map<String, String> dayNames = {
    'mon': 'Monday',
    'tue': 'Tuesday',
    'wed': 'Wednesday',
    'thu': 'Thursday',
    'fri': 'Friday',
    'sat': 'Saturday',
  };

  static const Map<String, String> formattedDates = {
    'mon': 'Nov 16, 2026',
    'tue': 'Nov 17, 2026',
    'wed': 'Nov 18, 2026',
    'thu': 'Nov 19, 2026',
    'fri': 'Nov 20, 2026',
    'sat': 'Nov 21, 2026',
  };

  static const Map<String, int> dateNumbers = {
    'mon': 16,
    'tue': 17,
    'wed': 18,
    'thu': 19,
    'fri': 20,
    'sat': 21,
  };

  /// A fresh, mutable copy for each session so the local "Mark Present"
  /// interaction behaves exactly like the prototype without touching the
  /// immutable reference data.
  static Map<String, List<RoutinePeriod>> createSchedules() => {
    for (final entry in _seed.entries)
      entry.key: List<RoutinePeriod>.from(entry.value),
  };

  static const Map<String, List<RoutinePeriod>> _seed = {
    'mon': [
      RoutinePeriod(
        subject: 'Mathematics',
        type: RoutineSubjectType.math,
        time: '08:00 – 08:45 AM',
        room: 'Room 302',
        teacher: 'Mr. Ramesh Sharma',
        topic: 'Quadratic Equations & Polynomials',
        homework: 'Exercise 4.2 (Q 5-10) due tomorrow',
        progress: '82%',
        status: 'Ongoing',
        iconBackground: StitchColors.rose100At70,
        iconColor: StitchColors.primary,
        periodNum: 'Period 1',
      ),
      RoutinePeriod(
        subject: 'English',
        type: RoutineSubjectType.book,
        time: '08:45 – 09:30 AM',
        room: 'Room 204',
        teacher: 'Ms. Anita Thapa',
        topic: 'Essay Writing & Literature Analysis',
        homework: 'Draft Essay: Environmental Conservation',
        progress: '75%',
        status: 'Upcoming',
        iconBackground: StitchColors.rose100At70,
        iconColor: StitchColors.primary,
        periodNum: 'Period 2',
      ),
      RoutinePeriod.breakPeriod(
        time: '09:30 – 10:00 AM',
        title: 'Tiffin / Morning Break',
      ),
      RoutinePeriod(
        subject: 'Computer Science',
        type: RoutineSubjectType.computer,
        time: '10:00 – 10:45 AM',
        room: 'IT Lab 2',
        teacher: 'Er. Bikash Rai',
        topic: 'Data Structures & Algorithms Basics',
        homework: 'Implement Bubble Sort in Python',
        progress: '90%',
        status: 'Upcoming',
        iconBackground: StitchColors.rose100At70,
        iconColor: StitchColors.primary,
        periodNum: 'Period 3',
      ),
    ],
    'tue': [
      RoutinePeriod(
        subject: 'Science',
        type: RoutineSubjectType.science,
        time: '08:00 – 08:45 AM',
        room: 'Physics Lab',
        teacher: 'Dr. S. K. Pokharel',
        topic: 'Electromagnetism & Faraday Laws',
        homework: 'Lab Worksheet 6 submission',
        progress: '65%',
        status: 'Upcoming',
        iconBackground: Color(0xB3E0E7FF),
        iconColor: Color(0xFF4338CA),
        periodNum: 'Period 1',
      ),
      RoutinePeriod(
        subject: 'Social Studies',
        type: RoutineSubjectType.social,
        time: '08:45 – 09:30 AM',
        room: 'Room 301',
        teacher: 'Mrs. Sunita Acharya',
        topic: 'Our Heritage & Civic Responsibility',
        homework: 'Group Presentation Prep',
        progress: '78%',
        status: 'Upcoming',
        iconBackground: Color(0xCCFEF3C7),
        iconColor: StitchColors.amber700,
        periodNum: 'Period 2',
      ),
      RoutinePeriod.breakPeriod(
        time: '09:30 – 10:00 AM',
        title: 'Tiffin / Morning Break',
      ),
      RoutinePeriod(
        subject: 'Nepali',
        type: RoutineSubjectType.nepali,
        time: '10:00 – 10:45 AM',
        room: 'Room 302',
        teacher: 'Pandit Govinda Bhattarai',
        topic: 'Byakaran & Nibandha Rachana',
        homework: 'Page 88 Prashnawali',
        progress: '88%',
        status: 'Upcoming',
        iconBackground: Color(0xB3F3E8FF),
        iconColor: Color(0xFF6B21A8),
        periodNum: 'Period 3',
      ),
    ],
    'wed': [
      RoutinePeriod(
        subject: 'Mathematics',
        type: RoutineSubjectType.math,
        time: '08:00 – 08:45 AM',
        room: 'Room 302',
        teacher: 'Mr. Ramesh Sharma',
        topic: 'Arithmetic Progression & Series',
        homework: 'Problem Set 5.1 exercise',
        progress: '84%',
        status: 'Upcoming',
        iconBackground: StitchColors.rose100At70,
        iconColor: StitchColors.primary,
        periodNum: 'Period 1',
      ),
      RoutinePeriod(
        subject: 'Chemistry',
        type: RoutineSubjectType.science,
        time: '08:45 – 09:30 AM',
        room: 'Chemistry Lab',
        teacher: 'Mrs. Reena Karki',
        topic: 'Chemical Bonding & Molecular Shapes',
        homework: 'Observation Table validation',
        progress: '70%',
        status: 'Upcoming',
        iconBackground: Color(0xB3CCFBF1),
        iconColor: Color(0xFF0F766E),
        periodNum: 'Period 2',
      ),
      RoutinePeriod.breakPeriod(
        time: '09:30 – 10:00 AM',
        title: 'Snack & Activity Break',
      ),
      RoutinePeriod(
        subject: 'Accountancy & Business',
        type: RoutineSubjectType.book,
        time: '10:00 – 10:45 AM',
        room: 'Room 205',
        teacher: 'Mr. Pradeep Joshi',
        topic: 'Ledger Posting & Trial Balance',
        homework: 'Ledger ledger entry illustration 8',
        progress: '60%',
        status: 'Upcoming',
        iconBackground: Color(0xCCFEF3C7),
        iconColor: Color(0xFF92400E),
        periodNum: 'Period 3',
      ),
    ],
    'thu': [
      RoutinePeriod(
        subject: 'Computer Science',
        type: RoutineSubjectType.computer,
        time: '08:00 – 08:45 AM',
        room: 'IT Lab 1',
        teacher: 'Er. Bikash Rai',
        topic: 'Database Management & SQL Queries',
        homework: 'Write queries for student table',
        progress: '92%',
        status: 'Upcoming',
        iconBackground: Color(0xB3DBEAFE),
        iconColor: Color(0xFF1D4ED8),
        periodNum: 'Period 1',
      ),
      RoutinePeriod(
        subject: 'English Literature',
        type: RoutineSubjectType.book,
        time: '08:45 – 09:30 AM',
        room: 'Room 204',
        teacher: 'Ms. Anita Thapa',
        topic: 'Poem Analysis: The Road Not Taken',
        homework: 'Critical appreciation notes',
        progress: '78%',
        status: 'Upcoming',
        iconBackground: StitchColors.rose100At70,
        iconColor: StitchColors.primary,
        periodNum: 'Period 2',
      ),
      RoutinePeriod.breakPeriod(
        time: '09:30 – 10:00 AM',
        title: 'Tiffin / Morning Break',
      ),
      RoutinePeriod(
        subject: 'Biology',
        type: RoutineSubjectType.science,
        time: '10:00 – 10:45 AM',
        room: 'Bio Lab',
        teacher: 'Dr. Pratima Sharma',
        topic: 'Human Circulatory System',
        homework: 'Draw and label heart structure',
        progress: '80%',
        status: 'Upcoming',
        iconBackground: Color(0xB3D1FAE5),
        iconColor: StitchColors.emerald700,
        periodNum: 'Period 3',
      ),
    ],
    'fri': [
      RoutinePeriod(
        subject: 'General Science',
        type: RoutineSubjectType.science,
        time: '08:00 – 08:45 AM',
        room: 'Physics Lab',
        teacher: 'Dr. S. K. Pokharel',
        topic: 'Optics & Light Reflection laws',
        homework: 'Ray diagram practice sheet',
        progress: '72%',
        status: 'Upcoming',
        iconBackground: Color(0xB3E0E7FF),
        iconColor: Color(0xFF4338CA),
        periodNum: 'Period 1',
      ),
      RoutinePeriod(
        subject: 'Physical Education & Sports',
        type: RoutineSubjectType.social,
        time: '08:45 – 09:30 AM',
        room: 'Playground / Gym',
        teacher: 'Coach Sunil Shrestha',
        topic: 'Basketball Drill & Fitness Test',
        homework: 'Maintain weekly workout log',
        progress: '95%',
        status: 'Upcoming',
        iconBackground: Color(0xCCFFEDD5),
        iconColor: Color(0xFFC2410C),
        periodNum: 'Period 2',
      ),
      RoutinePeriod.breakPeriod(
        time: '09:30 – 10:00 AM',
        title: 'Tiffin / Assembly Break',
      ),
      RoutinePeriod(
        subject: 'Extracurricular & Arts',
        type: RoutineSubjectType.nepali,
        time: '10:00 – 10:45 AM',
        room: 'Auditorium',
        teacher: 'Ms. Dikshya Gurung',
        topic: 'Inter-House Debate & Creative Arts',
        homework: 'Prepare opening statement',
        progress: '85%',
        status: 'Upcoming',
        iconBackground: StitchColors.rose100At70,
        iconColor: StitchColors.primary,
        periodNum: 'Period 3',
      ),
    ],
    'sat': [
      RoutinePeriod(
        subject: 'Weekend Revision Class',
        type: RoutineSubjectType.math,
        time: '09:00 – 10:00 AM',
        room: 'Virtual Room A',
        teacher: 'Mr. Ramesh Sharma',
        topic: 'Board Exam Mock Prep & Doubt Clearing',
        homework: 'Complete Model Set 1',
        progress: '90%',
        status: 'Upcoming',
        iconBackground: StitchColors.rose100At70,
        iconColor: StitchColors.primary,
        periodNum: 'Optional',
      ),
      RoutinePeriod.breakPeriod(
        time: '10:00 AM onwards',
        title: 'Weekend Study & Sports Club',
      ),
    ],
  };
}

enum RoutineSubjectType { math, book, computer, science, social, nepali }

@immutable
class RoutinePeriod {
  const RoutinePeriod({
    required this.subject,
    required this.type,
    required this.time,
    required this.room,
    required this.teacher,
    required this.topic,
    required this.homework,
    required this.progress,
    required this.status,
    required this.iconBackground,
    required this.iconColor,
    required this.periodNum,
  }) : isBreak = false,
       title = '';

  const RoutinePeriod.breakPeriod({required this.time, required this.title})
    : subject = '',
      type = RoutineSubjectType.math,
      room = '',
      teacher = '',
      topic = '',
      homework = '',
      progress = '',
      status = '',
      iconBackground = Colors.transparent,
      iconColor = Colors.transparent,
      periodNum = '',
      isBreak = true;

  final String subject;
  final RoutineSubjectType type;
  final String time;
  final String room;
  final String teacher;
  final String topic;
  final String homework;
  final String progress;
  final String status;
  final Color iconBackground;
  final Color iconColor;
  final String periodNum;
  final bool isBreak;
  final String title;

  int get progressPercent => int.tryParse(progress.replaceAll('%', '')) ?? 0;

  RoutinePeriod markCompleted() => copyWith(status: 'Completed');

  RoutinePeriod copyWith({String? status}) => RoutinePeriod(
    subject: subject,
    type: type,
    time: time,
    room: room,
    teacher: teacher,
    topic: topic,
    homework: homework,
    progress: progress,
    status: status ?? this.status,
    iconBackground: iconBackground,
    iconColor: iconColor,
    periodNum: periodNum,
  );
}

/// Monthly overview strings from the reference's month container.
abstract final class RoutineMonthData {
  static const String title = 'November 2026';
  static const String subtitle = 'Academic Term II • Grade 10 - A';
  static const String badge = 'Routine Matrix';
  static const List<String> weekdayInitials = [
    'S',
    'M',
    'T',
    'W',
    'T',
    'F',
    'S',
  ];
  static const int dayCount = 30;
  static const int selectedDay = 16;

  static const List<(String label, String value, bool emphasize)> summary = [
    ('Regular Classes Scheduled', '22 Days', false),
    ('Term Practical Lab Exams', 'Nov 26 - 28', true),
    ('School Assembly / Sports', 'Every Friday', false),
  ];

  static const String progressEyebrow = 'Current Semester Progress';
  static const String progressTitle = 'Week 11 of 16';
  static const String progressBody =
      '78% syllabus completion across all 7 subjects.';
}

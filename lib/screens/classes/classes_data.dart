import 'package:flutter/material.dart';

import '../../core/design_system.dart';

/// A single enrolled subject, transcribed verbatim from the reference's six
/// `<button>` cards and their `openSubjectModal(...)` payloads.
@immutable
class ClassSubject {
  const ClassSubject({
    required this.name,
    required this.cardTitle,
    required this.code,
    required this.cardSubtitle,
    required this.modalType,
    required this.teacher,
    required this.periodsShort,
    required this.periods,
    required this.progress,
    required this.room,
    required this.topics,
    required this.iconBackground,
    required this.iconForeground,
    this.icon,
    this.glyph,
    this.themePrimaryIcon = false,
  });

  final String name;
  final String cardTitle;
  final String code;
  final String cardSubtitle;
  final String modalType;
  final String teacher;
  final String periodsShort;
  final String periods;
  final String progress;
  final String room;
  final String topics;
  final Color iconBackground;
  final Color iconForeground;
  final IconData? icon;
  final String? glyph;

  /// English uses `text-primary-container` in the reference, so it follows the
  /// active theme instead of a fixed colour literal.
  final bool themePrimaryIcon;
}

/// An avatar row in the "Class Leadership" card.
@immutable
class ClassLeader {
  const ClassLeader({
    required this.initials,
    required this.name,
    required this.role,
    required this.roll,
    required this.background,
    required this.foreground,
  });

  final String initials;
  final String name;
  final String role;
  final String roll;
  final Color background;
  final Color foreground;
}

/// Static prototype repository matching the Classes And Subjects HTML exactly.
abstract final class ClassesData {
  static const double overallProgress = 0.73;
  static const String overallProgressLabel = '73%';
  static const String syllabusStatus = 'On Track';
  static const String syllabusUnits = '32 of 44 curriculum units completed';

  static const String className = 'Class 10';
  static const String section = 'Section A';
  static const String classTeacher = 'Mr. Ramesh Sharma';
  static const String classRoom = 'Room 302';
  static const String studentCount = '38 Students';
  static const String attendance = '94.2%';
  static const String attendanceNote = 'Consistently in Top 5';
  static const String rank = '4th / 38';
  static const String rankNote = 'GPA 3.82 (Last Term)';

  static const List<ClassLeader> leaders = [
    ClassLeader(
      initials: 'AK',
      name: 'Aarav Karki',
      role: 'Class Monitor (Boys)',
      roll: 'Roll #03',
      background: StitchColors.secondaryFixed,
      foreground: StitchColors.onSecondaryFixed,
    ),
    ClassLeader(
      initials: 'SP',
      name: 'Shreya Pokharel',
      role: 'Class Monitor (Girls)',
      roll: 'Roll #12',
      background: StitchColors.calendarTertiaryFixed,
      foreground: StitchColors.calendarOnTertiaryFixedVariant,
    ),
  ];

  static const List<ClassSubject> subjects = [
    ClassSubject(
      name: 'Mathematics',
      cardTitle: 'Mathematics',
      code: 'MTH-101',
      cardSubtitle: 'Theory + Practical',
      modalType: 'Theory (75) + Practical (25)',
      teacher: 'Mr. Ramesh Sharma',
      periodsShort: '8 Periods/wk',
      periods: '8 Periods / week',
      progress: '68%',
      room: 'Room 302 • Morning',
      topics: 'Algebra, Quadratic Equations, Geometry, Trigonometry, Statistics & Sets',
      icon: Icons.square_foot,
      iconBackground: StitchColors.blue50,
      iconForeground: StitchColors.blue700,
    ),
    ClassSubject(
      name: 'English',
      cardTitle: 'English',
      code: 'ENG-102',
      cardSubtitle: 'Theory + Practical',
      modalType: 'Reading, Writing & Literature (75) + Viva (25)',
      teacher: 'Ms. Anita Thapa',
      periodsShort: '6 Periods/wk',
      periods: '6 Periods / week',
      progress: '75%',
      room: 'Room 302 • Midday',
      topics: 'Poems, Short Stories, Critical Essays, Formal Correspondence, Grammar Mechanics',
      icon: Icons.menu_book,
      iconBackground: StitchColors.rose50,
      iconForeground: StitchColors.primary,
      themePrimaryIcon: true,
    ),
    ClassSubject(
      name: 'Science & Tech',
      cardTitle: 'Science',
      code: 'SCI-103',
      cardSubtitle: 'Theory + Practical',
      modalType: 'Theory (75) + Practical Lab (25)',
      teacher: 'Dr. S. K. Pokharel',
      periodsShort: '7 Periods/wk',
      periods: '7 Periods / week',
      progress: '60%',
      room: 'Lab 2 & Room 302',
      topics: 'Force, Energy, Organic Chemistry, Plant Physiology, Genetics, Astronomy',
      icon: Icons.science,
      iconBackground: StitchColors.amber50,
      iconForeground: StitchColors.amber700,
    ),
    ClassSubject(
      name: 'Social Studies',
      cardTitle: 'Social Studies',
      code: 'SOC-104',
      cardSubtitle: 'Theory + Practical',
      modalType: 'Theory (75) + Community Survey (25)',
      teacher: 'Mrs. Sunita Acharya',
      periodsShort: '5 Periods/wk',
      periods: '5 Periods / week',
      progress: '82%',
      room: 'Room 302',
      topics: 'Constitution of Nepal, Modern History, Civic Responsibility, Global Geography',
      icon: Icons.public,
      iconBackground: StitchColors.sky50,
      iconForeground: StitchColors.sky700,
    ),
    ClassSubject(
      name: 'Nepali (नेपाली)',
      cardTitle: 'Nepali',
      code: 'NEP-105',
      cardSubtitle: 'Theory + Practical',
      modalType: 'साहित्य र व्याकरण (७५) + अभिव्यक्ति (२५)',
      teacher: 'Mr. B. K. Shrestha',
      periodsShort: '5 Periods/wk',
      periods: '5 Periods / week',
      progress: '70%',
      room: 'Room 302',
      topics: 'उज्यालो यात्रा (कविता), जय भुँडी, व्याकरण, पत्र लेखन, सङ्क्षिप्त निबन्ध',
      glyph: 'य',
      iconBackground: StitchColors.purple50,
      iconForeground: StitchColors.purple700,
    ),
    ClassSubject(
      name: 'Computer Science',
      cardTitle: 'Computer Science',
      code: 'COM-106',
      cardSubtitle: 'Theory + Practical Lab',
      modalType: 'Theory (50) + Computer Lab (50)',
      teacher: 'Er. Bikash Rai',
      periodsShort: '4 Periods/wk',
      periods: '4 Periods / week',
      progress: '85%',
      room: 'Computer Lab 1',
      topics: 'QBasic & C Programming, Database Fundamentals, HTML/CSS Web Basics, Networking, Cybersecurity',
      icon: Icons.terminal,
      iconBackground: StitchColors.emerald50,
      iconForeground: StitchColors.emerald700,
    ),
  ];
}

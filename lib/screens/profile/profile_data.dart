import 'package:flutter/foundation.dart';

/// The single mutable source of truth behind every Profile sheet. Mirrors the
/// reference `window.studentState`: editing in one sheet updates the showcase
/// card, the personal sheet and the digital ID card together.
@immutable
class StudentProfile {
  const StudentProfile({
    required this.fullName,
    required this.legalName,
    required this.className,
    required this.section,
    required this.rollNo,
    required this.studentId,
    required this.dobBs,
    required this.dobAd,
    required this.address,
    required this.phone,
    required this.fatherName,
    required this.fatherPhone,
    required this.motherName,
    required this.motherPhone,
  });

  final String fullName;
  final String legalName;
  final String className;
  final String section;
  final String rollNo;
  final String studentId;
  final String dobBs;
  final String dobAd;
  final String address;
  final String phone;
  final String fatherName;
  final String fatherPhone;
  final String motherName;
  final String motherPhone;

  String get classSection => '$className • $section';
  String get rollLabel => 'Roll No: $rollNo';
  String get idLabel => 'ID: $studentId';
  String get idCardLine => '$className • $section • Roll $rollNo';
  String get parentPreview =>
      '${fatherName.replaceFirst('Mr. ', '').replaceFirst(' Don', '')} & '
      '${motherName.replaceFirst('Mrs. ', '')} • $fatherPhone';
  String get addressPreview => address.split(',').first;

  StudentProfile copyWith({
    String? fullName,
    String? legalName,
    String? className,
    String? section,
    String? rollNo,
    String? studentId,
    String? dobBs,
    String? dobAd,
    String? address,
    String? phone,
    String? fatherPhone,
    String? motherPhone,
  }) {
    return StudentProfile(
      fullName: fullName ?? this.fullName,
      legalName: legalName ?? this.legalName,
      className: className ?? this.className,
      section: section ?? this.section,
      rollNo: rollNo ?? this.rollNo,
      studentId: studentId ?? this.studentId,
      dobBs: dobBs ?? this.dobBs,
      dobAd: dobAd ?? this.dobAd,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      fatherName: fatherName,
      motherName: motherName,
      fatherPhone: fatherPhone ?? this.fatherPhone,
      motherPhone: motherPhone ?? this.motherPhone,
    );
  }
}

/// Per-term figures used by the Academic Dossier toggle.
@immutable
class TermSnapshot {
  const TermSnapshot({
    required this.label,
    required this.attendance,
    required this.attendanceDays,
    required this.rank,
    required this.gpa,
    required this.badge,
    required this.math,
    required this.science,
    required this.english,
  });

  final String label;
  final String attendance;
  final String attendanceDays;
  final String rank;
  final String gpa;
  final String badge;
  final String math;
  final String science;
  final String english;

  static const current = TermSnapshot(
    label: '2nd Term (Current)',
    attendance: '95.4%',
    attendanceDays: '168 of 176 days',
    rank: '2nd Rank',
    gpa: 'GPA: 3.85 / 4.0',
    badge: 'Distinction',
    math: '94 / 100 (A+)',
    science: '91 / 100 (A+)',
    english: '88 / 100 (A)',
  );

  static const first = TermSnapshot(
    label: '1st Term (Mid-Year)',
    attendance: '93.0%',
    attendanceDays: '80 of 86 days',
    rank: '3rd Rank',
    gpa: 'GPA: 3.82 / 4.0',
    badge: 'First Div',
    math: '90 / 100 (A+)',
    science: '87 / 100 (A)',
    english: '85 / 100 (A)',
  );
}

/// A selectable value/label pair used by the edit form dropdowns.
@immutable
class ProfileOption {
  const ProfileOption(this.value, this.label);

  final String value;
  final String label;

  @override
  String toString() => label;
}

/// Static repository transcribed from the Student Profile Stitch reference.
abstract final class ProfileData {
  static const String assetAvatar = 'assets/images/student_portrait.jpg';
  static const String session = 'Session 2082-83 BS';

  static const StudentProfile initial = StudentProfile(
    fullName: 'Bivek Don',
    legalName: 'Bivek Bahadur Don',
    className: 'Class 10',
    section: 'Section A',
    rollNo: '14',
    studentId: 'GEM-2024-089',
    dobBs: '2066-04-12',
    dobAd: '28 July 2009 AD',
    address: 'Lakeside-6, Pokhara, Gandaki',
    phone: '+977 9801234567',
    fatherName: 'Mr. Surendra Don',
    fatherPhone: '+977 9846011223',
    motherName: 'Mrs. Radhika Don',
    motherPhone: '+977 9846055443',
  );

  /// The reference's "Switch to Sibling / Another Account" demo.
  static const StudentProfile sibling = StudentProfile(
    fullName: 'Aayush Don',
    legalName: 'Aayush Raj Don',
    className: 'Class 9',
    section: 'Section B',
    rollNo: '21',
    studentId: 'GEM-2025-112',
    dobBs: '2066-04-12',
    dobAd: '28 July 2009 AD',
    address: 'Lakeside-6, Pokhara, Gandaki',
    phone: '+977 9801234567',
    fatherName: 'Mr. Surendra Don',
    fatherPhone: '+977 9846011223',
    motherName: 'Mrs. Radhika Don',
    motherPhone: '+977 9846055443',
  );

  static const List<ProfileOption> classes = [
    ProfileOption('Class 9', 'Class 9'),
    ProfileOption('Class 10', 'Class 10'),
    ProfileOption('Class 11 (Sci)', 'Class 11 (Sci)'),
    ProfileOption('Class 12 (Sci)', 'Class 12 (Sci)'),
  ];

  static const List<ProfileOption> sections = [
    ProfileOption('Section A', 'Section A (Lotus)'),
    ProfileOption('Section B', 'Section B (Rose)'),
    ProfileOption('Section C', 'Section C (Marigold)'),
  ];

  static const List<String> avatarPresets = [
    'Formal Uniform',
    'Student Portrait',
    'Smiling Student',
    'Scholar',
  ];

  static const List<(String key, String label)> languages = [
    ('en', 'English'),
    ('ne', 'नेपाली (Nepali)'),
  ];

  static const Map<String, String> nepaliLabels = {
    'title': 'विद्यार्थी प्रोफाइल',
    'home': 'गृहपृष्ठ',
    'account': 'खाता',
    'calendar': 'पात्रो',
    'more': 'थप',
  };

  static const Map<String, String> englishLabels = {
    'title': 'Profile',
    'home': 'Home',
    'account': 'Account',
    'calendar': 'Calendar',
    'more': 'More',
  };
}

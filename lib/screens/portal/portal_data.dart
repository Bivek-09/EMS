import 'package:flutter/material.dart';

/// A campus notice transcribed from the reference's `noticesData` array.
@immutable
class PortalNotice {
  const PortalNotice({
    required this.id,
    required this.title,
    required this.category,
    required this.urgent,
    required this.unread,
    required this.dateAd,
    required this.dateBs,
    required this.issuer,
    required this.preview,
    required this.body,
    this.attachment,
  });

  final int id;
  final String title;
  final String category;
  final bool urgent;
  final bool unread;
  final String dateAd;
  final String dateBs;
  final String issuer;
  final String preview;
  final String body;
  final String? attachment;

  String get badgeLabel => urgent ? 'Urgent' : category;

  bool matches(String filter, String query) {
    if (filter != 'all' &&
        !(filter == 'Urgent' ? urgent : category == filter)) {
      return false;
    }
    if (query.isEmpty) return true;
    return '$title $preview $category'.toLowerCase().contains(query);
  }
}

@immutable
class PortalAlert {
  const PortalAlert({
    required this.title,
    required this.time,
    required this.body,
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final String title;
  final String time;
  final String body;
  final IconData icon;
  final Color background;
  final Color foreground;
}

@immutable
class PortalModule {
  const PortalModule({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onOpenActivities,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool onOpenActivities;
}

/// Static repository for the Student Portal tabs.
abstract final class PortalData {
  static const List<PortalNotice> notices = [
    PortalNotice(
      id: 1,
      title: 'Exam Routine',
      category: 'Academic',
      urgent: true,
      unread: true,
      dateAd: 'Nov 15, 2026',
      dateBs: '2082 Kartik 29',
      issuer: 'Examination Controller',
      preview: 'Mid-term examination routine for Class 10 has been published.',
      body:
          'The Second Terminal Examination for Class 10 (Section A & B) will '
          'commence from Mangsir 09, 2082 (Nov 25, 2026). All students are '
          'required to collect their admit cards from the administration desk '
          'by Friday and clear any pending library or laboratory dues '
          'beforehand. Please arrive at the examination hall 15 minutes prior '
          'to the scheduled time.',
      attachment: 'MidTerm_Routine_2082.pdf',
    ),
    PortalNotice(
      id: 2,
      title: 'School Closed',
      category: 'General',
      urgent: false,
      unread: false,
      dateAd: 'Nov 14, 2026',
      dateBs: '2082 Kartik 28',
      issuer: "Principal's Office",
      preview:
          'School will remain closed on Friday for local festival observance.',
      body:
          'In observance of the local cultural festival, Guras Secondary School '
          'will remain closed on Friday, Nov 15, 2026. Regular classes and '
          'school bus services will resume as usual from Sunday morning.',
    ),
    PortalNotice(
      id: 3,
      title: 'New Library Books',
      category: 'Academic',
      urgent: false,
      unread: false,
      dateAd: 'Nov 12, 2026',
      dateBs: '2082 Kartik 26',
      issuer: 'Central Library',
      preview: 'Over 150 new reference books for Science & Mathematics added to the library.',
      body:
          'We are delighted to announce that over 150 new reference books, past '
          'board question banks, and Olympiad preparation guides for Science '
          'and Mathematics have been added to the Central Library. Students '
          'may issue up to two books using their valid Student ID card.',
      attachment: 'New_Arrivals_Catalog.pdf',
    ),
    PortalNotice(
      id: 4,
      title: 'Sports Day Notice',
      category: 'General',
      urgent: false,
      unread: false,
      dateAd: 'Nov 10, 2026',
      dateBs: '2082 Kartik 24',
      issuer: 'Sports Department',
      preview: 'Inter-house athletics registration closes this Wednesday.',
      body:
          'Registrations for the Annual Inter-House Athletics Meet (100m, 400m '
          'relay, long jump, and football) will close this Wednesday at 3:00 '
          'PM. Interested students from Grade 8 to 10 should submit their names '
          'to their respective House Captains.',
      attachment: 'Sports_Meet_Events_2082.pdf',
    ),
    PortalNotice(
      id: 5,
      title: 'Winter Uniform Transition',
      category: 'General',
      urgent: false,
      unread: false,
      dateAd: 'Nov 08, 2026',
      dateBs: '2082 Kartik 22',
      issuer: 'Discipline Committee',
      preview: 'Students are requested to switch to winter uniform starting Mangsir 1.',
      body:
          'With the onset of cooler mornings, all students are requested to '
          'transition to the complete winter school uniform (crimson blazer, '
          'full-sleeve shirt, and navy trousers/skirt) starting Mangsir 1, 2082.',
    ),
    PortalNotice(
      id: 6,
      title: 'Science Lab Safety Briefing',
      category: 'Academic',
      urgent: false,
      unread: false,
      dateAd: 'Nov 05, 2026',
      dateBs: '2082 Kartik 19',
      issuer: 'Science Faculty',
      preview: 'Mandatory lab orientation for Class 10 Section A students.',
      body:
          'A mandatory Chemistry & Physics laboratory safety briefing will be '
          'held tomorrow during Period 3 in the Main Science Block. All Class '
          '10 Section A students must bring their lab coats and practical '
          'journals.',
      attachment: 'Lab_Safety_Guidelines.pdf',
    ),
  ];

  static const List<(String key, String label)> filters = [
    ('all', 'All'),
    ('Academic', 'Academic'),
    ('General', 'General'),
    ('Urgent', 'Urgent'),
  ];

  static const List<PortalAlert> alerts = [
    PortalAlert(
      title: 'Mid-Term Exam Schedule',
      time: '10m ago',
      body: 'Exam starts next Monday. Please collect your admit card from the admin desk.',
      icon: Icons.campaign_outlined,
      background: Color(0xFFFFF1F2),
      foreground: Color(0xFF7B1123),
    ),
    PortalAlert(
      title: 'Math Homework Assigned',
      time: '2h ago',
      body: 'Exercise 4.2: Quadratic Equations submission deadline is tomorrow 9:00 AM.',
      icon: Icons.menu_book_outlined,
      background: Color(0xFFFFFBEB),
      foreground: Color(0xFFB45309),
    ),
    PortalAlert(
      title: 'Bus Route Update',
      time: 'Yesterday',
      body: 'Bus #4 morning pickup time adjusted by +10 minutes for Route Kalanki.',
      icon: Icons.directions_bus_outlined,
      background: Color(0xFFECFDF5),
      foreground: Color(0xFF047857),
    ),
  ];

  static const List<PortalModule> modules = [
    PortalModule(
      title: 'Digital Library',
      subtitle: 'E-books & journals',
      icon: Icons.library_books_outlined,
      onOpenActivities: false,
    ),
    PortalModule(
      title: 'Sports & Clubs',
      subtitle: 'Activities schedule',
      icon: Icons.sports_soccer_outlined,
      onOpenActivities: true,
    ),
    PortalModule(
      title: 'Teacher Connect',
      subtitle: 'Direct query portal',
      icon: Icons.chat_outlined,
      onOpenActivities: false,
    ),
    PortalModule(
      title: 'Support & FAQ',
      subtitle: 'Student helpdesk',
      icon: Icons.help_outline,
      onOpenActivities: false,
    ),
  ];

  static const String studentName = 'Bivek Don';
  static const String studentRoll = 'Roll No: 14 • Grade 10 - Section A';
  static const String studentId = 'GEM-2024-1009';
  static const String guardian = 'Mr. R. K. Don';
  static const String emergencyContact = '+977 9841234567';
}

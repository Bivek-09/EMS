import 'package:flutter/material.dart';

import '../../core/design_system.dart';

/// Fixed Tailwind colours used by the category/status badges in the Stitch
/// Activities reference. These are deliberately not themeable: the prototype's
/// theme engine only recolours the `--theme-*` custom properties.
@immutable
class ActivityBadgeStyle {
  const ActivityBadgeStyle(this.foreground, this.background);

  final Color foreground;
  final Color background;
}

/// The complete activity catalogue transcribed from the reference's
/// `activitiesData` object and the six `<article>` cards. Every visible string
/// is the exact supplied text — no backend data is invented or substituted.
@immutable
class ActivityItem {
  const ActivityItem({
    required this.id,
    required this.title,
    required this.fullTitle,
    required this.category,
    required this.filterKey,
    required this.cardCategoryLabel,
    required this.cardCategoryStyle,
    required this.status,
    required this.modalStatus,
    required this.statusStyle,
    required this.cardMeta,
    required this.dateNepali,
    required this.dateEnglish,
    required this.timing,
    required this.duration,
    required this.venue,
    required this.venueSub,
    required this.coordinator,
    required this.coordinatorContact,
    required this.coordinatorInitials,
    required this.eligibility,
    required this.eligibilitySub,
    required this.description,
    required this.highlights,
    this.subtitle,
    this.imageAsset,
    this.icon,
    this.iconBackground,
    this.iconForeground,
  });

  final String id;
  final String title;
  final String fullTitle;
  final String category;
  final String filterKey;
  final String cardCategoryLabel;
  final ActivityBadgeStyle cardCategoryStyle;
  final String status;
  final String modalStatus;
  final ActivityBadgeStyle statusStyle;
  final String? subtitle;
  final String cardMeta;
  final String dateNepali;
  final String dateEnglish;
  final String timing;
  final String duration;
  final String venue;
  final String venueSub;
  final String coordinator;
  final String coordinatorContact;
  final String coordinatorInitials;
  final String eligibility;
  final String eligibilitySub;
  final String description;
  final List<String> highlights;
  final String? imageAsset;
  final IconData? icon;
  final Color? iconBackground;
  final Color? iconForeground;

  /// The reference searches these exact fields, in this order.
  String get searchableText => [
    title,
    fullTitle,
    category,
    venue,
    coordinator,
    description,
  ].join(' ').toLowerCase();
}

abstract final class ActivitiesData {
  static const String assetPrefix = 'assets/images/';

  /// Chip counts are transcribed literally. The reference hard-codes 3/3 even
  /// though its own catalogue contains four Academic and two Co-curricular
  /// entries; that inconsistency is preserved rather than "corrected".
  static const List<(String key, String label, int count)> filters = [
    ('all', 'All', 6),
    ('academic', 'Academic', 3),
    ('cocurricular', 'Co-curricular', 3),
  ];

  static const List<ActivityItem> items = [
    ActivityItem(
      id: 'science-exhibition',
      title: 'Science Exhibition',
      fullTitle: 'Science Exhibition 2082',
      category: 'Academic',
      filterKey: 'academic',
      cardCategoryLabel: 'Academic • Hall A',
      cardCategoryStyle: ActivityBadgeStyle(
        StitchColors.primary,
        StitchColors.activitiesPrimaryLight,
      ),
      status: 'Registration Open',
      modalStatus: 'Registration Open',
      statusStyle: ActivityBadgeStyle(
        StitchColors.emerald700,
        StitchColors.emerald50,
      ),
      cardMeta: '45 Projects • 9:30 AM',
      dateNepali: '2082 Kartik 15',
      dateEnglish: 'November 01, 2025',
      timing: '09:30 AM – 03:00 PM',
      duration: '5.5 Hours Session',
      venue: 'Hall A & Senior Lab',
      venueSub: 'Senior Science Wing, Block B',
      coordinator: 'Dr. Ramesh Bhattarai',
      coordinatorContact: 'Head of Science Dept • Ext. 204',
      coordinatorInitials: 'RB',
      eligibility: 'Grades 8 – 10',
      eligibilitySub: 'Teams of 2 to 4 Students',
      description:
          'Our premier annual science showcase encouraging creative exploration '
          'in renewable energy, bio-mechanics, automation, and environmental '
          'conservation with live demonstrations.',
      highlights: [
        'Live judging by faculty members & guest scientists',
        'Top 3 selected teams advance to Regional STEM Expo',
        'Lab workbench materials & safety gears provided',
      ],
      imageAsset: '${assetPrefix}activity_science_exhibition.jpg',
    ),
    ActivityItem(
      id: 'sports-day',
      title: 'Sports Day',
      fullTitle: 'Annual Sports Meet 2082',
      category: 'Co-curricular',
      filterKey: 'cocurricular',
      cardCategoryLabel: 'Inter-House • Main Stadium',
      cardCategoryStyle: ActivityBadgeStyle(
        StitchColors.amber800,
        StitchColors.amber50,
      ),
      status: 'Results Out',
      modalStatus: 'Results Out',
      statusStyle: ActivityBadgeStyle(
        StitchColors.slate600,
        StitchColors.slate100,
      ),
      cardMeta: 'Track & Field • 4 Houses',
      dateNepali: '2082 Kartik 10',
      dateEnglish: 'October 27, 2025',
      timing: '08:00 AM – 04:30 PM',
      duration: 'Full Day Athletic Event',
      venue: 'Main Athletic Stadium',
      venueSub: 'East Campus Sports Ground',
      coordinator: 'Coach Rajesh Shrestha',
      coordinatorContact: 'Sports Director • Ext. 118',
      coordinatorInitials: 'RS',
      eligibility: 'Grades 1 – 12',
      eligibilitySub: 'Red, Blue, Green & Yellow Houses',
      description:
          'Comprehensive inter-house athletic competition encompassing 100m '
          'sprint, relay runs, long jump, shot put, football finals, and house '
          'march-past ceremony.',
      highlights: [
        'Red House crowned overall champion of 2082',
        'New school record set in Senior 4x100m Relay (49.8s)',
        'Trophies and certificates distribution replay available',
      ],
      imageAsset: '${assetPrefix}activity_sports_day.jpg',
    ),
    ActivityItem(
      id: 'cultural-program',
      title: 'Cultural Program',
      fullTitle: 'Grand Cultural Fest 2082',
      category: 'Co-curricular',
      filterKey: 'cocurricular',
      cardCategoryLabel: 'Grand Aud. • Annual Fest',
      cardCategoryStyle: ActivityBadgeStyle(
        StitchColors.rose800,
        StitchColors.rose50,
      ),
      status: 'Highlights',
      modalStatus: 'Highlights Available',
      statusStyle: ActivityBadgeStyle(
        StitchColors.purple700,
        StitchColors.purple50,
      ),
      cardMeta: 'Music, Drama & Dance',
      dateNepali: '2082 Ashwin 25',
      dateEnglish: 'October 11, 2025',
      timing: '10:30 AM – 04:00 PM',
      duration: 'Auditorium Showcase',
      venue: 'Grand Memorial Auditorium',
      venueSub: 'Central Hall, 2nd Floor',
      coordinator: 'Ms. Sunita Pradhan',
      coordinatorContact: 'Cultural Arts Lead • Ext. 302',
      coordinatorInitials: 'SP',
      eligibility: 'All Enrolled Students',
      eligibilitySub: 'Solo & Group Performances',
      description:
          "A vibrant celebratory day exhibiting Nepal's cultural tapestry, ethnic "
          'classical dance, orchestra, choral harmonies, and modern theatrical drama.',
      highlights: [
        'Over 30 distinct ethnic dance forms presented',
        'Musical band acoustic set by high school seniors',
        'Parent-teacher association community gallery',
      ],
      imageAsset: '${assetPrefix}activity_cultural_program.jpg',
    ),
    ActivityItem(
      id: 'debate-competition',
      title: 'Debate Competition',
      fullTitle: 'Inter-School Debate Championship',
      category: 'Academic',
      filterKey: 'academic',
      cardCategoryLabel: 'Inter-School • Library Conf.',
      cardCategoryStyle: ActivityBadgeStyle(
        StitchColors.blue800,
        StitchColors.blue50,
      ),
      status: 'Concluded',
      modalStatus: 'Concluded',
      statusStyle: ActivityBadgeStyle(
        StitchColors.slate500,
        StitchColors.slate100,
      ),
      subtitle: 'Topic: AI in Modern Pedagogy',
      cardMeta: '',
      dateNepali: '2082 Ashwin 18',
      dateEnglish: 'October 04, 2025',
      timing: '11:00 AM – 02:30 PM',
      duration: '3.5 Hours Parliamentary',
      venue: 'Central Library Conference',
      venueSub: 'Knowledge Tower, Room 201',
      coordinator: 'Prof. Anup KC',
      coordinatorContact: 'English & Debate Club • Ext. 109',
      coordinatorInitials: 'AK',
      eligibility: 'Grades 9 – 12',
      eligibilitySub: 'Oxford Style 2-Speaker Teams',
      description:
          "Rigorous debate symposium revolving around 'The Ethics and Boundaries "
          'of Generative AI in Secondary Pedagogical Systems\' between 8 competing schools.',
      highlights: [
        'Guras EMS debaters won the Best Speaker citation',
        'Keynote lecture by visiting educator Dr. Sharma',
        'Resolution papers archived for library reading',
      ],
      imageAsset: '${assetPrefix}activity_debate_competition.jpg',
    ),
    ActivityItem(
      id: 'math-olympiad',
      title: 'Mathematics Olympiad',
      fullTitle: 'Mathematics Olympiad Selection',
      category: 'Academic',
      filterKey: 'academic',
      cardCategoryLabel: 'Academic • Room 304',
      cardCategoryStyle: ActivityBadgeStyle(
        StitchColors.primary,
        StitchColors.activitiesPrimaryLight,
      ),
      status: 'Upcoming Selection',
      modalStatus: 'Upcoming Selection',
      statusStyle: ActivityBadgeStyle(
        StitchColors.amber800,
        StitchColors.amber50,
      ),
      cardMeta: 'Grades 8–12 • 10:00 AM',
      dateNepali: '2082 Mangsir 05',
      dateEnglish: 'November 21, 2025',
      timing: '10:00 AM – 01:00 PM',
      duration: '3 Hours Competitive Exam',
      venue: 'Examination Hall 304',
      venueSub: 'North Academic Wing, 3rd Floor',
      coordinator: 'Mr. Bimal Adhikari',
      coordinatorContact: 'Mathematics Dept. • Ext. 215',
      coordinatorInitials: 'BA',
      eligibility: 'Grades 8 – 12',
      eligibilitySub: 'Individual Participation',
      description:
          'Screening assessment test for identifying top analytical minds to '
          'represent the institution at the National Mathematical Society Olympiad.',
      highlights: [
        'Focus on non-routine algebra, geometry & combinatorics',
        'Mock tests and sample question sets available at library',
        'Selected candidates receive intensive mentorship workshop',
      ],
      icon: Icons.calculate_outlined,
      iconBackground: StitchColors.rose50,
      iconForeground: StitchColors.primary,
    ),
    ActivityItem(
      id: 'robotics-stem',
      title: 'Robotics & STEM Workshop',
      fullTitle: 'Robotics & STEM Workshop',
      category: 'Academic',
      filterKey: 'academic',
      cardCategoryLabel: 'Innovation Lab • Hands-on',
      cardCategoryStyle: ActivityBadgeStyle(
        StitchColors.teal800,
        StitchColors.teal50,
      ),
      status: 'Limited Seats',
      modalStatus: 'Limited Seats',
      statusStyle: ActivityBadgeStyle(
        StitchColors.orange800,
        StitchColors.orange50,
      ),
      cardMeta: 'Arduino & Sensors kit',
      dateNepali: '2082 Mangsir 18',
      dateEnglish: 'December 04, 2025',
      timing: '01:00 PM – 04:30 PM',
      duration: 'Hands-on Practical Lab',
      venue: 'Innovation & Fab Lab',
      venueSub: 'Ground Floor Tech Pavilion',
      coordinator: 'Er. Sandeep Thapa',
      coordinatorContact: 'Lead Robotics Trainer • Ext. 408',
      coordinatorInitials: 'ST',
      eligibility: 'Grades 6 – 10',
      eligibilitySub: 'Individual or Pairs (Cap: 30 Seats)',
      description:
          'Immersive hardware computing boot-camp where students build '
          'autonomous line-following rovers using Arduino Uno microcontrollers '
          'and ultrasonic sensors.',
      highlights: [
        'Complete hardware kit provided during practical session',
        'Take-home micro-controller badge upon project completion',
        'Guided by certified robotics and mechatronics engineers',
      ],
      icon: Icons.computer_outlined,
      iconBackground: StitchColors.sky50,
      iconForeground: StitchColors.sky700,
    ),
  ];
}

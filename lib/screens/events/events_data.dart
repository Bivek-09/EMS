import 'package:flutter/material.dart';

import '../../core/design_system.dart';

/// Colour role set used by an event card and its modal badges.
@immutable
class EventTheme {
  const EventTheme({
    required this.tile,
    required this.foreground,
    required this.border,
    required this.tagBackground,
    required this.tagForeground,
  });

  final Color tile;
  final Color foreground;
  final Color border;
  final Color tagBackground;
  final Color tagForeground;
}

@immutable
class EventSlot {
  const EventSlot(this.time, this.description);

  final String time;
  final String description;
}

/// One entry from the reference's `eventsData` store.
@immutable
class EventItem {
  const EventItem({
    required this.id,
    required this.title,
    required this.category,
    required this.categoryLabel,
    required this.typeLabel,
    required this.nepaliDate,
    required this.date,
    required this.time,
    required this.venue,
    required this.eligibility,
    required this.coordinator,
    required this.coordinatorRole,
    required this.initials,
    required this.email,
    required this.attendees,
    required this.icon,
    required this.theme,
    required this.description,
    required this.itinerary,
  });

  final String id;
  final String title;
  final String category;
  final String categoryLabel;
  final String typeLabel;
  final String nepaliDate;
  final String date;
  final String time;
  final String venue;
  final String eligibility;
  final String coordinator;
  final String coordinatorRole;
  final String initials;
  final String email;
  final int attendees;
  final IconData icon;
  final EventTheme theme;
  final String description;
  final List<EventSlot> itinerary;

  String get searchableText =>
      '$title $venue $typeLabel $categoryLabel'.toLowerCase();
}

/// Static event repository transcribed from the reference dataset.
abstract final class EventsData {
  static const EventTheme _rose = EventTheme(
    tile: StitchColors.rose50,
    foreground: StitchColors.primary,
    border: StitchColors.rose100,
    tagBackground: StitchColors.eventsRoseTagBg,
    tagForeground: StitchColors.rose800,
  );
  static const EventTheme _blue = EventTheme(
    tile: StitchColors.blue50,
    foreground: StitchColors.eventsBlueText,
    border: StitchColors.sky100,
    tagBackground: StitchColors.eventsBlueTagBg,
    tagForeground: StitchColors.eventsBlueTagText,
  );
  static const EventTheme _purple = EventTheme(
    tile: StitchColors.purple50,
    foreground: StitchColors.eventsPurpleText,
    border: Color(0xFFE9D5FF),
    tagBackground: StitchColors.eventsPurpleTagBg,
    tagForeground: StitchColors.eventsPurpleTagText,
  );
  static const EventTheme _amber = EventTheme(
    tile: StitchColors.amber50,
    foreground: StitchColors.eventsAmberText,
    border: Color(0xFFFDE68A),
    tagBackground: StitchColors.eventsAmberTagBg,
    tagForeground: StitchColors.eventsAmberTagText,
  );

  static const String featuredId = 'annual-function';

  static const List<EventItem> items = [
    EventItem(
      id: 'annual-function',
      title: 'Annual Function 2026',
      category: 'cultural',
      categoryLabel: 'Cultural',
      typeLabel: 'All School',
      nepaliDate: '2082 Mangsir 25 (BS)',
      date: 'Dec 10, 2026',
      time: '10:00 AM - 04:30 PM',
      venue: 'Guras Main Auditorium & Grounds',
      eligibility: 'Grades 6 - 12 & Parents',
      coordinator: 'Mrs. Sujata Karki',
      coordinatorRole: 'Head of Cultural Affairs',
      initials: 'SK',
      email: 'culture@gurasems.edu.np',
      attendees: 384,
      icon: Icons.theater_comedy,
      theme: _rose,
      description:
          'Our premier annual showcase celebrating student talent in classical '
          'theater, dance, modern musical recitals, academic honours, and '
          'community awards. Parents and alumni cordially invited.',
      itinerary: [
        EventSlot(
          '10:00 AM',
          'Welcome address & lighting of ceremonial oil lamp',
        ),
        EventSlot(
          '11:15 AM',
          'Classical & folk dance ensemble by Senior House',
        ),
        EventSlot('01:30 PM', 'Annual Excellence Awards & Speech by Principal'),
        EventSlot('03:15 PM', 'Grand theatrical drama & closing chorus'),
      ],
    ),
    EventItem(
      id: 'sports-day',
      title: 'Sports Day Finals',
      category: 'sports',
      categoryLabel: 'Sports',
      typeLabel: 'Inter-House',
      nepaliDate: '2082 Mangsir 05 (BS)',
      date: 'Nov 20, 2026',
      time: '08:30 AM - 03:00 PM',
      venue: 'Guras Arena & Athletic Oval',
      eligibility: 'Selected House Athletes & House Spectators',
      coordinator: 'Coach Binod Shrestha',
      coordinatorRole: 'Sports Director',
      initials: 'BS',
      email: 'sports@gurasems.edu.np',
      attendees: 512,
      icon: Icons.campaign,
      theme: _blue,
      description:
          'Inter-house athletic battle of the 4 Guras Houses (Machhapuchhre, '
          'Everest, Annapurna, and Lhotse). Featuring 100m sprint finals, relay, '
          'high jump, shot put, and tug-of-war finale.',
      itinerary: [
        EventSlot('08:30 AM', 'House March Past & Athlete Torch Oath'),
        EventSlot('09:30 AM', 'Track heats: 100m, 200m & 4x100m Relay'),
        EventSlot('01:00 PM', 'House Tug-of-War championship clash'),
        EventSlot('02:30 PM', 'Shield Trophy presentation & House Anthem'),
      ],
    ),
    EventItem(
      id: 'debate-comp',
      title: 'Debate Competition',
      category: 'academic',
      categoryLabel: 'Academic',
      typeLabel: 'Inter-School',
      nepaliDate: '2082 Mangsir 10 (BS)',
      date: 'Nov 25, 2026',
      time: '11:00 AM - 02:00 PM',
      venue: 'Mini Seminar Auditorium 2',
      eligibility: 'Grades 8 through 12',
      coordinator: 'Dr. Ramesh Adhikari',
      coordinatorRole: 'Head of English Dept.',
      initials: 'RA',
      email: 'debate@gurasems.edu.np',
      attendees: 96,
      icon: Icons.groups,
      theme: _purple,
      description:
          'Oxford-style parliamentary debate regarding "The Ethical Integration '
          'of AI in Secondary Education". Open to registered debate society '
          'members and guest delegations.',
      itinerary: [
        EventSlot(
          '11:00 AM',
          'Motion briefing & draw of government vs opposition',
        ),
        EventSlot('11:30 AM', 'Preliminary debate rounds & cross-examinations'),
        EventSlot(
          '01:00 PM',
          'Grand finale debate & adjudicators deliberation',
        ),
        EventSlot('01:45 PM', 'Best Speaker & Best Rebuttal awards'),
      ],
    ),
    EventItem(
      id: 'science-fair',
      title: 'Science Exhibition',
      category: 'upcoming',
      categoryLabel: 'Exhibition',
      typeLabel: 'STEM Lab',
      nepaliDate: '2082 Mangsir 17 (BS)',
      date: 'Dec 02, 2026',
      time: '09:00 AM - 01:30 PM',
      venue: 'Junior & Senior Lab Displays • Hall A',
      eligibility: 'Open to All Students & Visitors',
      coordinator: 'Er. Sabina Gurung',
      coordinatorRole: 'STEM Lab Coordinator',
      initials: 'SG',
      email: 'stem@gurasems.edu.np',
      attendees: 215,
      icon: Icons.science,
      theme: _amber,
      description:
          'Dynamic interactive models demonstrating sustainable solar power, '
          'clean hydrology, automated robotics, and biology exhibits developed '
          'by young Guras innovators.',
      itinerary: [
        EventSlot('09:00 AM', 'Project showcase open to evaluators & classes'),
        EventSlot(
          '11:00 AM',
          'Live Robotics rover trials & IoT demonstrations',
        ),
        EventSlot('12:30 PM', 'Young Innovator of the Year announcement'),
      ],
    ),
    EventItem(
      id: 'music-fest',
      title: 'Winter Music Fest',
      category: 'cultural',
      categoryLabel: 'Cultural',
      typeLabel: 'Choir & Band',
      nepaliDate: '2082 Poush 03 (BS)',
      date: 'Dec 18, 2026',
      time: '02:00 PM - 05:30 PM',
      venue: 'School Open Amphitheatre',
      eligibility: 'All students, staff & family',
      coordinator: 'Master Anup Rai',
      coordinatorRole: 'Instructor of Music',
      initials: 'AR',
      email: 'music@gurasems.edu.np',
      attendees: 310,
      icon: Icons.music_note,
      theme: _rose,
      description:
          'An inspiring musical evening featuring classical violin melodies, '
          'traditional flute tunes, and modern acoustic ensembles celebrating '
          'the arrival of the winter semester.',
      itinerary: [
        EventSlot(
          '02:00 PM',
          'Acoustic guitar solos & traditional instruments',
        ),
        EventSlot('03:30 PM', 'Senior Choir winter carols and harmonies'),
        EventSlot('04:45 PM', 'High-School Rock Band headline performance'),
      ],
    ),
    EventItem(
      id: 'robotics-challenge',
      title: 'Robotics Championship',
      category: 'academic',
      categoryLabel: 'Academic',
      typeLabel: 'Coding & Bot',
      nepaliDate: '2082 Poush 12 (BS)',
      date: 'Dec 27, 2026',
      time: '10:00 AM - 03:00 PM',
      venue: 'Tech Arena • Computer Lab 3',
      eligibility: 'Grade 7-12 Coder Teams',
      coordinator: 'Er. Nitesh Sharma',
      coordinatorRole: 'Informatics Dept',
      initials: 'NS',
      email: 'robotics@gurasems.edu.np',
      attendees: 84,
      icon: Icons.smart_toy,
      theme: _purple,
      description:
          'Autonomous maze-solving micro-robots and line-following hardware '
          'challenge. Teams contend for the National STEM Qualifiers seed spot.',
      itinerary: [
        EventSlot('10:00 AM', 'Hardware calibration and safety trials'),
        EventSlot('11:15 AM', 'Maze Runner time-trial competitions'),
        EventSlot('02:00 PM', 'Judge evaluations & Trophy ceremony'),
      ],
    ),
    EventItem(
      id: 'basketball-trophy',
      title: 'Winter Hoops League',
      category: 'sports',
      categoryLabel: 'Sports',
      typeLabel: 'Tournament',
      nepaliDate: '2082 Poush 18 (BS)',
      date: 'Jan 02, 2027',
      time: '01:00 PM - 05:00 PM',
      venue: 'Covered Court 1',
      eligibility: 'Senior House Teams',
      coordinator: 'Coach Pradeep Thapa',
      coordinatorRole: 'Basketball Coach',
      initials: 'PT',
      email: 'basketball@gurasems.edu.np',
      attendees: 160,
      icon: Icons.sports_basketball,
      theme: _blue,
      description:
          'Fast-paced annual intra-school 3v3 and 5v5 basketball tournament. '
          'Come cheer for your house team in the ultimate court showdown!',
      itinerary: [
        EventSlot('01:00 PM', 'Girls division semifinals & 3-point shootout'),
        EventSlot('02:30 PM', 'Boys division semifinals'),
        EventSlot('04:00 PM', 'Championship finals and MVP awards'),
      ],
    ),
  ];

  static const List<(String key, String label)> categories = [
    ('all', 'All'),
    ('cultural', 'Cultural'),
    ('sports', 'Sports'),
    ('academic', 'Academic'),
    ('upcoming', 'Exhibition'),
  ];

  static int countFor(String key) => key == 'all'
      ? items.length
      : items.where((event) => event.category == key).length;
}

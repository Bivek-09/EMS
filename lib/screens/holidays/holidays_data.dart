import 'package:flutter/material.dart';

import '../../core/design_system.dart';

/// Colour set of one holiday card. Every role is resolved from the active
/// palette so a theme change recolours the screen without moving any pixels.
@immutable
class HolidayStyle {
  const HolidayStyle({
    required this.tile,
    required this.icon,
    required this.badgeBackground,
    required this.badgeForeground,
    required this.scriptBackground,
    required this.scriptForeground,
  });

  final Color tile;
  final Color icon;
  final Color badgeBackground;
  final Color badgeForeground;
  final Color scriptBackground;
  final Color scriptForeground;
}

/// Visual families used by the eight reference cards.
enum HolidayTone { rose, amber, neutral, winter, colors }

extension HolidayToneStyle on HolidayTone {
  HolidayStyle style(AppPalette palette) {
    final crimson = palette.primary == StitchColors.primary;

    Color tint(Color literal, double strength) => crimson
        ? literal
        : Color.lerp(
            palette.isDark ? palette.surface : Colors.white,
            palette.primary,
            strength,
          )!;

    switch (this) {
      case HolidayTone.rose:
        return HolidayStyle(
          tile: tint(StitchColors.secondaryFixed, 0.14).withValues(alpha: 0.4),
          icon: palette.primary,
          badgeBackground: tint(StitchColors.secondaryFixed, 0.14),
          badgeForeground: crimson
              ? StitchColors.onSecondaryFixed
              : palette.onPrimary,
          scriptBackground: tint(StitchColors.secondaryFixed, 0.14),
          scriptForeground: crimson
              ? StitchColors.onSecondaryFixed
              : palette.onPrimary,
        );
      case HolidayTone.amber:
        return HolidayStyle(
          tile: tint(
            StitchColors.calendarTertiaryFixed,
            0.16,
          ).withValues(alpha: 0.5),
          icon: palette.holidaysAmberInk,
          badgeBackground: tint(StitchColors.calendarTertiaryFixed, 0.16),
          badgeForeground: crimson
              ? StitchColors.calendarOnTertiaryFixedVariant
              : palette.primaryDark,
          scriptBackground: tint(
            StitchColors.calendarTertiaryFixed,
            0.16,
          ).withValues(alpha: 0.4),
          scriptForeground: crimson
              ? StitchColors.calendarOnTertiaryFixedVariant
              : palette.primaryDark,
        );
      case HolidayTone.neutral:
        return HolidayStyle(
          tile: palette.holidaysHigh,
          icon: palette.primary,
          badgeBackground: palette.holidaysChip,
          badgeForeground: palette.holidaysMuted,
          scriptBackground: palette.holidaysChip,
          scriptForeground: palette.holidaysMuted,
        );
      case HolidayTone.winter:
        return HolidayStyle(
          tile: tint(StitchColors.primaryFixed, 0.16).withValues(alpha: 0.4),
          icon: palette.primary,
          badgeBackground: tint(StitchColors.primaryFixed, 0.16),
          badgeForeground: crimson
              ? StitchColors.holidaysOnPrimaryFixedVariant
              : palette.onPrimary,
          scriptBackground: tint(StitchColors.secondaryFixed, 0.14),
          scriptForeground: crimson
              ? StitchColors.onSecondaryFixed
              : palette.onPrimary,
        );
      case HolidayTone.colors:
        return HolidayStyle(
          tile: tint(
            StitchColors.calendarSecondaryContainer,
            0.10,
          ).withValues(alpha: 0.2),
          icon: palette.secondary,
          badgeBackground: tint(StitchColors.secondaryFixed, 0.14),
          badgeForeground: crimson
              ? StitchColors.onSecondaryFixed
              : palette.onPrimary,
          scriptBackground: tint(
            StitchColors.holidaysSecondaryFixedDim,
            0.10,
          ).withValues(alpha: 0.4),
          scriptForeground: crimson
              ? StitchColors.calendarSecondaryContainer
              : palette.primaryDark,
        );
    }
  }
}

/// One `holiday-card` entry from the reference dataset.
@immutable
class HolidayItem {
  const HolidayItem({
    required this.id,
    required this.title,
    required this.nepaliTitle,
    required this.shortNepali,
    required this.adDate,
    required this.bsDate,
    required this.shortBsDate,
    required this.duration,
    required this.pill,
    required this.reopen,
    required this.description,
    required this.category,
    required this.keywords,
    required this.icon,
    required this.tone,
  });

  final String id;
  final String title;
  final String nepaliTitle;
  final String shortNepali;
  final String adDate;
  final String bsDate;
  final String shortBsDate;
  final String duration;
  final String pill;
  final String reopen;
  final String description;
  final String category;
  final String keywords;
  final IconData icon;
  final HolidayTone tone;

  bool matches(String activeCategory, String query) {
    if (activeCategory != 'all' && category != activeCategory) return false;
    if (query.isEmpty) return true;
    final haystack =
        '$title $nepaliTitle $shortNepali $adDate $bsDate $duration $pill '
                '$reopen $description $keywords $category'
            .toLowerCase();
    return haystack.contains(query);
  }
}

/// Static repository transcribed from the Holidays Stitch reference.
abstract final class HolidaysData {
  static const String featuredId = 'tihar';

  static const String session = 'Session 2082–83 BS';
  static const int total = 34;
  static const int upcoming = 12;
  static const String countdown = 'Next Holiday in 8 Days';
  static const String featuredTitle = 'Tihar & Chhath Puja';
  static const String featuredMeta = '2082 Kartik 16 – 20 • 5 Days Break';
  static const String calendarRange = 'B.S. 2082 / A.D. 2026-27';
  static const String quote =
      '"Vacations are meant for learning beyond textbooks and making '
      'cherished memories."';
  static const String quoteAuthor = '— Guras Academic Council';

  /// The hero's View action opens Tihar with a longer note than its list card.
  static const String featuredModalDescription =
      'Festival of lights celebrated with family gatherings, Rangoli, and '
      'Lakshmi Puja. Holiday revision worksheets available in Homework module.';

  static const List<(String key, String label, int count)> filters = [
    ('all', 'All', 14),
    ('festivals', 'Festivals', 8),
    ('vacations', 'Vacations', 4),
    ('public', 'National', 2),
  ];

  static const List<HolidayItem> items = [
    HolidayItem(
      id: 'dashain',
      title: 'Dashain Holiday',
      nepaliTitle: 'बडा दशैं विदा',
      shortNepali: 'बडा दशैं',
      adDate: 'Oct 17 – 20, 2026',
      bsDate: '2082 Kartik 01 – 15 (15 Days)',
      shortBsDate: '2082 Kartik 01 – 15',
      duration: '15 Days',
      pill: 'Major Festival',
      reopen: 'School reopens Monday, Nov 02',
      description:
          'Grand festival celebrating the triumph of good over evil. All '
          'classes, labs, and administration will remain completely closed '
          'during this period.',
      category: 'festivals',
      keywords:
          'dashain holiday bada dashain bsp kartik oct october festival of '
          'good over evil durga tika',
      icon: Icons.temple_hindu_outlined,
      tone: HolidayTone.rose,
    ),
    HolidayItem(
      id: 'tihar',
      title: 'Tihar Holiday',
      nepaliTitle: 'दीपावली तथा छठ पर्व',
      shortNepali: 'दीपावली',
      adDate: 'Nov 1 – 5, 2026',
      bsDate: '2082 Kartik 16 – 20 (5 Days)',
      shortBsDate: '2082 Kartik 16 – 20',
      duration: '5 Days',
      pill: 'Festival of Lights',
      reopen: 'School reopens Sunday, Nov 08',
      description:
          'Joyful festival of lights and brotherhood. Includes Govardhan '
          'Puja, Bhai Tika, and Chhath holiday extensions.',
      category: 'festivals',
      keywords:
          'tihar holiday deepawali deepavali dipawali chhath puja bhai tika '
          'nov november kartik festival of lights',
      icon: Icons.light_mode_outlined,
      tone: HolidayTone.amber,
    ),
    HolidayItem(
      id: 'christmas',
      title: 'Christmas Day',
      nepaliTitle: 'क्रिसमस डे',
      shortNepali: 'क्रिसमस',
      adDate: 'Dec 25, 2026',
      bsDate: '2082 Poush 10 (1 Day)',
      shortBsDate: '2082 Poush 10',
      duration: '1 Day',
      pill: 'Winter Festival',
      reopen: 'School reopens Sunday, Dec 27',
      description:
          'Annual celebration honoring goodwill and community. School '
          'offices are closed.',
      category: 'festivals',
      keywords: 'christmas day xmas dec december poush paush winter festival',
      icon: Icons.park_outlined,
      tone: HolidayTone.neutral,
    ),
    HolidayItem(
      id: 'winter-vacation',
      title: 'Winter Vacation',
      nepaliTitle: 'हिउँदे विदा',
      shortNepali: 'हिउँदे विदा',
      adDate: 'Jan 02 – 16, 2027',
      bsDate: '2082 Poush 18 – Magh 02 (15 Days)',
      shortBsDate: '2082 Poush 18 – Magh 02',
      duration: '15 Days',
      pill: 'Term Vacation',
      reopen: 'School reopens Sunday, Jan 17',
      description:
          'Scheduled mid-session winter recess. Winter holiday project '
          'files must be completed prior to school reopening.',
      category: 'vacations',
      keywords:
          'winter vacation hiunde bida break poush magh jan january recess',
      icon: Icons.ac_unit_outlined,
      tone: HolidayTone.winter,
    ),
    HolidayItem(
      id: 'maghe-sankranti',
      title: 'Maghe Sankranti',
      nepaliTitle: 'माघे सङ्क्रान्ति (मकर संक्रान्ति)',
      shortNepali: 'माघी पर्व',
      adDate: 'Jan 15, 2027',
      bsDate: '2082 Magh 01 (1 Day)',
      shortBsDate: '2082 Magh 01',
      duration: '1 Day',
      pill: 'Cultural Festival',
      reopen: 'Included in Winter Vacation',
      description:
          'First day of Magh, celebration of harvest, warmth, sesame laddu, '
          'and sweet potatoes.',
      category: 'festivals',
      keywords: 'maghe sankranti makar sankranti maghi parva jan january magh harvest',
      icon: Icons.wb_sunny_outlined,
      tone: HolidayTone.amber,
    ),
    HolidayItem(
      id: 'maha-shivaratri',
      title: 'Maha Shivaratri',
      nepaliTitle: 'महाशिवरात्रि',
      shortNepali: 'शिवरात्रि',
      adDate: 'Feb 26, 2027',
      bsDate: '2082 Falgun 14 (1 Day)',
      shortBsDate: '2082 Falgun 14',
      duration: '1 Day',
      pill: 'National Festival',
      reopen: 'School reopens Sunday, Feb 28',
      description:
          'Major Hindu festival celebrated across Nepal. All school branches '
          'closed.',
      category: 'festivals',
      keywords: 'maha shivaratri shiva shivaratri feb february falgun national',
      icon: Icons.temple_hindu_outlined,
      tone: HolidayTone.rose,
    ),
    HolidayItem(
      id: 'holi',
      title: 'Holi Festival',
      nepaliTitle: 'होली (फागु पूर्णिमा)',
      shortNepali: 'फागु पूर्णिमा',
      adDate: 'Mar 17, 2027',
      bsDate: '2082 Chaitra 03 (1 Day)',
      shortBsDate: '2082 Chaitra 03',
      duration: '1 Day',
      pill: 'Color Festival',
      reopen: 'School reopens Thursday, Mar 18',
      description:
          'Festival of colors marking arrival of spring. Students are '
          'advised to play safely with organic colors.',
      category: 'festivals',
      keywords: 'holi festival fagu purnima phagu chaitra mar march colors',
      icon: Icons.palette_outlined,
      tone: HolidayTone.colors,
    ),
    HolidayItem(
      id: 'democracy-day',
      title: 'Democracy Day',
      nepaliTitle: 'राष्ट्रिय प्रजातन्त्र दिवस',
      shortNepali: 'प्रजातन्त्र दिवस',
      adDate: 'Feb 19, 2027',
      bsDate: '2082 Falgun 07 (1 Day)',
      shortBsDate: '2082 Falgun 07',
      duration: '1 Day',
      pill: 'National Holiday',
      reopen: 'School reopens Sunday, Feb 21',
      description:
          'Commemoration of the establishment of democratic governance in '
          'Nepal.',
      category: 'public',
      keywords:
          'national democracy day prajatantra diwas feb february falgun public',
      icon: Icons.flag_outlined,
      tone: HolidayTone.neutral,
    ),
  ];

  static HolidayItem featured() =>
      items.firstWhere((item) => item.id == featuredId);
}

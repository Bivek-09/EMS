import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/core/theme/theme_controller.dart';
import 'package:emsdonbosco/screens/calendar/calendar_screen.dart';
import 'package:emsdonbosco/screens/calendar/widgets/calendar_bottom_nav.dart';
import 'package:emsdonbosco/screens/calendar/widgets/calendar_header.dart';

import 'test_helpers.dart';

const Size _referenceSize = Size(390, 884);

void _noop() {}

Future<ThemeController> pumpCalendar(
  WidgetTester tester, {
  ThemeController? controller,
}) => pumpThemedScreen(
  tester,
  const CalendarScreen(
    onOpenHome: _noop,
    onOpenAccount: _noop,
    onOpenMore: _noop,
  ),
  controller: controller,
  size: _referenceSize,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('renders the Stitch reference shell and selected-date events', (
    tester,
  ) async {
    await pumpCalendar(tester);

    // Header, term strip and month card.
    expect(find.text('School Calendar'), findsOneWidget);
    expect(find.text('Academic Term 2'), findsOneWidget);
    expect(find.text('Academic Year 2082–83 BS'), findsOneWidget);
    expect(find.text('Term Active'), findsOneWidget);
    expect(find.text('November 2026'), findsOneWidget);
    expect(find.text('Kartik / Mangsir 2082 BS'), findsOneWidget);

    for (final day in ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']) {
      expect(find.text(day), findsOneWidget, reason: 'Missing weekday $day');
    }
    for (final label in ['Selected', 'Event', 'Exam', 'Holiday']) {
      expect(find.text(label), findsOneWidget, reason: 'Missing legend $label');
    }

    // Events for 19 Nov and both bento cards.
    expect(find.text("Today's Events"), findsOneWidget);
    expect(find.text('Nov 19'), findsOneWidget);
    expect(find.text('Science Exhibition'), findsOneWidget);
    expect(
      find.text('10:00 AM – 12:00 PM • Auditorium & Lab Corridors'),
      findsOneWidget,
    );
    expect(find.text('Term Highlights'), findsOneWidget);
    expect(find.text('Annual Sports'), findsOneWidget);
    expect(find.text('PTM Meeting'), findsOneWidget);

    // Navigation order from the reference.
    final nav = find.byType(CalendarBottomNav);
    expect(nav, findsOneWidget);
    for (final label in ['Home', 'Account', 'Calendar', 'More']) {
      expect(
        find.descendant(of: nav, matching: find.text(label)),
        findsOneWidget,
      );
    }

    final header = tester.getRect(find.byType(CalendarHeader));
    expect(header.top, 0);
    expect(header.width, 390);
    expect(header.height, 64);
    expect(tester.getRect(nav).bottom, 884);
  });

  testWidgets('day selection, empty state and return shortcut work', (
    tester,
  ) async {
    await pumpCalendar(tester);

    await tester.tap(find.text('10'));
    await tester.pumpAndSettle();
    expect(find.text('Scheduled Events'), findsOneWidget);
    expect(find.text('Nov 10'), findsOneWidget);
    expect(find.text('Sports Day - Heats & Relays'), findsOneWidget);

    // A day with no repository entries renders the warm empty state.
    await tester.tap(find.text('1'));
    await tester.pumpAndSettle();
    expect(find.text('No Events Scheduled'), findsOneWidget);
    expect(find.text('Science Exhibition'), findsNothing);

    await tester.tap(find.text('Return to Nov 19'));
    await tester.pumpAndSettle();
    expect(find.text("Today's Events"), findsOneWidget);
    expect(find.text('Science Exhibition'), findsOneWidget);
  });

  testWidgets('month navigation updates the labels', (tester) async {
    await pumpCalendar(tester);

    await tester.tap(find.byTooltip('Next month'));
    await tester.pumpAndSettle();
    expect(find.text('December 2026'), findsOneWidget);
    expect(find.text('Bikram Sambat 2082 Academic'), findsOneWidget);
    expect(find.text('No Events Scheduled'), findsOneWidget);

    await tester.tap(find.byTooltip('Previous month'));
    await tester.pumpAndSettle();
    expect(find.text('November 2026'), findsOneWidget);
    expect(find.text('Kartik / Mangsir 2082 BS'), findsOneWidget);
  });

  testWidgets('event detail sheet exposes all reference data and actions', (
    tester,
  ) async {
    await pumpCalendar(tester);

    await tester.tap(find.text('Science Exhibition'));
    await tester.pumpAndSettle();

    expect(find.text('FLAGSHIP EVENT'), findsOneWidget);
    expect(find.text('Time & Duration'), findsOneWidget);
    expect(find.text('10:00 AM – 12:00 PM'), findsOneWidget);
    expect(find.text('Venue Location'), findsOneWidget);
    expect(find.text('Auditorium & Lab Corridors'), findsOneWidget);
    expect(find.text('Faculty Coordinator'), findsOneWidget);
    expect(find.text('Prof. A. Shakya & Student Innovators'), findsOneWidget);
    expect(find.text('Description & Guidelines'), findsOneWidget);
    expect(find.text('Set Reminder'), findsOneWidget);

    await tester.tap(find.text('Set Reminder'));
    await tester.pumpAndSettle();
    expect(find.text('Reminder Set'), findsOneWidget);
    // Flush the transient toast timer so the test tree can be disposed.
    await tester.pump(const Duration(seconds: 3));

    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Description & Guidelines'), findsNothing);
  });

  testWidgets('view all sheet lists every event and opens its detail', (
    tester,
  ) async {
    await pumpCalendar(tester);

    await tester.tap(find.text('View All'));
    await tester.pumpAndSettle();
    expect(find.text('November 2026 Schedule'), findsOneWidget);
    expect(
      find.text('All scheduled exams, celebrations & activities'),
      findsOneWidget,
    );
    expect(find.text('Sports Day - Heats & Relays'), findsOneWidget);
    expect(find.text('Parent-Teacher Meeting (PTM)'), findsOneWidget);

    await tester.tap(find.text('Parent-Teacher Meeting (PTM)'));
    await tester.pumpAndSettle();
    expect(find.text('November 2026 Schedule'), findsNothing);
    expect(find.text('Faculty Coordinator'), findsOneWidget);
    expect(find.text('Class Teachers - Grades 1 to 10'), findsOneWidget);
  });

  testWidgets('theme recolours without changing geometry', (tester) async {
    final controller = await ThemeController.create();
    await pumpCalendar(tester, controller: controller);

    final headerBefore = tester.getRect(find.byType(CalendarHeader));
    final cardBefore = tester.getRect(find.text('Science Exhibition'));

    await controller.setPreset('navy');
    await tester.pumpAndSettle();

    final headerAfter = tester.getRect(find.byType(CalendarHeader));
    final cardAfter = tester.getRect(find.text('Science Exhibition'));
    expect(headerAfter, headerBefore);
    expect(cardAfter, cardBefore);

    final headerContainer = tester.widget<Container>(
      find
          .ancestor(
            of: find.text('School Calendar'),
            matching: find.byType(Container),
          )
          .last,
    );
    expect(
      (headerContainer.decoration as BoxDecoration).color,
      const Color(0xFF1E3A8A),
    );
  });

  testWidgets('renders a 390x884 golden image of the Calendar screen', (
    tester,
  ) async {
    await pumpCalendar(tester);
    await expectLater(
      find.byType(CalendarScreen),
      matchesGoldenFile('goldens/calendar_390x884.png'),
    );
  });
}

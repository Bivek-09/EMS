import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/core/theme/theme_controller.dart';
import 'package:emsdonbosco/screens/routine/routine_screen.dart';
import 'package:emsdonbosco/screens/routine/widgets/routine_bottom_nav.dart';
import 'package:emsdonbosco/screens/routine/widgets/routine_header.dart';

import 'test_helpers.dart';

void _noop() {}

Future<ThemeController> pumpRoutine(
  WidgetTester tester, {
  ThemeController? controller,
}) => pumpThemedScreen(
  tester,
  const RoutineScreen(
    onOpenHome: _noop,
    onOpenAccount: _noop,
    onOpenMore: _noop,
  ),
  controller: controller,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('renders the Routine reference shell and Monday schedule', (
    tester,
  ) async {
    await pumpRoutine(tester);

    // Simulated status bar, header and navigation.
    expect(find.text('9:41'), findsOneWidget);
    expect(find.text('Routine'), findsWidgets);
    expect(find.byType(RoutineHeader), findsOneWidget);

    // Filter controls and weekday horizon.
    expect(find.text('This Week'), findsOneWidget);
    expect(find.text('This Month'), findsOneWidget);
    for (final key in ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT']) {
      expect(find.text(key), findsOneWidget, reason: 'Missing day: $key');
    }

    // Primary + next-day preview from the reference script.
    expect(find.text('Monday'), findsOneWidget);
    expect(find.text('Nov 16, 2026'), findsOneWidget);
    expect(find.text('Mathematics'), findsOneWidget);
    expect(find.text('08:00 – 08:45 AM • Room 302'), findsOneWidget);
    expect(find.text('Mr. Ramesh Sharma'), findsWidgets);
    expect(find.textContaining('Tiffin / Morning Break'), findsNWidgets(2));
    expect(find.text('Tuesday'), findsOneWidget);

    // Header and bottom bar geometry from the HTML paddings.
    final header = tester.getRect(find.byType(RoutineHeader));
    expect(header.top, 0);
    expect(header.width, 390);
    expect(header.height, 86); // 8 + 24 + 10 + 32 + 12

    final nav = tester.getRect(find.byType(RoutineBottomNav));
    expect(nav.bottom, 844);
    expect(nav.height, 61); // 8 + 44 + 8 + 1px top border
  });

  testWidgets('weekday selection and week/month switch work', (tester) async {
    await pumpRoutine(tester);

    await tester.tap(find.text('TUE'));
    await tester.pumpAndSettle();
    expect(find.text('Tuesday'), findsOneWidget);
    expect(find.text('Science'), findsOneWidget);
    expect(find.text('Viewing schedule for Tuesday'), findsOneWidget);

    await tester.tap(find.text('This Month'));
    await tester.pumpAndSettle();
    expect(find.text('November 2026'), findsOneWidget);
    expect(find.text('Routine Matrix'), findsOneWidget);
    expect(find.text('22 Days'), findsOneWidget);
    expect(find.text('Week 11 of 16'), findsOneWidget);
    expect(find.text('TUE'), findsNothing);

    // A selectable week date returns to the matching weekday.
    await tester.tap(find.text('18'));
    await tester.pumpAndSettle();
    expect(find.text('Wednesday'), findsOneWidget);
    expect(find.text('2026'), findsNothing);

    await tester.tap(find.text('This Month'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('5'));
    await tester.pumpAndSettle();
    expect(
      find.text('Selected Nov 5, 2026: Regular academic day'),
      findsOneWidget,
    );
  });

  testWidgets('period detail sheet exposes all reference actions', (
    tester,
  ) async {
    await pumpRoutine(tester);

    await tester.tap(find.text('Mathematics'));
    await tester.pumpAndSettle();

    expect(find.text('Quadratic Equations & Polynomials'), findsOneWidget);
    expect(find.text('Exercise 4.2 (Q 5-10) due tomorrow'), findsOneWidget);
    expect(find.text('82%'), findsOneWidget);
    expect(find.text('Ongoing'), findsWidgets);
    expect(find.text('Worksheet'), findsOneWidget);
    expect(find.text('Lesson Notes'), findsOneWidget);
    expect(find.text('Mark Present (08:00 AM)'), findsOneWidget);

    await tester.tap(find.text('Contact'));
    await tester.pumpAndSettle();
    expect(find.text('Connecting to Mr. Ramesh Sharma...'), findsOneWidget);

    await tester.tap(find.text('Mark Present (08:00 AM)'));
    await tester.pumpAndSettle();
    expect(find.text('Mark Present (08:00 AM)'), findsNothing);
    expect(find.text('Finished'), findsOneWidget);
    expect(find.text('Attendance verified for Mathematics!'), findsOneWidget);
  });

  testWidgets('calendar shortcut jumps to the chosen day', (tester) async {
    await pumpRoutine(tester);

    await tester.tap(find.byIcon(Icons.calendar_today_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Jump to Date'), findsOneWidget);

    await tester.tap(find.text('FRI').last);
    await tester.pumpAndSettle();
    expect(find.text('Jump to Date'), findsNothing);
    expect(find.text('Friday'), findsOneWidget);
    expect(find.text('General Science'), findsOneWidget);
  });

  testWidgets('theme changes colours without changing layout', (tester) async {
    final controller = await ThemeController.create();
    await pumpRoutine(tester, controller: controller);

    final headerBefore = tester.getRect(find.byType(RoutineHeader));
    final cardBefore = tester.getRect(find.text('Mathematics'));

    await controller.setPreset('navy');
    await tester.pumpAndSettle();

    final headerAfter = tester.getRect(find.byType(RoutineHeader));
    final cardAfter = tester.getRect(find.text('Mathematics'));
    expect(headerAfter, headerBefore);
    expect(cardAfter, cardBefore);

    final headerContainer = tester.widget<Container>(
      find
          .ancestor(of: find.text('9:41'), matching: find.byType(Container))
          .last,
    );
    final decoration = headerContainer.decoration as BoxDecoration;
    expect(decoration.color, const Color(0xFF1E3A8A));
  });

  testWidgets('renders a 390x844 golden image of the Routine screen', (
    tester,
  ) async {
    await pumpRoutine(tester);
    await expectLater(
      find.byType(RoutineScreen),
      matchesGoldenFile('goldens/routine_390x844.png'),
    );
  });
}

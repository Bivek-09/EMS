import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/screens/home/home_data.dart';
import 'package:emsdonbosco/screens/home/home_screen.dart';

import 'test_helpers.dart';

void main() {
  Future<void> pumpDashboard(
    WidgetTester tester,
    ValueChanged<DashboardDestination> onDestination,
  ) =>
      pumpThemedScreen(
        tester,
        Scaffold(
          body: HomeScreen(
            onOpenProfile: () {},
            onOpenAlerts: () {},
            onOpenDestination: onDestination,
          ),
        ),
      );

  testWidgets('every quick-action icon opens a real destination', (tester) async {
    final destinations = <DashboardDestination>[];
    await pumpDashboard(tester, destinations.add);

    for (final action in HomeData.quickActions) {
      final finder = find.text(action.label);
      await tester.scrollUntilVisible(
        finder,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(finder);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(finder);
      await tester.pump(const Duration(milliseconds: 100));

      expect(destinations.last, action.destination, reason: action.label);
    }

    expect(destinations, HomeData.quickActions.map((a) => a.destination).toList());
  });

  testWidgets('quick actions do not open the old mock sheets', (tester) async {
    await pumpDashboard(tester, (_) {});

    final routine = find.text('Routine');
    await tester.scrollUntilVisible(
      routine,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(routine);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(routine);
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Weekly Class Routine'), findsNothing);
    expect(find.text('Download Timetable PDF'), findsNothing);
  });
}

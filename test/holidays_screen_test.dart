import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/screens/holidays/holidays_screen.dart';

import 'test_helpers.dart';

void main() {
  Future<void> pumpHolidays(WidgetTester tester) => pumpThemedScreen(
    tester,
    HolidaysScreen(
      onBack: () {},
      onHomeTap: () {},
      onCalendarTap: () {},
      onAccountTap: () {},
      onMoreTap: () {},
    ),
  );

  testWidgets('renders the reference academic calendar content', (
    tester,
  ) async {
    await pumpHolidays(tester);

    expect(find.text('Holidays'), findsOneWidget);
    expect(find.text('Session 2082–83 BS'), findsOneWidget);
    expect(find.text('Next Holiday in 8 Days'), findsOneWidget);
    expect(find.text('Tihar & Chhath Puja'), findsOneWidget);
    expect(find.text('Official School Calendar'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('14'), findsOneWidget);
    expect(find.text('Vacations'), findsOneWidget);
    expect(find.text('Dashain Holiday'), findsOneWidget);
    expect(find.text('Winter Vacation'), findsOneWidget);
    expect(find.text('Democracy Day'), findsOneWidget);
  });

  testWidgets('filters categories and opens the reference detail sheet', (
    tester,
  ) async {
    await pumpHolidays(tester);

    await tester.tap(find.text('Vacations'));
    await tester.pumpAndSettle();
    expect(find.text('Winter Vacation'), findsOneWidget);
    expect(find.text('Dashain Holiday'), findsNothing);

    await tester.tap(find.text('Winter Vacation'));
    await tester.pumpAndSettle();
    expect(find.text('Gregorian (A.D.)'), findsOneWidget);
    expect(find.text('Bikram Sambat (B.S.)'), findsOneWidget);
    expect(find.text('Administrative Note'), findsOneWidget);
    expect(find.text('Add to Calendar'), findsOneWidget);
    expect(
      find.text('Campus Offices, Transport & Academic Classes Suspended'),
      findsOneWidget,
    );
  });

  testWidgets('adds a holiday to the calendar and downloads the circular', (
    tester,
  ) async {
    await pumpHolidays(tester);

    await tester.tap(find.text('Dashain Holiday'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to Calendar'));
    await tester.pumpAndSettle();
    expect(find.text('Synced!'), findsOneWidget);
    expect(
      find.text('Holiday event saved to student device calendar.'),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.file_download));
    await tester.pumpAndSettle();
    expect(
      find.text('Downloading official school holiday circular PDF...'),
      findsOneWidget,
    );
  });

  testWidgets('searches holidays, shows the empty state and resets', (
    tester,
  ) async {
    await pumpHolidays(tester);

    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'fagu');
    await tester.pumpAndSettle();
    expect(find.text('Holi Festival'), findsOneWidget);
    expect(find.text('Dashain Holiday'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No holidays found'), findsOneWidget);

    await tester.tap(find.text('Reset Search'));
    await tester.pumpAndSettle();
    expect(find.text('Dashain Holiday'), findsOneWidget);
  });

  testWidgets('opens the filter sheet from the tune button', (tester) async {
    await pumpHolidays(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    expect(find.text('Filter Calendar'), findsOneWidget);

    await tester.tap(find.text('National (2)'));
    await tester.pumpAndSettle();
    expect(find.text('Democracy Day'), findsOneWidget);
    expect(find.text('Dashain Holiday'), findsNothing);
  });
}

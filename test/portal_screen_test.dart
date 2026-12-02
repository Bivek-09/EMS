import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/screens/portal/portal_screen.dart';

import 'test_helpers.dart';

void main() {
  Future<void> pumpPortal(WidgetTester tester) => pumpThemedScreen(
    tester,
    PortalScreen(onBack: () {}, onOpenActivities: () {}),
  );

  testWidgets('renders the reference campus notices home', (tester) async {
    await pumpPortal(tester);

    expect(find.text('Guras EMS'), findsOneWidget);
    expect(find.text('Campus Notices'), findsOneWidget);
    expect(find.text('6 announcements • 1 unread'), findsOneWidget);
    expect(find.text('All (6)'), findsOneWidget);
    expect(find.text('Urgent (1)'), findsOneWidget);
    expect(find.text('Exam Routine'), findsOneWidget);
    expect(find.text('Winter Uniform Transition'), findsOneWidget);
  });

  testWidgets('searches, shows the empty state and resets', (tester) async {
    await pumpPortal(tester);

    await tester.tap(find.byIcon(Icons.search).first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();

    expect(find.text('No matching notices'), findsOneWidget);
    await tester.tap(find.text('Show All Notices'));
    await tester.pumpAndSettle();
    expect(find.text('Exam Routine'), findsOneWidget);
  });

  testWidgets('opens a notice, downloads its attachment and acknowledges', (
    tester,
  ) async {
    await pumpPortal(tester);

    await tester.tap(find.text('Exam Routine'));
    await tester.pumpAndSettle();
    expect(find.text('MidTerm_Routine_2082.pdf'), findsOneWidget);
    expect(find.text('Acknowledge & Close'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.download));
    await tester.pumpAndSettle();
    expect(
      find.text('Downloading MidTerm_Routine_2082.pdf...'),
      findsOneWidget,
    );

    await tester.tap(find.text('Acknowledge & Close'));
    await tester.pumpAndSettle();
    expect(find.text('6 announcements • 0 unread'), findsOneWidget);
  });

  testWidgets('switches the four portal tabs', (tester) async {
    await pumpPortal(tester);

    await tester.tap(find.text('Alerts'));
    await tester.pumpAndSettle();
    expect(find.text('Notifications & Alerts'), findsOneWidget);
    expect(find.text('Mid-Term Exam Schedule'), findsOneWidget);

    await tester.tap(find.text('Account'));
    await tester.pumpAndSettle();
    expect(find.text('Bivek Don'), findsOneWidget);
    expect(find.text('Student Information'), findsOneWidget);

    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();
    expect(find.text('All Modules & Settings'), findsOneWidget);
    expect(find.text('Digital Library'), findsOneWidget);
  });
}

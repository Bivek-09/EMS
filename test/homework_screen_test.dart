import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/core/widgets/floating_toast.dart';
import 'package:emsdonbosco/screens/homework/homework_screen.dart';
import 'package:emsdonbosco/screens/homework/widgets/homework_bottom_nav.dart';

import 'test_helpers.dart';

/// Coverage for the Homework & Classwork Stitch reference: exact content,
/// mode/day/filter state, the submission modal and local status mutation.
void main() {
  Future<void> pumpHomework(WidgetTester tester) => pumpThemedScreen(
    tester,
    HomeworkScreen(
      onOpenHome: () {},
      onOpenRoutine: () {},
      onOpenNotices: () {},
      onOpenMore: () {},
    ),
  );

  Finder horizontalFilters() => find.byWidgetPredicate(
    (widget) =>
        widget is Scrollable && widget.axisDirection == AxisDirection.right,
  );

  testWidgets('renders the reference header, week strip, filters and cards', (
    tester,
  ) async {
    await pumpHomework(tester);

    expect(find.text('Homework & Classwork'), findsOneWidget);
    expect(
      find.text('Class 10 • Section A (Bivek Don)'),
      findsOneWidget,
    );
    expect(find.text('Homework (3)'), findsOneWidget);
    expect(find.text('Classwork (2)'), findsOneWidget);
    expect(find.text('Thursday, Nov 19, 2026'), findsOneWidget);

    expect(find.text('All (3)'), findsOneWidget);
    expect(find.text('Pending (2)'), findsOneWidget);
    expect(find.text('Submitted (0)'), findsOneWidget);
    expect(find.text('Evaluated (1)'), findsOneWidget);

    expect(
      find.text('Heights & Distances (Exercise 8.2)'),
      findsOneWidget,
    );
    expect(
      find.text('Refraction through Prisms Lab Sheet'),
      findsOneWidget,
    );
    expect(find.text('Nepal Map Work: Mineral Resources'), findsOneWidget);

    for (final label in ['Home', 'Homework', 'Routine', 'Notices', 'More']) {
      expect(
        find.descendant(
          of: find.byType(HomeworkBottomNav),
          matching: find.text(label),
        ),
        findsOneWidget,
        reason: label,
      );
    }
  });

  testWidgets('mode switcher shows the classwork board', (tester) async {
    await pumpHomework(tester);

    await tester.tap(find.text('Classwork (2)'));
    await tester.pumpAndSettle();

    expect(find.text('Classwork Board'), findsOneWidget);
    expect(
      find.text('Derivation of Trigonometric Ratios (30° & 60°)'),
      findsOneWidget,
    );
    expect(
      find.text('Periodic Table Trends & Ionization Energy'),
      findsOneWidget,
    );
    expect(find.text('All (3)'), findsNothing);

    await tester.tap(find.text('Homework (3)'));
    await tester.pumpAndSettle();
    expect(
      find.text('Heights & Distances (Exercise 8.2)'),
      findsOneWidget,
    );
  });

  testWidgets('status pills filter the selected day assignments', (
    tester,
  ) async {
    await pumpHomework(tester);

    await tester.tap(find.text('Pending (2)'));
    await tester.pumpAndSettle();
    expect(
      find.text('Heights & Distances (Exercise 8.2)'),
      findsOneWidget,
    );
    expect(
      find.text('Refraction through Prisms Lab Sheet'),
      findsOneWidget,
    );
    expect(find.text('Nepal Map Work: Mineral Resources'), findsNothing);

    await tester.scrollUntilVisible(
      find.text('Evaluated (1)'),
      100,
      scrollable: horizontalFilters(),
    );
    await tester.tap(find.text('Evaluated (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Nepal Map Work: Mineral Resources'), findsOneWidget);
    expect(
      find.text('Heights & Distances (Exercise 8.2)'),
      findsNothing,
    );
  });

  testWidgets('date strip switches days and updates live counts', (
    tester,
  ) async {
    await pumpHomework(tester);

    await tester.tap(find.text('15'));
    await tester.pumpAndSettle();

    expect(find.text('Sunday, Nov 15, 2026'), findsOneWidget);
    expect(find.text('Homework (2)'), findsOneWidget);
    expect(find.text('Classwork (1)'), findsOneWidget);
    expect(
      find.text('Arithmetic Progression - Unit Practice'),
      findsOneWidget,
    );

    await tester.tap(find.text('19'));
    await tester.pumpAndSettle();
    expect(find.text('Thursday, Nov 19, 2026'), findsOneWidget);
    expect(find.text('Homework (3)'), findsOneWidget);
  });

  testWidgets('submission sheet turns in homework and updates status locally', (
    tester,
  ) async {
    addTearDown(FloatingToast.dismiss);
    await pumpHomework(tester);

    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Submit Homework'), findsOneWidget);
    expect(find.text('Teacher Instructions'), findsOneWidget);
    expect(find.text('Reference Attachments'), findsOneWidget);
    expect(find.text('Scan Pages'), findsOneWidget);
    expect(find.text('Choose File'), findsOneWidget);
    expect(find.text('Turn In Homework'), findsOneWidget);

    await tester.tap(find.text('Turn In Homework'));
    await tester.pumpAndSettle();

    expect(find.text('Submit Homework'), findsNothing);
    expect(find.text('Homework submitted!'), findsOneWidget);
    expect(find.text('Pending (1)'), findsOneWidget);
    expect(find.text('Submitted (1)'), findsOneWidget);
    expect(find.text('Review File'), findsOneWidget);

    FloatingToast.dismiss();
  });
}

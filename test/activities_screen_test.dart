import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:emsdonbosco/core/theme/theme_controller.dart';
import 'package:emsdonbosco/screens/activities/activities_screen.dart';
import 'package:emsdonbosco/screens/activities/widgets/activities_bottom_nav.dart';
import 'package:emsdonbosco/screens/activities/widgets/activities_filter_chips.dart';
import 'package:emsdonbosco/screens/activities/widgets/activities_header.dart';
import 'package:emsdonbosco/screens/shell/app_bottom_nav.dart';
import 'package:emsdonbosco/main.dart';

import 'test_helpers.dart';

/// Geometry and golden coverage for the Activities Stitch reference, whose
/// canvas is 390 x 884. Routine is the launch screen; Activities is reached
/// through Routine's More tab -> legacy shell -> "Sports & Clubs" module.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpActivities(WidgetTester tester) async {
    await loadDesignFonts();
    tester.view.physicalSize = const Size(390, 884);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({});
    final controller = await ThemeController.create();
    await tester.pumpWidget(GurasApp(controller: controller));
    await tester.pumpAndSettle();
    if (find.byType(ActivitiesScreen).evaluate().isEmpty) {
      await tester.tap(
        find.descendant(
          of: find.byType(AppBottomNav),
          matching: find.text('More'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sports & Clubs'));
      await tester.pumpAndSettle();
    }
  }

  testWidgets('Activities header, filter bar and nav match Stitch geometry', (
    tester,
  ) async {
    await pumpActivities(tester);

    final header = tester.getRect(find.byType(ActivitiesHeader));
    expect(header.top, 0);
    expect(header.width, 390);
    // 20px empty status area + 60px action row (py-3.5 with a 32px child).
    expect(header.height, 80);

    final filters = tester.getRect(find.byType(ActivitiesFilterChips));
    expect(filters.top, header.bottom);
    expect(filters.width, 390);
    // 14px top + chip + 10px bottom + 1px border.
    expect(filters.height, 55);

    final nav = tester.getRect(find.byType(ActivitiesBottomNav));
    expect(nav.bottom, 884);
    expect(nav.width, 390);
    // 8 + 24 icon + 2 + 12 label + 8 + home indicator (4 + 8) + 1px border.
    expect(nav.height, 67);
  });

  testWidgets('all six cards fit the 390x884 reference canvas', (tester) async {
    await pumpActivities(tester);

    for (final title in [
      'Science Exhibition',
      'Sports Day',
      'Cultural Program',
      'Debate Competition',
      'Mathematics Olympiad',
      'Robotics & STEM Workshop',
    ]) {
      expect(find.text(title), findsOneWidget, reason: 'Missing card: $title');
    }

    // Cards use 16px horizontal margins from the reference px-4 body padding.
    final firstCard = tester.getRect(find.text('Science Exhibition'));
    expect(firstCard.left, greaterThanOrEqualTo(16));
    expect(firstCard.right, lessThanOrEqualTo(374));
  });

  testWidgets('theme changes recolour without changing Activities geometry', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final controller = await ThemeController.create();
    await loadDesignFonts();
    tester.view.physicalSize = const Size(390, 884);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(GurasApp(controller: controller));
    await tester.pumpAndSettle();
    if (find.byType(ActivitiesScreen).evaluate().isEmpty) {
      await tester.tap(
        find.descendant(
          of: find.byType(AppBottomNav),
          matching: find.text('More'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sports & Clubs'));
      await tester.pumpAndSettle();
    }

    final headerBefore = tester.getRect(find.byType(ActivitiesHeader));
    final cardBefore = tester.getRect(find.text('Science Exhibition'));

    await controller.setPreset('navy');
    await tester.pumpAndSettle();

    final headerAfter = tester.getRect(find.byType(ActivitiesHeader));
    final cardAfter = tester.getRect(find.text('Science Exhibition'));
    expect(headerAfter, headerBefore);
    expect(cardAfter, cardBefore);
  });

  testWidgets('renders a 390x884 golden image of the Activities screen', (
    tester,
  ) async {
    await pumpActivities(tester);
    await expectLater(
      find.byType(ActivitiesScreen),
      matchesGoldenFile('goldens/activities_390x884.png'),
    );
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:emsdonbosco/core/theme/theme_controller.dart';
import 'package:emsdonbosco/main.dart';
import 'package:emsdonbosco/screens/activities/activities_screen.dart';
import 'package:emsdonbosco/screens/home/home_screen.dart';
import 'package:emsdonbosco/screens/shell/app_bottom_nav.dart';
import 'package:emsdonbosco/screens/shell/app_shell.dart';

import 'test_helpers.dart';

Future<GurasApp> _buildApp(
  WidgetTester tester, {
  ThemeController? controller,
}) async {
  await loadDesignFonts();
  tester.view.physicalSize = const Size(390, 1211);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  controller ??= await ThemeController.create();
  return GurasApp(controller: controller);
}

/// Routine is the launch screen; Activities is reached via More -> Sports & Clubs.
/// The guard also keeps this helper valid if Activities is the root.
Future<void> _pumpActivities(
  WidgetTester tester, {
  ThemeController? controller,
}) async {
  await tester.pumpWidget(await _buildApp(tester, controller: controller));
  await tester.pumpAndSettle();
  if (find.text('Activities').evaluate().isEmpty) {
    final more = find.text('More');
    await tester.scrollUntilVisible(
      more,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(more);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sports & Clubs'));
    await tester.pumpAndSettle();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Activities first screen renders the Stitch reference content', (
    tester,
  ) async {
    await _pumpActivities(tester);

    // Header + filter bar.
    expect(find.text('Activities'), findsNWidgets(2)); // app bar + active tab
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Academic'), findsOneWidget);
    expect(find.text('Co-curricular'), findsOneWidget);
    expect(find.text('6'), findsOneWidget);
    expect(find.text('3'), findsNWidgets(2));

    // All six activity cards.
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
    expect(find.text('2082 Kartik 15'), findsOneWidget);
    expect(find.text('Topic: AI in Modern Pedagogy'), findsOneWidget);
    expect(find.text('Grades 8–12 • 10:00 AM'), findsOneWidget);

    // Bottom navigation.
    for (final label in ['Home', 'Account', 'Activities', 'More']) {
      expect(find.text(label), findsWidgets, reason: 'Missing tab: $label');
    }
  });

  testWidgets('category chips filter the card list', (tester) async {
    await _pumpActivities(tester);

    await tester.tap(find.text('Co-curricular'));
    await tester.pumpAndSettle();

    expect(find.text('Sports Day'), findsOneWidget);
    expect(find.text('Cultural Program'), findsOneWidget);
    expect(find.text('Science Exhibition'), findsNothing);
    expect(find.text('Mathematics Olympiad'), findsNothing);

    await tester.tap(find.text('Academic'));
    await tester.pumpAndSettle();
    expect(find.text('Science Exhibition'), findsOneWidget);
    expect(find.text('Sports Day'), findsNothing);

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.text('Science Exhibition'), findsOneWidget);
    expect(find.text('Sports Day'), findsOneWidget);
  });

  testWidgets('inline search filters, shows empty state and resets', (
    tester,
  ) async {
    await _pumpActivities(tester);

    await tester.tap(find.byTooltip('Search activities'));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Robotics');
    await tester.pumpAndSettle();
    expect(find.text('Robotics & STEM Workshop'), findsOneWidget);
    expect(find.text('Science Exhibition'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzzz');
    await tester.pumpAndSettle();
    expect(find.text('No activities found'), findsOneWidget);

    await tester.tap(find.text('Reset Filters'));
    await tester.pumpAndSettle();
    expect(find.text('No activities found'), findsNothing);
    expect(find.text('Science Exhibition'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.byType(TextField), findsNothing); // reset closes search

    // Explicit search toggle also closes the inline field.
    await tester.tap(find.byTooltip('Search activities'));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsOneWidget);
    await tester.tap(find.byTooltip('Close search'));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('activity sheet shows exact detail data and all actions work', (
    tester,
  ) async {
    await _pumpActivities(tester);

    await tester.tap(find.text('Science Exhibition'));
    await tester.pumpAndSettle();

    expect(find.text('Science Exhibition 2082'), findsOneWidget);
    expect(find.text('2082 Kartik 15'), findsNWidgets(2)); // card + sheet
    expect(find.text('November 01, 2025'), findsOneWidget);
    expect(find.text('09:30 AM – 03:00 PM'), findsOneWidget);
    expect(find.text('Hall A & Senior Lab'), findsOneWidget);
    expect(find.text('Dr. Ramesh Bhattarai'), findsOneWidget);
    expect(find.text('Grades 8 – 10'), findsOneWidget);
    expect(
      find.text('Live judging by faculty members & guest scientists'),
      findsOneWidget,
    );

    await tester.tap(find.text('Register for Event'));
    await tester.pumpAndSettle();
    expect(find.text('Registered ✓'), findsOneWidget);

    await tester.tap(find.text('Add to Calendar'));
    await tester.pumpAndSettle();
    expect(find.text('Added to Calendar ✓'), findsOneWidget);

    await tester.tap(find.byTooltip('Share Activity'));
    await tester.pumpAndSettle();
    expect(find.text('Event details link copied!'), findsOneWidget);

    await tester.tap(find.byTooltip('Call coordinator'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Contact Dr. Ramesh Bhattarai'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.text('Science Exhibition 2082'), findsNothing);
  });

  testWidgets('bottom navigation returns to the correct shell tab', (
    tester,
  ) async {
    await _pumpActivities(tester);

    // Home pops the child screen and lands on the real dashboard.
    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Keep Going!'), findsOneWidget);
    expect(find.byType(ActivitiesScreen), findsNothing);
    expect(find.byType(AppShell), findsOneWidget);

    // Account is a real tab, never a new stacked shell.
    await tester.tap(
      find.descendant(of: find.byType(AppBottomNav), matching: find.text('Account')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Student Information'), findsOneWidget);
    expect(find.byType(AppShell), findsOneWidget);

    // Profile is the new 4th tab.
    await tester.tap(
      find.descendant(of: find.byType(AppBottomNav), matching: find.text('Profile')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Guras EMS v2.4.1'), findsOneWidget);
    expect(find.byType(AppShell), findsOneWidget);
  });

  testWidgets('theme presets recolor the app without changing layout', (
    tester,
  ) async {
    final controller = await ThemeController.create();
    await _pumpActivities(tester, controller: controller);

    final before = tester
        .widget<MaterialApp>(find.byType(MaterialApp))
        .theme!
        .colorScheme
        .primary;
    expect(before, const Color(0xFF7B1123));

    await controller.setPreset('navy');
    await tester.pumpAndSettle();

    final after = tester
        .widget<MaterialApp>(find.byType(MaterialApp))
        .theme!
        .colorScheme
        .primary;
    expect(after, const Color(0xFF1E3A8A));

    // Content and geometry are unchanged.
    expect(find.text('Science Exhibition'), findsOneWidget);
    expect(find.text('Co-curricular'), findsOneWidget);
    expect(find.text('Activities'), findsNWidgets(2));
  });

  testWidgets('theme choice is persisted locally', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final controller = await ThemeController.create();
    await controller.setPreset('emerald');
    await controller.setMode(AppBrightnessMode.dark);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(ThemeController.storageKey), 'emerald');
    expect(prefs.getString(ThemeController.modeKey), 'dark');

    final restored = await ThemeController.create();
    expect(restored.settings.presetKey, 'emerald');
    expect(restored.settings.mode, AppBrightnessMode.dark);
  });
}

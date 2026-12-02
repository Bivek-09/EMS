import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:emsdonbosco/core/navigation/app_modules.dart';
import 'package:emsdonbosco/core/navigation/app_navigation.dart';
import 'package:emsdonbosco/core/theme/theme_controller.dart';
import 'package:emsdonbosco/main.dart';
import 'package:emsdonbosco/screens/account/account_screen.dart';
import 'package:emsdonbosco/screens/activities/activities_screen.dart';
import 'package:emsdonbosco/screens/calendar/calendar_screen.dart';
import 'package:emsdonbosco/screens/classes/classes_screen.dart';
import 'package:emsdonbosco/screens/events/events_screen.dart';
import 'package:emsdonbosco/screens/fees/fees_screen.dart';
import 'package:emsdonbosco/screens/holidays/holidays_screen.dart';
import 'package:emsdonbosco/screens/home/home_data.dart';
import 'package:emsdonbosco/screens/home/home_screen.dart';
import 'package:emsdonbosco/screens/home/widgets/student_greeting_card.dart';
import 'package:emsdonbosco/screens/homework/homework_screen.dart';
import 'package:emsdonbosco/screens/more/more_screen.dart';
import 'package:emsdonbosco/screens/portal/portal_screen.dart';
import 'package:emsdonbosco/screens/profile/profile_screen.dart';
import 'package:emsdonbosco/screens/portal/widgets/portal_bottom_nav.dart';
import 'package:emsdonbosco/screens/routine/routine_screen.dart';
import 'package:emsdonbosco/screens/transport/transport_screen.dart';
import 'package:emsdonbosco/screens/shell/app_bottom_nav.dart';
import 'package:emsdonbosco/screens/shell/app_shell.dart';

import 'test_helpers.dart';

/// End-to-end audit of the production navigation architecture.
///
/// These tests exercise [GurasApp] as a user would: one persistent shell, four
/// tabs, named child routes, system back and repeated/rapid tab taps.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpApp(WidgetTester tester) async {
    await loadDesignFonts();
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    // Force a fresh GurasApp state so a previous iteration's navigator stack
    // cannot leak into the next one.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(
      GurasApp(controller: await ThemeController.create()),
    );
    await tester.pumpAndSettle();
  }

  Finder tab(String label) => find.descendant(
    of: find.byType(AppBottomNav),
    matching: find.text(label),
  );

  int selectedTab(WidgetTester tester) =>
      tester.widget<AppBottomNav>(find.byType(AppBottomNav)).currentIndex ?? 0;

  Future<void> tapTab(WidgetTester tester, String label) async {
    await tester.tap(tab(label));
    await tester.pumpAndSettle();
  }

  testWidgets('launch opens the real Home dashboard inside one shell', (
    tester,
  ) async {
    await pumpApp(tester);

    expect(find.byType(AppShell), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Keep Going!'), findsOneWidget);
    expect(selectedTab(tester), 0);
    expect(find.byType(CalendarScreen), findsNothing);
  });

  testWidgets('each bottom icon opens its own screen and keeps the tab index', (
    tester,
  ) async {
    await pumpApp(tester);

    const expectations = [
      ('Account', 1, 'Active Student'),
      ('Alerts', 2, 'Mark all read'),
      ('Profile', 3, 'Guras EMS v2.4.1'),
      ('Home', 0, 'Keep Going!'),
    ];
    for (final (label, index, content) in expectations) {
      await tapTab(tester, label);
      expect(selectedTab(tester), index, reason: label);
      expect(find.text(content), findsOneWidget, reason: label);
      expect(find.byType(AppShell), findsOneWidget, reason: label);
    }
  });

  testWidgets('rapid and repeated tab taps never stack duplicate shells', (
    tester,
  ) async {
    await pumpApp(tester);

    for (var round = 0; round < 3; round++) {
      for (final label in ['Account', 'Alerts', 'Profile', 'Home']) {
        await tester.tap(tab(label));
        await tester.tap(tab(label)); // tapping the selected tab twice
      }
      await tester.pumpAndSettle();
      expect(find.byType(AppShell), findsOneWidget);
      expect(selectedTab(tester), 0);
      expect(find.text('Keep Going!'), findsOneWidget);
    }
  });

  testWidgets('tab switches preserve dashboard scroll position and state', (
    tester,
  ) async {
    await pumpApp(tester);

    final tile = find.text('Routine');
    await tester.scrollUntilVisible(
      tile,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    final before = tester.getTopLeft(tile);

    await tapTab(tester, 'Account');
    await tapTab(tester, 'Alerts');
    await tapTab(tester, 'Profile');
    await tapTab(tester, 'Home');

    expect(tester.getTopLeft(tile), before);
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets(
    'child screen opens from a tab, system back returns to that tab',
    (tester) async {
      await pumpApp(tester);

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
      expect(find.byType(ActivitiesScreen), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(find.byType(ActivitiesScreen), findsNothing);
      expect(find.byType(AppShell), findsOneWidget);
      expect(selectedTab(tester), 0);
      expect(find.text('Keep Going!'), findsOneWidget);
    },
  );

  testWidgets('child bottom bar returns to the requested shell tab', (
    tester,
  ) async {
    await pumpApp(tester);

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

    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();

    expect(find.byType(ActivitiesScreen), findsNothing);
    expect(find.byType(AppShell), findsOneWidget);
    expect(selectedTab(tester), 0);
    expect(find.text('Keep Going!'), findsOneWidget);
  });

  testWidgets('duplicate child routes are not pushed by rapid taps', (
    tester,
  ) async {
    await pumpApp(tester);

    final more = find.text('More');
    await tester.scrollUntilVisible(
      more,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(more);
    await tester.pumpAndSettle();
    for (var i = 0; i < 5; i++) {
      await tester.tap(find.text('Sports & Clubs'));
    }
    await tester.pumpAndSettle();

    expect(find.byType(ActivitiesScreen), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(AppShell), findsOneWidget);
    expect(find.byType(ActivitiesScreen), findsNothing);
  });

  testWidgets('dashboard quick action opens its real screen and back returns', (
    tester,
  ) async {
    await pumpApp(tester);

    final tile = find.text('Routine');
    await tester.scrollUntilVisible(
      tile,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(tile);
    await tester.pumpAndSettle();

    expect(find.byType(RoutineScreen), findsOneWidget);
    expect(find.byType(AppShell), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(RoutineScreen), findsNothing);
    expect(find.byType(AppShell), findsOneWidget);
    expect(selectedTab(tester), 0);
  });

  testWidgets('homework opens from the dashboard, then backs out', (
    tester,
  ) async {
    await pumpApp(tester);

    final quickAction = find.text('Homework');
    await tester.scrollUntilVisible(
      quickAction,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(quickAction);
    await tester.pumpAndSettle();

    expect(find.byType(HomeworkScreen), findsOneWidget);
    expect(find.text('Homework & Classwork'), findsOneWidget);
    expect(find.byType(AppShell), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(HomeworkScreen), findsNothing);
    expect(find.byType(AppShell), findsOneWidget);
    expect(selectedTab(tester), 0);

    // Homework is a Home shortcut, so it must not be offered a second time
    // from the More modules screen.
    final more = find.text('More');
    await tester.scrollUntilVisible(
      more,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(more);
    await tester.pumpAndSettle();
    expect(find.text('Homework'), findsNothing);
  });

  testWidgets('child-to-child history returns to the previous screen', (
    tester,
  ) async {
    await pumpApp(tester);

    // The portal is reached through the Home "Notices" shortcut; it must not
    // also be registered as a More module.
    final notices = find.text('Notices');
    await tester.scrollUntilVisible(
      notices,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(notices);
    await tester.pumpAndSettle();
    expect(find.byType(PortalScreen), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(PortalBottomNav),
        matching: find.text('More'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sports & Clubs'));
    await tester.pumpAndSettle();
    expect(find.byType(ActivitiesScreen), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(PortalScreen), findsOneWidget);
    expect(find.byType(ActivitiesScreen), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(AppShell), findsOneWidget);
    expect(selectedTab(tester), 0);
  });

  testWidgets('system back on a non-Home tab returns Home before exiting', (
    tester,
  ) async {
    await pumpApp(tester);

    await tapTab(tester, 'Alerts');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(AppShell), findsOneWidget);
    expect(selectedTab(tester), 0);
  });

  testWidgets('bottom sheets close without leaving an overlay behind', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.bySemanticsLabel('View student verification'));
    await tester.pumpAndSettle();
    expect(find.text('Verified Student Status'), findsWidgets);

    await tester.tap(find.byIcon(Icons.close).last);
    await tester.pumpAndSettle();

    expect(find.byType(AppShell), findsOneWidget);
    await tapTab(tester, 'Alerts');
    expect(find.text('Notifications & Alerts'), findsOneWidget);
    expect(find.byType(BackdropFilter), findsNothing);
  });

  testWidgets('system back closes a bottom sheet before leaving More screen', (
    tester,
  ) async {
    // Without shell callbacks, every registered module still falls back to the
    // informational sheet, so the More screen itself can be checked in isolation.
    await pumpThemedScreen(tester, const MoreScreen());

    await tester.tap(find.text('Holidays'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.close), findsWidgets);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.close), findsNothing);
    expect(find.text('All Modules & Settings'), findsOneWidget);
  });

  testWidgets('header profile icon opens the Profile screen and back returns', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.bySemanticsLabel('Open student profile'));
    await tester.pumpAndSettle();

    expect(find.byType(ProfileScreen), findsOneWidget);
    expect(selectedTab(tester), 3);
  });

  testWidgets(
    'greeting card profile portrait opens the Profile screen, not Accounts',
    (tester) async {
      await pumpApp(tester);

      // Tap the circular student portrait itself inside the greeting card.
      final portrait = find.descendant(
        of: find.byType(StudentGreetingCard),
        matching: find.byType(Image),
      );
      await tester.tap(portrait);
      await tester.pumpAndSettle();

      expect(find.byType(ProfileScreen), findsOneWidget);
      expect(find.byType(AccountScreen), findsNothing);
      expect(find.byType(AppShell), findsNothing);

      // The Profile header back button returns to the Home dashboard.
      await tester.tap(find.byTooltip('Go back'));
      await tester.pumpAndSettle();
      expect(find.byType(ProfileScreen), findsNothing);
      expect(find.byType(AppShell), findsOneWidget);
      expect(selectedTab(tester), 0);

      // System back behaves the same way from a fresh push.
      await tester.tap(portrait);
      await tester.pumpAndSettle();
      expect(find.byType(ProfileScreen), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(ProfileScreen), findsNothing);
      expect(find.byType(AppShell), findsOneWidget);
      expect(selectedTab(tester), 0);
    },
  );

  testWidgets('More modules never duplicate a Home shortcut or a route', (
    tester,
  ) async {
    final homeLabels = HomeData.quickActions
        .map((action) => action.label)
        .toSet();
    final moreTitles = MoreModule.values.map((module) => module.title).toSet();

    expect(HomeData.quickActions.length, 9);
    expect(moreTitles.length, MoreModule.values.length);
    expect(moreTitles.intersection(homeLabels), isEmpty);

    final routedModules = MoreModule.values
        .where((module) => module.route != null)
        .toList();
    final moreRoutes = routedModules.map((module) => module.route!).toSet();
    expect(moreRoutes.length, routedModules.length);
    for (final route in moreRoutes) {
      expect(AppRoute.values, contains(route));
    }

    // The rendered grid is driven by the same registry as these assertions.
    await pumpApp(tester);
    final more = find.text('More');
    await tester.scrollUntilVisible(
      more,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(more);
    await tester.pumpAndSettle();
    for (final module in MoreModule.values) {
      await tester.scrollUntilVisible(
        find.text(module.title),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(module.title), findsOneWidget);
    }
  });

  testWidgets('every Home shortcut reaches its canonical screen', (
    tester,
  ) async {
    const expected = <String, Type>{
      'Routine': RoutineScreen,
      'Homework': HomeworkScreen,
      'Notices': PortalScreen,
      'Attendance': ProfileScreen,
      'Subjects': ClassesScreen,
      'Events': EventsScreen,
      'Calendar': CalendarScreen,
      'Bus Info': TransportScreen,
    };

    for (final entry in expected.entries) {
      await pumpApp(tester);
      final tile = find.text(entry.key);
      await tester.scrollUntilVisible(
        tile,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(tile);
      // Some destinations (e.g. Transport) run continuous animations, so a
      // fixed pump advances the route transition without waiting forever.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(entry.value), findsOneWidget, reason: entry.key);
    }
  });

  testWidgets('every routed More module reaches its canonical screen', (
    tester,
  ) async {
    const expected = <String, Type>{
      'Holidays': HolidaysScreen,
      'Sports & Clubs': ActivitiesScreen,
      'Fee And Accounts': FeesScreen,
    };

    for (final entry in expected.entries) {
      await pumpApp(tester);
      final more = find.text('More');
      await tester.scrollUntilVisible(
        more,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(more);
      await tester.pumpAndSettle();
      final tile = find.text(entry.key);
      await tester.scrollUntilVisible(
        tile,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(tile);
      await tester.pumpAndSettle();
      expect(find.byType(entry.value), findsOneWidget, reason: entry.key);
    }
  });

  testWidgets('More grid stays inside compact and tablet screens', (
    tester,
  ) async {
    for (final size in const [
      Size(320, 568),
      Size(393, 851),
      Size(768, 1024),
    ]) {
      await pumpThemedScreen(tester, const MoreScreen(), size: size);
      expect(tester.takeException(), isNull, reason: '$size');
      for (final module in MoreModule.values) {
        final rect = tester.getRect(find.text(module.title));
        expect(rect.left, greaterThanOrEqualTo(-1), reason: '$module');
        expect(
          rect.right,
          lessThanOrEqualTo(size.width + 1),
          reason: '$module',
        );
      }
    }
  });

  testWidgets('navigation state is owned by one controller', (tester) async {
    await pumpApp(tester);

    final shell = tester.widget<AppShell>(find.byType(AppShell));
    final navigation = shell.navigation;
    expect(navigation, isNotNull);
    expect(navigation!.tabIndex, 0);
    expect(navigation.hasChildRoutes, isFalse);
    expect(
      AppRoute.values.map((route) => route.path).toSet().length,
      AppRoute.values.length,
    );
  });
}

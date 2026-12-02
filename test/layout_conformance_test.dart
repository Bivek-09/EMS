import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:emsdonbosco/core/theme/theme_controller.dart';
import 'package:emsdonbosco/screens/home/home_screen.dart';
import 'package:emsdonbosco/screens/home/widgets/student_greeting_card.dart';
import 'package:emsdonbosco/screens/shell/app_bottom_nav.dart';
import 'package:emsdonbosco/screens/shell/app_header.dart';
import 'package:emsdonbosco/screens/shell/app_shell.dart';
import 'package:emsdonbosco/main.dart';

import 'test_helpers.dart';

/// Verifies the rendered geometry against the literal values in the Stitch
/// HTML/CSS. These assertions are the automated counterpart of a screenshot
/// diff: they catch changed padding, header height, grid metrics and spacing.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpAtDesignSize(WidgetTester tester) async {
    await loadDesignFonts();
    tester.view.physicalSize = const Size(390, 1211);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({});
    final controller = await ThemeController.create();
    await tester.pumpWidget(GurasApp(controller: controller));
    await tester.pumpAndSettle();
    // Routine is the launch screen. Its Home tab opens the legacy shell.
    // The loop also works if the Activities screen is currently the root.
    while (find.byType(AppShell).evaluate().isEmpty) {
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
    }
  }

  testWidgets('header and bottom bar match Stitch dimensions', (tester) async {
    await pumpAtDesignSize(tester);

    final header = tester.getRect(find.byType(AppHeader));
    expect(header.top, 0);
    expect(header.width, 390);
    expect(header.height, 100, reason: 'h-11 (44) + h-14 (56)');

    final nav = tester.getRect(find.byType(AppBottomNav));
    expect(nav.bottom, 1211);
    expect(nav.height, 64, reason: 'h-16');
  });

  testWidgets('home content starts at pt-[114px] and keeps px-4 margins', (
    tester,
  ) async {
    await pumpAtDesignSize(tester);

    final greeting = tester.getRect(find.byType(HomeScreen));
    expect(greeting.top, 100);

    // The ListView's 14px top padding places the first section at y = 114.
    final firstSection = tester.getRect(find.byType(StudentGreetingCard));
    expect(firstSection.top, 114, reason: 'pt-[114px]');
    expect(firstSection.left, 16, reason: 'px-4');
    expect(firstSection.right, 374, reason: 'px-4');

    final bottom = tester.getRect(find.byType(HomeScreen));
    expect(bottom.bottom, 1147, reason: 'body ends above the 64px tab bar');
  });

  testWidgets('quick actions render a 3-column grid with 10px gaps', (
    tester,
  ) async {
    await pumpAtDesignSize(tester);

    final routine = tester.getRect(find.text('Routine'));
    final homework = tester.getRect(find.text('Homework'));
    final notices = tester.getRect(find.text('Notices'));
    final attendance = tester.getRect(find.text('Attendance'));

    // Row 1 has three tiles; Attendance starts the second row.
    expect(routine.top, homework.top);
    expect(homework.top, notices.top);
    expect(attendance.top, greaterThan(routine.top));

    // Same column, and adjacent columns are (tile width + 10px gap) apart.
    expect(attendance.center.dx, closeTo(routine.center.dx, 1));
    expect(homework.center.dx - routine.center.dx, closeTo(112.67 + 10, 1));
  });

  testWidgets('renders a 390x1211 golden image of the first screen', (
    tester,
  ) async {
    await pumpAtDesignSize(tester);
    await expectLater(
      find.byType(AppShell),
      matchesGoldenFile('goldens/home_390x1211.png'),
    );
  });
}

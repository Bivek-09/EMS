import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/screens/classes/widgets/classes_bottom_nav.dart';
import 'package:emsdonbosco/screens/fees/fees_data.dart';
import 'package:emsdonbosco/screens/fees/widgets/fees_bottom_nav.dart';
import 'package:emsdonbosco/screens/holidays/widgets/holidays_bottom_nav.dart';
import 'package:emsdonbosco/screens/homework/widgets/homework_bottom_nav.dart';
import 'package:emsdonbosco/screens/portal/portal_screen.dart';
import 'package:emsdonbosco/screens/portal/widgets/portal_bottom_nav.dart';
import 'package:emsdonbosco/screens/profile/widgets/profile_bottom_nav.dart';
import 'package:emsdonbosco/screens/shell/app_shell.dart';
import 'package:emsdonbosco/screens/transport/widgets/transport_bottom_nav.dart';

import 'test_helpers.dart';

/// Regression guard for the blurred-content bug.
///
/// A [BackdropFilter] blurs everything painted behind it. Without a [ClipRect]
/// ancestor in a bottom bar, the blur layer covers the whole screen backdrop:
/// the bar stays clear while the tab views behind it are washed out. The
/// filter must therefore be clipped to the bar, and repeated tab changes must
/// never leave a modal/blur state behind.
void main() {
  testWidgets('legacy shell: every tab stays sharp and interactive', (
    tester,
  ) async {
    await pumpThemedScreen(tester, const AppShell());

    final expectations = [
      (label: 'Home', text: 'Keep Going!'),
      (label: 'Account', text: FeesData.studentName),
      (label: 'Alerts', text: 'Mark all read'),
      (label: 'Profile', text: 'Guras EMS v2.4.1'),
    ];

    // Two full cycles: a stale overlay would survive the first switch only to
    // blur the second one.
    for (var round = 0; round < 2; round++) {
      for (final expected in expectations) {
        await tester.tap(find.text(expected.label).last);
        await tester.pumpAndSettle();
        expect(
          find.text(expected.text),
          findsOneWidget,
          reason: 'round $round / ${expected.label}',
        );
      }
    }
  });

  testWidgets('student portal: every tab stays sharp and interactive', (
    tester,
  ) async {
    await pumpThemedScreen(
      tester,
      const PortalScreen(onBack: _noop, onOpenActivities: _noop),
    );

    const expectations = [
      (label: 'Home', text: 'Campus Notices'),
      (label: 'Account', text: 'Bivek Don'),
      (label: 'Alerts', text: 'Mark all read'),
      (label: 'More', text: 'All Modules & Settings'),
    ];
    for (var round = 0; round < 2; round++) {
      for (final expected in expectations) {
        await tester.tap(find.text(expected.label).last);
        await tester.pumpAndSettle();
        expect(
          find.text(expected.text),
          findsOneWidget,
          reason: 'round $round / ${expected.label}',
        );
      }
    }
  });

  testWidgets('homework bar is opaque, sharp and interactive', (tester) async {
    var homeTaps = 0;
    await pumpThemedScreen(
      tester,
      HomeworkBottomNav(
        onOpenHome: () => homeTaps++,
        onOpenRoutine: _noop,
        onOpenNotices: _noop,
        onOpenMore: _noop,
      ),
    );

    expect(find.byType(BackdropFilter), findsNothing);
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(homeTaps, 1);
    expect(find.text('Homework'), findsOneWidget);
  });

  testWidgets('every translucent bottom bar clips its backdrop filter', (
    tester,
  ) async {
    final cases = <Widget>[
      const PortalBottomNav(
        currentIndex: 0,
        showNotificationDot: true,
        onTap: _noopInt,
      ),
      ClassesBottomNav(onTabSelected: _noopInt),
      const FeesBottomNav(
        onHomeTap: _noop,
        onCalendarTap: _noop,
        onMoreTap: _noop,
      ),
      const HolidaysBottomNav(
        onHomeTap: _noop,
        onCalendarTap: _noop,
        onAccountTap: _noop,
        onMoreTap: _noop,
      ),
      const ProfileBottomNav(
        labels: {
          'home': 'Home',
          'account': 'Account',
          'calendar': 'Calendar',
          'more': 'More',
        },
        onHomeTap: _noop,
        onCalendarTap: _noop,
        onMoreTap: _noop,
      ),
      TransportBottomNav(onTabSelected: _noopInt),
    ];

    for (final nav in cases) {
      await pumpThemedScreen(tester, nav);
      final bar = find.byWidget(nav);
      final clip = find.descendant(of: bar, matching: find.byType(ClipRect));
      final filter = find.descendant(
        of: clip,
        matching: find.byType(BackdropFilter),
      );
      expect(clip, findsOneWidget, reason: nav.runtimeType.toString());
      expect(filter, findsOneWidget, reason: nav.runtimeType.toString());
    }
  });
}

void _noop() {}
void _noopInt(int _) {}

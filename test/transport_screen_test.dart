import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/core/widgets/floating_toast.dart';
import 'package:emsdonbosco/screens/transport/transport_screen.dart';

import 'test_helpers.dart';

void main() {
  Future<void> pumpScreen(
    WidgetTester tester, {
    void Function(String)? onTap,
  }) =>
      pumpThemedScreen(
        tester,
        TransportScreen(
          onBack: () => onTap?.call('back'),
          onHomeTap: () => onTap?.call('home'),
          onCalendarTap: () => onTap?.call('calendar'),
          onAccountTap: () => onTap?.call('account'),
          onMoreTap: () => onTap?.call('more'),
        ),
        size: const Size(390, 844),
        settle: false,
      );

  Future<void> expectVisible(WidgetTester tester, String text) async {
    await tester.scrollUntilVisible(find.text(text), 300);
    expect(find.text(text), findsOneWidget);
  }

  setUp(() => addTearDown(FloatingToast.dismiss));

  testWidgets('renders the Bus ID reference content', (tester) async {
    await pumpScreen(tester);

    await expectVisible(tester, 'Live Bus Tracker');
    await expectVisible(tester, 'Bivek Don');
    await expectVisible(tester, 'Bus ID');
    await expectVisible(tester, 'Bus No. 1');
    await expectVisible(tester, 'Vehicle Specifications');
    await expectVisible(tester, '500m Proximity Alarm');
    await expectVisible(tester, 'View Live Route Map');
    await expectVisible(tester, 'Stoppages & Timing');
    await expectVisible(tester, 'Transport Staff');
  });

  testWidgets('switches to the live route tab', (tester) async {
    await pumpScreen(tester);

    await tester.tap(find.text('Bus Route'));
    await tester.pump(const Duration(milliseconds: 400));

    await expectVisible(tester, 'Route Stoppages & Timings');
    await expectVisible(tester, 'Live GPS Map View');
    await expectVisible(tester, '6 Stops');
    await expectVisible(tester, 'Download PDF');
  });

  testWidgets('opens the stop detail sheet', (tester) async {
    await pumpScreen(tester);

    await tester.scrollUntilVisible(find.text('Ratna Park Hub'), 300);
    await tester.ensureVisible(find.text('Ratna Park Hub'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Ratna Park Hub'));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Stop Details'), findsOneWidget);
    expect(find.textContaining('Your designated stop'), findsOneWidget);
    expect(find.text('Close Details'), findsOneWidget);
  });

  testWidgets('reports the selected nav destination', (tester) async {
    final tapped = <String>[];
    await pumpScreen(tester, onTap: tapped.add);

    await tester.tap(find.text('Home'));
    await tester.pump(const Duration(milliseconds: 400));

    expect(tapped, ['home']);
  });
}

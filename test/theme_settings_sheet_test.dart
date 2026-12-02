import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/core/navigation/app_navigation.dart';
import 'package:emsdonbosco/screens/more/more_screen.dart';

import 'test_helpers.dart';

/// The basic Primary Color Theme sheet remains, but the removed Custom Color
/// Engine cannot be opened through UI or an obsolete named route.
void main() {
  testWidgets('basic theme sheet keeps presets and drops custom color engine', (
    tester,
  ) async {
    final controller = await pumpThemedScreen(tester, const MoreScreen());

    await tester.scrollUntilVisible(
      find.text('Primary Color Theme'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Primary Color Theme'));
    await tester.pumpAndSettle();

    expect(find.text('Theme Customization'), findsOneWidget);
    expect(find.text('APPEARANCE'), findsWidgets);
    expect(find.text('COLOR THEMES'), findsOneWidget);
    expect(find.text('Apply Theme'), findsOneWidget);
    expect(find.text('Reset to Original Design'), findsOneWidget);

    expect(find.text('Custom Color Engine'), findsNothing);
    expect(find.text('CUSTOM COLORS'), findsNothing);
    expect(find.text('Custom'), findsNothing);
    expect(find.text('Primary Brand'), findsNothing);
    expect(find.text('Accent Color'), findsNothing);
    expect(find.text('Soft Canvas Tint'), findsNothing);
    expect(find.text('Preview Custom Mix'), findsNothing);
    expect(find.text('Apply Theme Globally'), findsNothing);
    expect(find.text('PRO'), findsNothing);
    expect(find.byIcon(Icons.colorize), findsNothing);

    await tester.ensureVisible(find.text('Royal Blue'));
    await tester.tap(find.text('Royal Blue'));
    await tester.pumpAndSettle();
    expect(controller.settings.presetKey, 'royal-blue');
    expect(
      controller.paletteFor(Brightness.light).primary,
      const Color(0xFF1E40AF),
    );
  });

  test('obsolete appearance route no longer resolves', () {
    final navigation = AppNavigation();
    expect(
      navigation.onGenerateRoute(const RouteSettings(name: '/appearance')),
      isNull,
    );
  });
}

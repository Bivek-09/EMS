import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:emsdonbosco/core/theme/theme_controller.dart';

/// Widget tests use the fixed-width Ahem font by default, which makes every
/// glyph one em wide and produces false overflows. Loading the real design
/// font keeps test geometry identical to the running application.
Future<void> loadDesignFonts() async {
  final loader = FontLoader('PlusJakartaSans');
  for (final weight in [400, 500, 600, 700, 800]) {
    loader.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$weight.ttf'));
  }
  await loader.load();
}

/// Pumps [child] inside the same theme scope the application uses, so screen
/// tests stay independent of which screen is currently the launch screen.
Future<ThemeController> pumpThemedScreen(
  WidgetTester tester,
  Widget child, {
  ThemeController? controller,
  Size size = const Size(390, 844),
  bool settle = true,
}) async {
  await loadDesignFonts();
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({});
  final activeController = controller ?? await ThemeController.create();
  await tester.pumpWidget(
    ListenableBuilder(
      listenable: activeController,
      builder: (context, _) => AppThemeScope(
        controller: activeController,
        palette: activeController.paletteFor(
          WidgetsBinding.instance.platformDispatcher.platformBrightness,
        ),
        child: MaterialApp(home: child),
      ),
    ),
  );
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    // Screens with deliberately continuous animations (for example the live
    // GPS pulse) never settle, so callers can opt into a single frame instead.
    await tester.pump();
  }
  return activeController;
}

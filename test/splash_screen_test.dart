import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/screens/splash/splash_screen.dart';

import 'test_helpers.dart';

void main() {
  const logoKey = ValueKey<String>('splash_logo');
  const taglineKey = ValueKey<String>('splash_tagline');
  const backgroundKey = ValueKey<String>('splash_background');

  Future<void> pumpSplash(
    WidgetTester tester, {
    VoidCallback? onFinished,
    Size size = const Size(426, 923),
  }) => pumpThemedScreen(
    tester,
    SplashScreen(onFinished: onFinished),
    size: size,
    settle: false,
  );

  double opacityOf(WidgetTester tester, Finder child) {
    final fade = find.ancestor(
      of: child,
      matching: find.byType(FadeTransition),
    );
    return tester.widget<FadeTransition>(fade.first).opacity.value;
  }

  testWidgets('only the supplied assets and approved text are present', (
    tester,
  ) async {
    await pumpSplash(tester);

    expect(find.byKey(backgroundKey), findsOneWidget);
    expect(find.byKey(logoKey), findsOneWidget);
    expect(find.byKey(taglineKey), findsOneWidget);
    expect(find.text('Guras'), findsOneWidget);
    expect(find.text('EMS'), findsOneWidget);
    expect(find.text('by'), findsOneWidget);
    expect(find.text('Rato'), findsOneWidget);

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(find.textContaining('Initializing'), findsNothing);
    expect(find.textContaining('Learn'), findsNothing);
    expect(find.textContaining('Grow'), findsNothing);
    expect(find.textContaining('Excel'), findsNothing);
  });

  testWidgets('reveal follows the mandatory stage order', (tester) async {
    await pumpSplash(tester);

    final logo = find.byKey(logoKey);
    final firstLetter = find.byKey(const ValueKey<String>('wordmark_0'));
    final lastLetter = find.byKey(const ValueKey<String>('wordmark_7'));
    final firstWord = find.byKey(const ValueKey<String>('subtitle_0'));
    final lastWord = find.byKey(const ValueKey<String>('subtitle_3'));
    final tagline = find.byKey(taglineKey);

    // Frame 0: background only, everything else fully transparent.
    expect(opacityOf(tester, logo), 0);
    expect(opacityOf(tester, firstLetter), 0);
    expect(opacityOf(tester, tagline), 0);

    // 360ms: background complete, logo starting; no text yet.
    await tester.pump(const Duration(milliseconds: 360));
    expect(opacityOf(tester, logo), greaterThan(0));
    expect(opacityOf(tester, firstLetter), 0);
    expect(opacityOf(tester, tagline), 0);

    // 820ms: logo complete, first letter appearing, last letter still hidden.
    await tester.pump(const Duration(milliseconds: 460));
    expect(opacityOf(tester, logo), 1);
    expect(opacityOf(tester, firstLetter), greaterThan(0));
    expect(opacityOf(tester, lastLetter), lessThan(1));

    // 1560ms: all letters visible, first subtitle word appearing.
    await tester.pump(const Duration(milliseconds: 740));
    expect(opacityOf(tester, lastLetter), 1);
    expect(opacityOf(tester, firstWord), greaterThan(0));
    expect(opacityOf(tester, tagline), 0);

    // 2200ms: last subtitle word appearing, tagline still hidden.
    await tester.pump(const Duration(milliseconds: 640));
    expect(opacityOf(tester, lastWord), greaterThan(0));
    expect(opacityOf(tester, tagline), 0);

    // End: complete sentence appears together.
    await tester.pump(const Duration(milliseconds: 600));
    expect(opacityOf(tester, tagline), 1);
  });

  testWidgets('letters are staggered, not simultaneous', (tester) async {
    await pumpSplash(tester);
    await tester.pump(const Duration(milliseconds: 820));

    expect(
      opacityOf(tester, find.byKey(const ValueKey<String>('wordmark_0'))),
      greaterThan(
        opacityOf(tester, find.byKey(const ValueKey<String>('wordmark_7'))),
      ),
    );
  });

  testWidgets('composition fits small, phone and tablet screens', (
    tester,
  ) async {
    for (final size in const [
      Size(320, 568),
      Size(393, 851),
      Size(768, 1024),
    ]) {
      await pumpSplash(tester, size: size);

      final logo = tester.getRect(find.byKey(logoKey));
      final firstLetter = tester.getRect(
        find.byKey(const ValueKey<String>('wordmark_0')),
      );
      final tagline = tester.getRect(find.byKey(taglineKey));

      expect(logo.left, greaterThanOrEqualTo(-1));
      expect(firstLetter.left, greaterThan(logo.right));
      expect(firstLetter.right, lessThanOrEqualTo(size.width + 1));
      expect(tagline.right, lessThanOrEqualTo(size.width + 1));
      expect(logo.width / logo.height, closeTo(181 / 157, 0.02));
    }
  });

  testWidgets('reports completion exactly once after the final stage', (
    tester,
  ) async {
    var completions = 0;
    await pumpSplash(tester, onFinished: () => completions++);

    await tester.pump(const Duration(milliseconds: 2000));
    expect(completions, 0);

    await tester.pump(const Duration(milliseconds: 900));
    expect(completions, 1);

    await tester.pump(const Duration(seconds: 1));
    expect(completions, 1);
  });
}

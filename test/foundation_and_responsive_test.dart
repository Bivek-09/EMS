import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:emsdonbosco/core/data/async_state.dart';
import 'package:emsdonbosco/core/data/repository.dart';
import 'package:emsdonbosco/core/theme/theme_controller.dart';
import 'package:emsdonbosco/core/widgets/async_state_view.dart';
import 'package:emsdonbosco/main.dart';
import 'package:emsdonbosco/screens/home/home_screen.dart';

import 'test_helpers.dart';

@immutable
class _Item implements Identified {
  const _Item(this.id, this.name);
  @override
  final String id;
  final String name;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AsyncState', () {
    test('exposes each state and folds exhaustively', () {
      expect(AsyncState<int>.idle().isIdle, isTrue);
      expect(AsyncState<int>.loading().isLoading, isTrue);
      expect(AsyncState<int>.success(3).hasData, isTrue);
      expect(AsyncState<int>.failure(StateError('nope')).hasError, isTrue);

      final rendered = AsyncState<int>.success(4).when(
        idle: () => 'idle',
        loading: (_) => 'loading',
        success: (value) => 'value:$value',
        failure: (error, _) => 'error',
      );
      expect(rendered, 'value:4');
    });

    test('map only transforms successful data', () {
      expect(AsyncState<int>.success(2).map((value) => value * 3).data, 6);
      expect(
        AsyncState<int>.failure(StateError('x')).map((value) => value).hasError,
        isTrue,
      );
    });
  });

  group('Repository', () {
    test('in-memory repository performs full CRUD', () async {
      final repository = InMemoryRepository<_Item>([const _Item('a', 'Alpha')]);

      expect((await repository.readAll()).length, 1);
      await repository.save(const _Item('b', 'Beta'));
      expect((await repository.readAll()).length, 2);
      expect((await repository.read('b'))?.name, 'Beta');
      await repository.remove('a');
      expect(await repository.read('a'), isNull);
    });

    test('unavailable repository reports an error for every call', () async {
      final repository = UnavailableRepository<_Item>('Service offline');
      expect(repository.readAll(), throwsA(isA<StateError>()));
      expect(repository.read('a'), throwsA(isA<StateError>()));
    });
  });

  testWidgets('AsyncStateView renders each shared state', (tester) async {
    Future<void> pumpState(AsyncState<List<String>> state) => pumpThemedScreen(
      tester,
      Material(
        child: AsyncStateView<List<String>>(
          state: state,
          builder: (_, items) => Text(items.first),
          isEmpty: (items) => items.isEmpty,
          emptyTitle: 'No notices',
          emptyMessage: 'Check back later.',
        ),
      ),
      settle: !state.isLoading,
    );

    await pumpState(AsyncState<List<String>>.loading());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await pumpState(AsyncState<List<String>>.success(const []));
    expect(find.text('No notices'), findsOneWidget);
    expect(find.text('Check back later.'), findsOneWidget);

    await pumpState(AsyncState<List<String>>.failure(StateError('offline')));
    expect(find.text('We could not load this right now.'), findsOneWidget);

    await pumpState(AsyncState<List<String>>.success(const ['Notice A']));
    expect(find.text('Notice A'), findsOneWidget);
  });

  testWidgets('dark mode setting wins over a light platform', (tester) async {
    SharedPreferences.setMockInitialValues({'guras_theme_mode': 'dark'});
    final controller = await ThemeController.create();
    await loadDesignFonts();
    await tester.pumpWidget(GurasApp(controller: controller));
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(controller.resolveBrightness(Brightness.light), Brightness.dark);
    expect(app.theme!.brightness, Brightness.dark);
    expect(controller.paletteFor(Brightness.light).isDark, isTrue);
  });

  testWidgets('Home fits a 320px screen with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(() => tester.platformDispatcher.textScaleFactorTestValue = 1);

    await pumpThemedScreen(
      tester,
      Material(
        child: HomeScreen(
          onOpenProfile: () {},
          onOpenAlerts: () {},
          onOpenDestination: (_) {},
        ),
      ),
      size: const Size(320, 800),
    );

    expect(tester.takeException(), isNull);
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}

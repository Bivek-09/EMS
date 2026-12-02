import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/screens/events/events_screen.dart';

import 'test_helpers.dart';

void main() {
  Future<void> pumpEvents(WidgetTester tester) => pumpThemedScreen(
    tester,
    EventsScreen(
      onBack: () {},
      onHomeTap: () {},
      onAccountTap: () {},
      onMoreTap: () {},
    ),
  );

  testWidgets('renders the reference events content', (tester) async {
    await pumpEvents(tester);

    expect(find.text('Events'), findsNWidgets(2));
    expect(find.text('FEATURED EVENT'), findsOneWidget);
    expect(find.text('Annual Function'), findsOneWidget);
    expect(find.text('Upcoming Events'), findsOneWidget);
    expect(find.text('Sports Day Finals'), findsOneWidget);
    expect(find.text('Winter Hoops League'), findsOneWidget);
  });

  testWidgets('filters categories and opens a detail sheet', (tester) async {
    await pumpEvents(tester);

    await tester.tap(find.text('Cultural'));
    await tester.pumpAndSettle();
    expect(find.text('Sports Day Finals'), findsNothing);
    expect(find.text('Winter Music Fest'), findsOneWidget);

    await tester.tap(find.text('Winter Music Fest'));
    await tester.pumpAndSettle();
    expect(find.text('PROGRAM ITINERARY'), findsOneWidget);
    expect(find.text('RSVP / Register for Event'), findsOneWidget);

    await tester.tap(find.text('RSVP / Register for Event'));
    await tester.pumpAndSettle();
    expect(find.text('Registered ✓ (Click to Cancel)'), findsOneWidget);
    expect(
      find.text('You have registered for Winter Music Fest!'),
      findsOneWidget,
    );
  });
}

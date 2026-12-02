import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/screens/account/account_screen.dart';
import 'package:emsdonbosco/screens/portal/widgets/portal_account_view.dart';

import 'test_helpers.dart';

/// Regression guard: the Account surfaces keep their remaining actions and
/// student information, but no longer expose password/logout or blood group.
void main() {
  testWidgets('main Account tab is cleaned up without losing actions', (
    tester,
  ) async {
    var feeTaps = 0;
    await pumpThemedScreen(
      tester,
      AccountScreen(onFeeInvoices: () => feeTaps++),
    );

    expect(find.text('Student Information'), findsOneWidget);
    expect(find.text('Student ID'), findsOneWidget);
    expect(find.text('Guardian'), findsOneWidget);
    expect(find.text('Emergency Contact'), findsOneWidget);
    expect(find.text('Fee Invoices & Dues'), findsOneWidget);

    expect(find.text('Change Password'), findsNothing);
    expect(find.text('Log Out'), findsNothing);
    expect(find.text('Blood Group'), findsNothing);
    expect(find.byIcon(Icons.logout), findsNothing);
    expect(find.byIcon(Icons.lock_reset_outlined), findsNothing);

    await tester.tap(find.text('Fee Invoices & Dues'));
    await tester.pumpAndSettle();
    expect(feeTaps, 1);
  });

  testWidgets('portal Account tab is cleaned up without losing actions', (
    tester,
  ) async {
    var feeTaps = 0;
    await pumpThemedScreen(
      tester,
      PortalAccountView(onFeeInvoices: () => feeTaps++),
    );

    expect(find.text('Student Information'), findsOneWidget);
    expect(find.text('Student ID'), findsOneWidget);
    expect(find.text('Guardian'), findsOneWidget);
    expect(find.text('Emergency Contact'), findsOneWidget);
    expect(find.text('Fee Invoices & Dues'), findsOneWidget);

    expect(find.text('Change Password'), findsNothing);
    expect(find.text('Log Out'), findsNothing);
    expect(find.text('Blood Group'), findsNothing);
    expect(find.byIcon(Icons.logout), findsNothing);
    expect(find.byIcon(Icons.lock_reset_outlined), findsNothing);

    await tester.tap(find.text('Fee Invoices & Dues'));
    await tester.pumpAndSettle();
    expect(feeTaps, 1);
  });
}

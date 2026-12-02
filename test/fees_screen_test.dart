import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/core/theme/theme_controller.dart';
import 'package:emsdonbosco/core/widgets/floating_toast.dart';
import 'package:emsdonbosco/screens/fees/fees_screen.dart';
import 'package:emsdonbosco/screens/more/more_screen.dart';

import 'test_helpers.dart';

void main() {
  Future<ThemeController> pumpFees(
    WidgetTester tester, {
    List<String>? tapped,
    ThemeController? controller,
  }) {
    addTearDown(FloatingToast.dismiss);
    return pumpThemedScreen(
      tester,
      FeesScreen(
        onBack: () => tapped?.add('back'),
        onHomeTap: () => tapped?.add('home'),
        onCalendarTap: () => tapped?.add('calendar'),
        onMoreTap: () => tapped?.add('more'),
      ),
      controller: controller,
    );
  }

  testWidgets('renders the reference fee overview and structure', (
    tester,
  ) async {
    await pumpFees(tester);

    expect(find.text('Fee And Accounts'), findsOneWidget);
    expect(find.text('Bivek Don'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Class 10 • Section A • Roll: 14'), findsOneWidget);
    expect(find.text('2082–83 BS'), findsOneWidget);
    expect(find.text('ID: GEM-2079-094'), findsOneWidget);
    expect(find.text('TOTAL OUTSTANDING DUES'), findsOneWidget);
    expect(find.text('14,500'), findsWidgets);
    expect(find.text('Before Kartik 30, 2082'), findsOneWidget);
    expect(find.text('1,13,500'), findsOneWidget);
    expect(find.text('88.7%'), findsWidgets);
    expect(find.text('Fee Clearance Progress'), findsOneWidget);
    expect(find.text('Baishakh (Start)'), findsOneWidget);
    expect(find.text('Chaitra (Target)'), findsWidgets);
    expect(find.text('Academic Year Fee Summary (2082)'), findsOneWidget);
    expect(find.text('TERM-WISE CLEARANCE PROGRESS'), findsOneWidget);
    expect(find.text('Class 10 Standard Matrix'), findsOneWidget);
    expect(find.text('Monthly Tuition (General)'), findsOneWidget);
    expect(find.text('256-Bit SSL Encrypted'), findsOneWidget);
    expect(find.text('Accounts Department'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Calendar'), findsOneWidget);
    expect(find.text('Accounts'), findsOneWidget);
    expect(find.text('More'), findsOneWidget);
  });

  testWidgets('switches tabs and manages invoice selection', (tester) async {
    await pumpFees(tester);

    await tester.tap(find.text('Current Dues (3)'));
    await tester.pumpAndSettle();

    expect(find.text('Payable Invoices'), findsOneWidget);
    expect(find.text('2nd Term Tuition & Exams'), findsOneWidget);
    expect(find.text('Urgent'), findsOneWidget);
    expect(find.text('NPR 9,500'), findsOneWidget);
    expect(find.text('3 items selected for settlement'), findsOneWidget);
    expect(find.text('NPR 14,500'), findsOneWidget);

    await tester.tap(find.text('Deselect All'));
    await tester.pumpAndSettle();
    expect(find.text('0 items selected for settlement'), findsOneWidget);
    expect(find.text('NPR 0'), findsOneWidget);

    await tester.tap(find.text('Select All'));
    await tester.pumpAndSettle();
    expect(find.text('3 items selected for settlement'), findsOneWidget);

    await tester.tap(find.text('Paid Receipts (3)'));
    await tester.pumpAndSettle();
    expect(find.text('Payment History (Session 2082)'), findsOneWidget);
    expect(find.textContaining('GEM-TX-88219'), findsOneWidget);
    expect(find.textContaining('GEM-TX-79401'), findsOneWidget);
    expect(find.textContaining('GEM-TX-10294'), findsOneWidget);
  });

  testWidgets('opens a payment-history receipt and its share actions', (
    tester,
  ) async {
    await pumpFees(tester);

    await tester.tap(find.text('Paid Receipts (3)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('View Receipt').first);
    await tester.pumpAndSettle();

    expect(find.text('OFFICIAL CLEARANCE VOUCHER'), findsOneWidget);
    expect(find.text('GEM-TX-88219'), findsWidgets);
    expect(find.text('GURAS ENGLISH SECONDARY SCHOOL'), findsOneWidget);
    expect(find.text('Digital Accounts Seal'), findsOneWidget);
    expect(find.text('STATUS: CLEARED'), findsOneWidget);
    expect(find.text('Sunil Shrestha'), findsOneWidget);
    expect(find.text('Dr. R. K. Thapa'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Print / Save PDF'),
      120,
      scrollable: find.descendant(
        of: find.byType(Dialog),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Print / Save PDF'));
    await tester.pumpAndSettle();
    expect(
      find.text('Preparing official Fee Clearance PDF for print...'),
      findsOneWidget,
    );

    await tester.tap(find.text('Share Voucher'));
    await tester.pumpAndSettle();
    expect(
      find.text('Clearance Receipt link & voucher details copied!'),
      findsOneWidget,
    );
  });

  testWidgets('validates voucher codes without simulating eSewa success', (
    tester,
  ) async {
    await pumpFees(tester);

    await tester.tap(find.text('Pay Dues (NPR 14,500)'));
    await tester.pumpAndSettle();

    expect(find.text('Confirm School Payment'), findsOneWidget);
    expect(find.text('Guras English Medium School'), findsOneWidget);
    expect(find.text('Net Payable:'), findsOneWidget);
    expect(find.text('NPR 14,500'), findsWidgets);
    expect(find.text('eSewa Wallet'), findsOneWidget);
    expect(find.text('Confirm & Proceed to Pay'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'WRONG');
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(find.text('Invalid promo code. Try "EARLYBIRD"'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'EARLYBIRD');
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(
      find.text('Voucher EARLYBIRD applied: NPR 725 saved!'),
      findsOneWidget,
    );
    expect(find.text('5% Early Bird Discount applied!'), findsOneWidget);
    expect(find.textContaining('NPR 13,775'), findsOneWidget);

    // Deliberately do not confirm: that opens the real sandbox WebView.
    // Closing the sheet must not produce a payment receipt.
    await tester.tap(find.byIcon(Icons.close).first);
    await tester.pumpAndSettle();

    expect(find.text('Confirm School Payment'), findsNothing);
    expect(find.textContaining('Payment successful!'), findsNothing);
    expect(find.textContaining('eSewa payment verified'), findsNothing);
  });

  testWidgets('statement opens the clearance voucher and support calls', (
    tester,
  ) async {
    await pumpFees(tester);

    await tester.tap(find.byIcon(Icons.description));
    await tester.pumpAndSettle();
    expect(find.text('OFFICIAL CLEARANCE VOUCHER'), findsOneWidget);
    expect(find.text('REC-2082-KRT-0982'), findsOneWidget);
    expect(find.text('2082 Kartik 28 BS (Nov 14, 2026)'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Contact'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contact'));
    await tester.pumpAndSettle();
    expect(
      find.text('Calling School Accounts Desk (+977-1-4491023)...'),
      findsOneWidget,
    );
  });

  testWidgets('bottom navigation and header callbacks fire', (tester) async {
    final tapped = <String>[];
    await pumpFees(tester, tapped: tapped);

    await tester.tap(find.byTooltip('Go Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Calendar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();

    expect(tapped, ['back', 'home', 'calendar', 'more']);
  });

  testWidgets('theme changes colours without changing fee content', (
    tester,
  ) async {
    final controller = await pumpFees(tester);
    final defaultPalette = controller.paletteFor(Brightness.light);

    await controller.setPreset('royal-blue');
    final themedPalette = controller.paletteFor(Brightness.light);

    expect(themedPalette.feesHeaderBg, isNot(defaultPalette.feesHeaderBg));
    expect(themedPalette.feesLow, isNot(defaultPalette.feesLow));
    expect(themedPalette.feesPrimaryInk, isNot(defaultPalette.feesPrimaryInk));
    expect(find.text('Fee And Accounts'), findsOneWidget);
    expect(find.text('TOTAL OUTSTANDING DUES'), findsOneWidget);
    expect(find.text('Class 10 Standard Matrix'), findsOneWidget);
  });

  testWidgets('More module opens the fee screen through the shell callback', (
    tester,
  ) async {
    var opened = false;
    await pumpThemedScreen(tester, MoreScreen(onOpenFees: () => opened = true));

    expect(find.text('All Modules & Settings'), findsOneWidget);
    await tester.tap(find.text('Fee And Accounts'));
    await tester.pumpAndSettle();

    expect(opened, isTrue);
  });
}

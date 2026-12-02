import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/core/design_system.dart';
import 'package:emsdonbosco/core/theme/theme_controller.dart';
import 'package:emsdonbosco/core/widgets/floating_toast.dart';
import 'package:emsdonbosco/screens/profile/profile_screen.dart';

import 'test_helpers.dart';

void main() {
  Future<ThemeController> pumpProfile(
    WidgetTester tester, {
    List<String>? tapped,
    ThemeController? controller,
  }) {
    return pumpThemedScreen(
      tester,
      ProfileScreen(
        onBack: () => tapped?.add('back'),
        onHomeTap: () => tapped?.add('home'),
        onCalendarTap: () => tapped?.add('calendar'),
        onMoreTap: () => tapped?.add('more'),
      ),
      controller: controller,
    );
  }

  testWidgets('renders the reference student profile content', (tester) async {
    await pumpProfile(tester);

    expect(find.text('Profile'), findsWidgets);
    expect(find.text('Bivek Don'), findsOneWidget);
    expect(find.text('Class 10 • Section A'), findsOneWidget);
    expect(find.text('Roll No: 14'), findsOneWidget);
    expect(find.text('GEM-2024-089'), findsOneWidget);
    expect(find.text('ACCOUNT & ACADEMIC INFO'), findsOneWidget);
    expect(find.text('Personal Details'), findsOneWidget);
    expect(find.text('Academic Info'), findsOneWidget);
    expect(find.text('Parent Info'), findsOneWidget);
    expect(find.text('Documents & ID Card'), findsOneWidget);
    expect(find.text('PREFERENCES & SECURITY'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Change Password'), findsOneWidget);
    expect(find.text('Logout'), findsOneWidget);
    expect(find.text('Guras EMS v2.4.1'), findsOneWidget);
    expect(
      find.text('Academic Session 2082-83 BS • Pokhara Valley'),
      findsOneWidget,
    );
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Account'), findsWidgets);
    expect(find.text('Calendar'), findsWidgets);
    expect(find.text('More'), findsWidgets);
  });

  testWidgets('edit form updates the shared showcase state', (tester) async {
    await pumpProfile(tester);

    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Student Profile'), findsOneWidget);
    expect(find.text('Full Legal Name'), findsOneWidget);
    expect(find.text('DOB (Bikram Sambat)'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Bivek Kumar Don');
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    expect(find.text('Bivek Kumar Don'), findsOneWidget);
    expect(find.text('Bivek Don'), findsNothing);
    expect(find.text('Profile details updated successfully!'), findsOneWidget);

    await tester.tap(find.text('View Full Profile'));
    await tester.pumpAndSettle();
    expect(find.text('2066-04-12'), findsOneWidget);
    expect(find.text('28 July 2009 AD'), findsOneWidget);
    expect(find.text('Blood Group'), findsNothing);
  });

  testWidgets('academic term toggle swaps only the dossier figures', (
    tester,
  ) async {
    await pumpProfile(tester);

    await tester.tap(find.text('Academic Info'));
    await tester.pumpAndSettle();
    expect(find.text('Academic Dossier'), findsOneWidget);
    expect(find.text('95.4%'), findsOneWidget);
    expect(find.text('GPA: 3.85 / 4.0'), findsOneWidget);
    expect(find.text('Distinction'), findsOneWidget);

    await tester.tap(find.text('1st Term (Mid-Year)'));
    await tester.pumpAndSettle();
    expect(find.text('93.0%'), findsOneWidget);
    expect(find.text('80 of 86 days'), findsOneWidget);
    expect(find.text('3rd Rank'), findsOneWidget);
    expect(find.text('GPA: 3.82 / 4.0'), findsOneWidget);
    expect(find.text('First Div'), findsOneWidget);
    expect(find.text('95.4%'), findsNothing);
  });

  testWidgets('parent contacts edit updates the account preview', (
    tester,
  ) async {
    await pumpProfile(tester);

    expect(
      find.text('Surendra & Radhika Don • +977 9846011223'),
      findsOneWidget,
    );

    await tester.tap(find.text('Parent Info'));
    await tester.pumpAndSettle();
    expect(find.text('Parent & Guardian Info'), findsOneWidget);
    expect(find.text('Mr. Surendra Don'), findsOneWidget);
    expect(find.text('Mrs. Radhika Don'), findsOneWidget);

    await tester.tap(find.text('Edit Parent Phone Numbers'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, "Father's Contact"),
      '+977 9800000001',
    );
    await tester.tap(find.text('Save Contact Numbers'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(
      find.text('Surendra & Radhika Don • +977 9800000001'),
      findsOneWidget,
    );
  });

  testWidgets('digital ID card flips and documents show their actions', (
    tester,
  ) async {
    await pumpProfile(tester);

    await tester.tap(find.text('Documents & ID Card'));
    await tester.pumpAndSettle();
    expect(find.text('Documents & Digital ID'), findsOneWidget);
    expect(find.text('Pokhara, Kaski • Student Identity'), findsOneWidget);
    expect(find.text('Class 10 • Section A • Roll 14'), findsOneWidget);
    expect(find.text('Download ID PDF'), findsOneWidget);
    expect(find.text('Grade 9 Official Marksheet'), findsOneWidget);

    await tester.tap(find.text('Flip Side'));
    await tester.pumpAndSettle();
    expect(find.text('LIBRARY & CAMPUS PASS'), findsOneWidget);
    expect(find.text('LIB-8842'), findsOneWidget);

    await tester.tap(find.text('Download ID PDF'));
    await tester.pumpAndSettle();
    expect(
      find.text('Downloading Student ID PDF (Offline Copy)...'),
      findsOneWidget,
    );
  });

  testWidgets('language and dark mode settings recolor without relaying out', (
    tester,
  ) async {
    final controller = await pumpProfile(tester);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('App Settings'), findsOneWidget);
    expect(find.text('Push Notifications'), findsOneWidget);
    expect(find.text('SMS Alerts to Parents'), findsOneWidget);
    expect(find.text('Dark Mode Theme'), findsOneWidget);

    await tester.tap(find.byType(Switch).at(2));
    await tester.pumpAndSettle();
    expect(controller.settings.mode, AppBrightnessMode.dark);

    FloatingToast.dismiss();
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('नेपाली (Nepali)').last);
    await tester.pumpAndSettle();

    expect(find.text('विद्यार्थी प्रोफाइल'), findsOneWidget);
    expect(find.text('गृहपृष्ठ'), findsWidgets);
    expect(find.text('खाता'), findsWidgets);
    expect(find.text('पात्रो'), findsWidgets);
    expect(find.text('थप'), findsWidgets);
  });

  testWidgets('logout dialog confirms sign-out and switches sibling account', (
    tester,
  ) async {
    await pumpProfile(tester);

    await tester.ensureVisible(find.text('Logout'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm Sign Out'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Sign Out'), findsOneWidget);

    await tester.tap(find.text('Switch to Sibling / Another Account'));
    await tester.pumpAndSettle();
    expect(find.text('Aayush Don'), findsOneWidget);
    expect(find.text('Class 9 • Section B'), findsOneWidget);
    expect(find.text('Roll No: 21'), findsOneWidget);
    expect(find.text('GEM-2025-112'), findsOneWidget);
  });

  testWidgets('bottom navigation callbacks and theme recolour', (tester) async {
    final tapped = <String>[];
    final controller = await pumpProfile(tester, tapped: tapped);

    await tester.ensureVisible(find.text('Home').last);
    await tester.tap(find.text('Home').last);
    await tester.pump();
    await tester.ensureVisible(find.text('Calendar').last);
    await tester.tap(find.text('Calendar').last);
    await tester.pump();
    await tester.ensureVisible(find.text('More').last);
    await tester.tap(find.text('More').last);
    await tester.pumpAndSettle();
    expect(tapped, ['home', 'calendar', 'more']);

    BoxDecoration headerDecoration(WidgetTester t) {
      final header = t.widget<Container>(
        find.byWidgetPredicate(
          (w) =>
              w is Container &&
              w.decoration is BoxDecoration &&
              (w.decoration as BoxDecoration).boxShadow ==
                  AppShadows.profileHeader,
        ),
      );
      return header.decoration as BoxDecoration;
    }

    final before = headerDecoration(tester).color;
    await controller.setPreset('royal-blue');
    await tester.pumpAndSettle();
    expect(headerDecoration(tester).color, isNot(before));
    expect(find.text('Bivek Don'), findsOneWidget);
  });
}

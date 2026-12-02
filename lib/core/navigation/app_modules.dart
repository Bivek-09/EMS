import 'package:flutter/material.dart';

import 'app_navigation.dart';

/// The complete, single registration of modules shown in the More tab grid.
///
/// A module belongs here only when it is neither a Home dashboard shortcut nor
/// a bottom-navigation tab. Modules backed by a real screen carry their one
/// canonical [AppRoute]; modules without a backend keep the informational
/// sheet they have always used instead of gaining a dummy destination.
///
/// Keeping this list beside [AppRoute] means a feature cannot be registered
/// twice under two names, and a second route cannot be invented for a feature
/// that already has one.
enum MoreModule {
  holidays(
    icon: Icons.calendar_month_outlined,
    title: 'Holidays',
    subtitle: 'Academic calendar',
    description:
        'Browse school holidays, festivals and term vacations with dates.',
    route: AppRoute.holidays,
  ),
  sportsClubs(
    icon: Icons.sports_soccer_outlined,
    title: 'Sports & Clubs',
    subtitle: 'Activities schedule',
    description:
        'View training sessions, fixtures and club activity schedules.',
    route: AppRoute.activities,
  ),
  fees(
    icon: Icons.account_balance_wallet_outlined,
    title: 'Fee And Accounts',
    subtitle: 'Invoices & payments',
    description: 'Review dues, receipts, fee structure and payment channels.',
    route: AppRoute.fees,
  );

  const MoreModule({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
    this.route,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String description;

  /// The one canonical route for this module, or `null` while the module is
  /// still informational only.
  final AppRoute? route;
}

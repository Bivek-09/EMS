import 'package:flutter/material.dart';

import '../../screens/activities/activities_screen.dart';
import '../../screens/calendar/calendar_screen.dart';
import '../../screens/classes/classes_screen.dart';
import '../../screens/events/events_screen.dart';
import '../../screens/fees/fees_screen.dart';
import '../../screens/holidays/holidays_screen.dart';
import '../../screens/home/home_data.dart';
import '../../screens/homework/homework_screen.dart';
import '../../screens/more/more_screen.dart';
import '../../screens/portal/portal_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/routine/routine_screen.dart';
import '../../screens/attendance/attendance_screen.dart';
import '../../screens/settings/settings_screen.dart';
import '../../screens/transport/transport_screen.dart';

/// Stable identifiers for every navigable screen in the application.
///
/// Route names are kept as plain strings so [Navigator.defaultGenerateRoute]
/// is never relied on: every destination is declared once, in one place.
enum AppRoute {
  activities('/activities'),
  attendance('/attendance'),
  calendar('/calendar'),
  classes('/classes'),
  events('/events'),
  fees('/fees'),
  holidays('/holidays'),
  homework('/homework'),
  more('/more'),
  portal('/portal'),
  profile('/profile'),
  routine('/routine'),
  settings('/settings'),
  transport('/transport');

  const AppRoute(this.path);

  final String path;
}

/// Single source of truth for tab selection and child-screen routing.
///
/// The application keeps one [Navigator] for the whole app. The four main tabs
/// live in an [IndexedStack] inside the shell so their scroll positions and
/// state survive tab changes. Child screens are pushed as named routes on the
/// root navigator; this class guards against duplicate pushes, resets the
/// stack when a tab is requested from a child screen, and exposes the active
/// tab to the shell without rebuilding the whole app.
final class AppNavigation extends ChangeNotifier {
  AppNavigation({int initialTab = 0}) : _tabIndex = initialTab {
    _instance = this;
  }

  static AppNavigation? _instance;
  static AppNavigation? get current => _instance;

  bool _showNotificationDot = true;
  bool get showNotificationDot => _showNotificationDot;

  void setNotificationDot(bool value) {
    if (_showNotificationDot == value) return;
    _showNotificationDot = value;
    notifyListeners();
  }

  /// Safe back navigation for secondary screens, including when a screen is
  /// opened directly outside the normal navigation flow.
  static void handleBack(BuildContext context, {int fallbackTab = 0}) {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
      return;
    }
    final instance = _instance;
    if (instance != null) {
      instance.openTab(fallbackTab);
      return;
    }
    // Last resort: no navigation controller available. Try root navigator.
    final root = Navigator.of(context, rootNavigator: true);
    if (root.canPop()) {
      root.pop();
    }
  }

  /// The root navigator key. Shared with [MaterialApp.navigatorKey].
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  int _tabIndex;
  int get tabIndex => _tabIndex;

  /// Number of named child routes currently pushed above the shell.
  int _childRouteCount = 0;
  bool get hasChildRoutes => _childRouteCount > 0;

  String? _topRoute;
  String? get topRoute => _topRoute;

  /// Observer attached to [MaterialApp.navigatorObservers].
  late final RouteObserver<Route<dynamic>> observer = _NavigationObserver(this);

  /// Main bottom navigation tab count: Home, Accounts, Alerts, Profile, Settings.
  static const int tabCount = 5;

  /// Selects a main tab. Repeated selection of the active tab is a no-op.
  void selectTab(int index) {
    if (index < 0 || index >= tabCount || index == _tabIndex) return;
    _tabIndex = index;
    notifyListeners();
  }

  /// Switches to a tab and removes any child routes left above the shell.
  ///
  /// Used by bottom bars inside child screens: tapping a main destination must
  /// land on the real tab, never stack another shell.
  void openTab(int index) {
    if (index < 0 || index >= tabCount) return;
    final navigator = navigatorKey.currentState;
    if (navigator != null && hasChildRoutes) {
      navigator.popUntil((route) => route.isFirst);
    }
    selectTab(index);
  }

  /// Opens a child screen. Duplicate pushes and rapid repeated taps are
  /// ignored so the back stack always contains at most one instance per route.
  void openRoute(AppRoute route) {
    final navigator = navigatorKey.currentState;
    if (navigator == null) return;
    // The route observer updates _topRoute synchronously during pushNamed,
    // so a second tap in the same frame is rejected here as well.
    if (_topRoute == route.path) return;
    navigator.pushNamed(route.path);
  }

  /// Opens the real screen behind a Home dashboard quick action.
  void openDashboardDestination(DashboardDestination destination) {
    switch (destination) {
      case DashboardDestination.routine:
        openRoute(AppRoute.routine);
      case DashboardDestination.homework:
        openRoute(AppRoute.homework);
      case DashboardDestination.notices:
        openRoute(AppRoute.portal);
      case DashboardDestination.attendance:
        openRoute(AppRoute.attendance);
      case DashboardDestination.subjects:
        openRoute(AppRoute.classes);
      case DashboardDestination.events:
        openRoute(AppRoute.events);
      case DashboardDestination.calendar:
        openRoute(AppRoute.calendar);
      case DashboardDestination.transport:
        openRoute(AppRoute.transport);
      case DashboardDestination.more:
        openRoute(AppRoute.more);
    }
  }

  /// Pops the current child screen. Falls back to the Home tab when called
  /// from a standalone screen with no navigator attached.
  void pop([int fallbackTab = 0]) {
    final navigator = navigatorKey.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
    } else {
      openTab(fallbackTab);
    }
  }

  /// Builds child routes. Called by [MaterialApp.onGenerateRoute].
  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final route = AppRoute.values
        .where((candidate) => candidate.path == settings.name)
        .firstOrNull;
    if (route == null) return null;

    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => _screenFor(route),
    );
  }

  Widget _screenFor(AppRoute route) {
    switch (route) {
      case AppRoute.activities:
        return ActivitiesScreen(
          onBack: pop,
          onHomeTap: () => openTab(0),
          onAccountTap: () => openTab(1),
          onMoreTap: () => openTab(4),
        );
      case AppRoute.attendance:
        return AttendanceScreen(
          onBack: pop,
          onHomeTap: () => openTab(0),
          onAccountTap: () => openTab(1),
          onMoreTap: () => openTab(4),
        );
      case AppRoute.calendar:
        return CalendarScreen(
          onBack: pop,
          onOpenHome: () => openTab(0),
          onOpenAccount: () => openTab(1),
          onOpenMore: () => openTab(4),
        );
      case AppRoute.classes:
        return ClassesScreen(
          onBack: pop,
          onHomeTap: () => openTab(0),
          onAccountTap: () => openTab(1),
          onMoreTap: () => openTab(4),
        );
      case AppRoute.events:
        return EventsScreen(
          onBack: pop,
          onHomeTap: () => openTab(0),
          onAccountTap: () => openTab(1),
          onMoreTap: () => openTab(4),
        );
      case AppRoute.fees:
        return FeesScreen(
          onBack: pop,
          onHomeTap: () => openTab(0),
          onCalendarTap: () => openRoute(AppRoute.calendar),
          onMoreTap: () => openTab(4),
        );
      case AppRoute.holidays:
        return HolidaysScreen(
          onBack: pop,
          onHomeTap: () => openTab(0),
          onCalendarTap: () => openRoute(AppRoute.calendar),
          onAccountTap: () => openTab(1),
          onMoreTap: () => openTab(4),
        );
      case AppRoute.homework:
        return HomeworkScreen(
          onBack: pop,
          onOpenHome: () => openTab(0),
          onOpenRoutine: () => openRoute(AppRoute.routine),
          onOpenNotices: () => openTab(2),
          onOpenMore: () => openTab(4),
        );
      case AppRoute.more:
        return MoreScreen(
          onOpenActivities: () => openRoute(AppRoute.activities),
          onOpenHolidays: () => openRoute(AppRoute.holidays),
          onOpenFees: () => openRoute(AppRoute.fees),
        );
      case AppRoute.portal:
        return PortalScreen(
          onBack: pop,
          onOpenActivities: () => openRoute(AppRoute.activities),
        );
      case AppRoute.profile:
        return ProfileScreen(
          onBack: pop,
          onHomeTap: () => openTab(0),
          onCalendarTap: () => openRoute(AppRoute.calendar),
          onMoreTap: () => openTab(4),
        );
      case AppRoute.routine:
        return RoutineScreen(
          onBack: pop,
          onOpenHome: () => openTab(0),
          onOpenAccount: () => openTab(1),
          onOpenMore: () => openTab(4),
        );
      case AppRoute.settings:
        return SettingsScreen(
          onBack: pop,
          onHomeTap: () => openTab(0),
          onAccountTap: () => openTab(1),
          onMoreTap: () => openTab(4),
        );
      case AppRoute.transport:
        return TransportScreen(
          onBack: pop,
          onHomeTap: () => openTab(0),
          onCalendarTap: () => openRoute(AppRoute.calendar),
          onAccountTap: () => openTab(1),
          onMoreTap: () => openTab(4),
        );
    }
  }

  void _didPush(Route<dynamic> route) {
    final name = route.settings.name;
    if (name == null) return; // dialogs and bottom sheets are not destinations
    _topRoute = name;
    if (name.startsWith('/') && name != Navigator.defaultRouteName) {
      _childRouteCount++;
    }
  }

  void _didPop(Route<dynamic> route, Route<dynamic>? previous) {
    final name = route.settings.name;
    if (name == null) return;
    if (name.startsWith('/') &&
        name != Navigator.defaultRouteName &&
        _childRouteCount > 0) {
      _childRouteCount--;
    }
    _topRoute = previous?.settings.name;
  }
}

final class _NavigationObserver extends RouteObserver<Route<dynamic>> {
  _NavigationObserver(this._navigation);

  final AppNavigation _navigation;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _navigation._didPush(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _navigation._didPop(route, previousRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    _navigation._didPop(route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (oldRoute != null) _navigation._didPop(oldRoute, newRoute);
    if (newRoute != null) _navigation._didPush(newRoute);
  }
}

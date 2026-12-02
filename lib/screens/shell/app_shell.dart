import 'package:flutter/material.dart';

import '../../core/navigation/app_navigation.dart';
import '../../core/widgets/app_screen_bar.dart';
import '../../core/widgets/sheet_parts.dart';
import '../account/account_screen.dart';
import '../alerts/alerts_screen.dart';
import '../home/home_data.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';
import '../settings/settings_screen.dart';
import 'app_bottom_nav.dart';

/// Application shell: one fixed header, five tabbed views and one bottom bar.
///
/// The shell owns no navigation history of its own. [AppNavigation] holds the
/// selected tab and the root navigator; the five views stay mounted in an
/// [IndexedStack] so switching tabs never recreates them or loses scroll
/// position.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    this.initialTab = 0,
    this.navigation,
    this.onOpenActivities,
    this.onOpenHolidays,
    this.onOpenProfile,
    this.onOpenFees,
    this.onOpenDestination,
  });

  /// Initial tab for standalone uses. Ignored when [navigation] is supplied.
  final int initialTab;

  /// Shared navigation controller. When omitted, a private controller is
  /// created so the shell remains usable in isolation (e.g. widget tests).
  final AppNavigation? navigation;

  /// Optional overrides retained for standalone embedding. The production app
  /// routes child screens through [navigation] instead.
  final VoidCallback? onOpenActivities;
  final VoidCallback? onOpenHolidays;
  final VoidCallback? onOpenProfile;
  final VoidCallback? onOpenFees;
  final ValueChanged<DashboardDestination>? onOpenDestination;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late final AppNavigation _navigation;
  final GlobalKey<ProfileScreenState> _profileKey = GlobalKey<ProfileScreenState>();
  final GlobalKey<SettingsScreenState> _settingsKey = GlobalKey<SettingsScreenState>();

  static const List<String> _subtitles = [
    'Home',
    'Accounts',
    'Alerts',
    'Profile',
    'Settings',
  ];

  @override
  void initState() {
    super.initState();
    _navigation =
        widget.navigation ?? AppNavigation(initialTab: widget.initialTab);
  }

  void _selectTab(int index) {
    _navigation.selectTab(index);
    // The Stitch script clears both notification dots on the Alerts tab.
    if (index == 2 && _navigation.showNotificationDot) {
      _navigation.setNotificationDot(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _navigation,
      builder: (context, _) {
        final index = _navigation.tabIndex;

        Widget shell = Scaffold(
          bottomNavigationBar: AppBottomNav(
            currentIndex: index,
            showNotificationDot: _navigation.showNotificationDot,
            onTap: _selectTab,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppScreenBar(
                title: _subtitles[index],
                actions: [
                  if (index == 2)
                    AppScreenBarTextAction(
                      label: 'Mark all read',
                      onTap: () {
                        _navigation.setNotificationDot(false);
                        showStitchToast(
                          context,
                          'All notifications marked as read.',
                        );
                      },
                    ),
                  if (index == 3)
                    AppScreenBarIconButton(
                      tooltip: 'Edit profile',
                      icon: Icons.edit_outlined,
                      onTap: () => _profileKey.currentState?.openEditProfile(),
                    ),
                  if (index == 4)
                    AppScreenBarIconButton(
                      tooltip: 'Theme palette',
                      icon: Icons.palette_outlined,
                      onTap: () => _settingsKey.currentState?.openThemeDrawer(),
                    ),
                  AppScreenBarIconButton(
                    tooltip: _navigation.showNotificationDot
                        ? 'Notifications, unread alerts'
                        : 'Notifications',
                    icon: Icons.notifications_outlined,
                    showDot: _navigation.showNotificationDot,
                    onTap: () => _selectTab(2),
                  ),
                ],
              ),
              Expanded(
                child: IndexedStack(
                  index: index,
                  children: [
                    HomeScreen(
                      onOpenProfile: () =>
                          _navigation.openRoute(AppRoute.profile),
                      onOpenAlerts: () => _selectTab(2),
                      onOpenDestination: (destination) {
                        final override = widget.onOpenDestination;
                        if (override != null) {
                          override(destination);
                          return;
                        }
                        _navigation.openDashboardDestination(destination);
                      },
                    ),
                    AccountScreen(
                      onFeeInvoices: () {
                        if (widget.onOpenFees != null) {
                          widget.onOpenFees!();
                        } else {
                          _navigation.openRoute(AppRoute.fees);
                        }
                      },
                    ),
                    AlertsScreen(
                      onMarkAllRead: () {
                        _navigation.setNotificationDot(false);
                        showStitchToast(
                          context,
                          'All notifications marked as read.',
                        );
                      },
                      showInlineHeader: false,
                    ),
                    ProfileScreen(
                      key: _profileKey,
                      onBack: () => _selectTab(0),
                      onHomeTap: () => _selectTab(0),
                      onCalendarTap: () =>
                          _navigation.openRoute(AppRoute.calendar),
                      onMoreTap: () => _selectTab(4),
                      showBottomNav: false,
                      showHeader: false,
                    ),
                    SettingsScreen(
                      key: _settingsKey,
                      onBack: () => _selectTab(0),
                      onHomeTap: () => _selectTab(0),
                      onAccountTap: () => _selectTab(1),
                      onMoreTap: () => _selectTab(4),
                      showBottomNav: false,
                      showHeader: false,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );

        // Standalone shells need their own navigator so child screens can be
        // pushed and popped without the root MaterialApp knowing about them.
        if (widget.navigation == null) {
          shell = Navigator(
            key: _navigation.navigatorKey,
            pages: [
              MaterialPage<void>(
                key: const ValueKey('guras-shell'),
                child: shell,
              ),
            ],
            onDidRemovePage: (_) {},
            onGenerateRoute: _navigation.onGenerateRoute,
          );
        }
        return shell;
      },
    );
  }
}

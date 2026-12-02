import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/auth/biometric_gate.dart';
import 'core/navigation/app_navigation.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'screens/shell/app_shell.dart';
import 'screens/splash/splash_screen.dart';

SystemUiOverlayStyle systemUiOverlayStyleFor({
  Color? systemNavigationBarColor,
  Brightness statusBarIconBrightness = Brightness.light,
}) {
  final darkIcons = statusBarIconBrightness == Brightness.dark;
  return SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: statusBarIconBrightness,
    statusBarBrightness: darkIcons ? Brightness.light : Brightness.dark,
    systemNavigationBarColor: systemNavigationBarColor ?? Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.light,
    systemNavigationBarDividerColor: Colors.transparent,
  );
}

Future<void> configureSystemUi({
  Color? systemNavigationBarColor,
  Brightness statusBarIconBrightness = Brightness.light,
}) async {
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    systemUiOverlayStyleFor(
      systemNavigationBarColor: systemNavigationBarColor,
      statusBarIconBrightness: statusBarIconBrightness,
    ),
  );
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureSystemUi();
  final controller = await ThemeController.create();
  final biometricRequired = await isBiometricEnabled();
  runApp(
    GurasApp(
      controller: controller,
      showLaunchScreen: true,
      biometricRequired: biometricRequired,
    ),
  );
}

class GurasApp extends StatefulWidget {
  const GurasApp({
    super.key,
    required this.controller,
    this.showLaunchScreen = false,
    this.biometricRequired = false,
  });

  final ThemeController controller;

  /// The real app launch shows the branded splash before the shell.
  /// Widget tests and embedded use opt out so they boot straight to the shell.
  final bool showLaunchScreen;

  /// Read once at startup from the persisted Settings toggle.
  final bool biometricRequired;

  @override
  State<GurasApp> createState() => _GurasAppState();
}

class _GurasAppState extends State<GurasApp> with WidgetsBindingObserver {
  /// The only navigation controller in the application. It owns the root
  /// navigator key, the selected tab and every child-screen route.
  final AppNavigation _navigation = AppNavigation();

  bool _launchComplete = false;
  bool _biometricUnlocked = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.platformDispatcher.onPlatformBrightnessChanged =
        _handlePlatformBrightnessChanged;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      configureSystemUi();
    }
  }

  void _completeLaunch() {
    if (!mounted) return;
    setState(() => _launchComplete = true);
  }

  void _completeBiometricUnlock() {
    if (!mounted) return;
    setState(() => _biometricUnlocked = true);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    WidgetsBinding.instance.platformDispatcher.onPlatformBrightnessChanged =
        null;
    super.dispose();
  }

  void _handlePlatformBrightnessChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final platformBrightness =
            WidgetsBinding.instance.platformDispatcher.platformBrightness;
        // The user's mode setting wins over the platform. Deriving Material's
        // brightness from the resolved palette keeps component defaults
        // (switch tracks, dialogs, text theme) in sync with the chosen theme.
        final brightness = widget.controller.resolveBrightness(
          platformBrightness,
        );
        final palette = widget.controller.paletteFor(platformBrightness);

        return AppThemeScope(
          controller: widget.controller,
          palette: palette,
          child: MaterialApp(
            navigatorKey: _navigation.navigatorKey,
            navigatorObservers: [_navigation.observer],
            onGenerateRoute: _navigation.onGenerateRoute,
            title: 'Guras EMS',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.build(palette, brightness),
            builder: (context, child) {
              // Enforce edge-to-edge; status icon brightness is controlled by
              // route-level AnnotatedRegion (dark icons for light standalone
              // screens, light icons for maroon-header screens).
              SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
              return AnnotatedRegion<SystemUiOverlayStyle>(
                value: systemUiOverlayStyleFor(
                  systemNavigationBarColor: palette.surface,
                  statusBarIconBrightness: Brightness.light,
                ),
                child: child ?? const SizedBox.shrink(),
              );
            },
            // The splash is a launch gate, not a navigation destination, so it
            // never enters the back stack and cannot be returned to.
            home: widget.showLaunchScreen && !_launchComplete
                ? SplashScreen(onFinished: _completeLaunch)
                // The enabled preference becomes a real launch lock only here;
                // it never pushes a route and leaves the shell unchanged.
                : widget.biometricRequired && !_biometricUnlocked
                ? BiometricGate(onUnlocked: _completeBiometricUnlock)
                // One persistent shell for the lifetime of the app: the Home
                // dashboard is the launch screen, not a route pushed over Calendar.
                : ListenableBuilder(
                    listenable: _navigation,
                    builder: (context, _) {
                      return PopScope<int>(
                        // Child routes handle their own back navigation. At shell
                        // level, non-Home tabs return to Home before exiting.
                        canPop: _navigation.tabIndex == 0,
                        onPopInvokedWithResult: (didPop, result) {
                          if (!didPop) _navigation.selectTab(0);
                        },
                        child: AppShell(navigation: _navigation),
                      );
                    },
                  ),
          ),
        );
      },
    );
  }
}

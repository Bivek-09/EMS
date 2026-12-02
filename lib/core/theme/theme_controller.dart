import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../design_system.dart';

/// How the application chooses between the light and dark palette.
enum AppBrightnessMode { light, dark, system }

/// Immutable snapshot of every user-selectable theming option.
@immutable
class ThemeSettings {
  const ThemeSettings({
    this.presetKey = 'crimson',
    this.mode = AppBrightnessMode.light,
  });

  final String presetKey;
  final AppBrightnessMode mode;

  ThemeSettings copyWith({String? presetKey, AppBrightnessMode? mode}) {
    return ThemeSettings(
      presetKey: presetKey ?? this.presetKey,
      mode: mode ?? this.mode,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ThemeSettings &&
      other.presetKey == presetKey &&
      other.mode == mode;

  @override
  int get hashCode => Object.hash(presetKey, mode);
}

/// A complete predefined palette, transcribed from the Stitch
/// `themePresets` dictionary. Only colour fields live here: choosing a preset
/// can never change layout, typography, spacing or component structure.
@immutable
class ThemePreset {
  const ThemePreset({
    required this.key,
    required this.label,
    required this.primary,
    required this.secondary,
    required this.border,
    required this.background,
    this.accent = StitchColors.accent,
    this.tagline,
    this.textPrimary,
    this.textMuted,
  });

  final String key;
  final String label;

  /// The three swatches shown on the curated palette card (in this order):
  /// primary, accent and soft canvas tint.
  final Color primary;
  final Color accent;
  final Color secondary;

  final Color border;
  final Color background;
  final String? tagline;
  final Color? textPrimary;
  final Color? textMuted;
}

/// Every selectable preset. The legacy `navy` and `violet` keys are retained
/// so themes persisted by earlier builds (and the existing test suite) keep
/// working.
const List<ThemePreset> kThemePresets = [
  ThemePreset(
    key: 'crimson',
    label: 'Original Crimson',
    tagline: 'Guras Default Crest',
    primary: StitchColors.primary,
    accent: StitchColors.accent,
    secondary: StitchColors.secondary,
    border: StitchColors.border,
    background: StitchColors.background,
    textPrimary: StitchColors.textPrimary,
    textMuted: StitchColors.textMuted,
  ),
  ThemePreset(
    key: 'navy',
    label: 'Navy Blue',
    tagline: 'Professional Focus',
    primary: Color(0xFF1E3A8A),
    accent: Color(0xFF3B82F6),
    secondary: Color(0xFFEFF6FF),
    border: Color(0xFFDBEAFE),
    background: Color(0xFFF5F9FF),
    textPrimary: Color(0xFF0F172A),
    textMuted: Color(0xFF475569),
  ),
  ThemePreset(
    key: 'royal-blue',
    label: 'Royal Blue',
    tagline: 'Professional Focus',
    primary: Color(0xFF1E40AF),
    accent: Color(0xFF3B82F6),
    secondary: Color(0xFFEFF6FF),
    border: Color(0xFFDBEAFE),
    background: Color(0xFFF8FAFF),
    textPrimary: Color(0xFF0F172A),
    textMuted: Color(0xFF475569),
  ),
  ThemePreset(
    key: 'emerald',
    label: 'Emerald Green',
    tagline: 'Fresh Academic',
    primary: Color(0xFF065F46),
    accent: Color(0xFF10B981),
    secondary: Color(0xFFECFDF5),
    border: Color(0xFFD1FAE5),
    background: Color(0xFFF6FBF8),
    textPrimary: Color(0xFF064E3B),
    textMuted: Color(0xFF374151),
  ),
  ThemePreset(
    key: 'violet',
    label: 'Violet Purple',
    tagline: 'Premium Scholar',
    primary: Color(0xFF5B21B6),
    accent: Color(0xFFA855F7),
    secondary: Color(0xFFF5F3FF),
    border: Color(0xFFEDE9FE),
    background: Color(0xFFFAF8FF),
    textPrimary: Color(0xFF1E1B4B),
    textMuted: Color(0xFF4B5563),
  ),
  ThemePreset(
    key: 'purple',
    label: 'Deep Purple',
    tagline: 'Premium Scholar',
    primary: Color(0xFF581C87),
    accent: Color(0xFFA855F7),
    secondary: Color(0xFFFAF5FF),
    border: Color(0xFFE9D5FF),
    background: Color(0xFFFBF8FD),
    textPrimary: Color(0xFF1E1B4B),
    textMuted: Color(0xFF4B5563),
  ),
  ThemePreset(
    key: 'burgundy',
    label: 'Burgundy Wine',
    tagline: 'Classic Elegance',
    primary: Color(0xFF881337),
    accent: Color(0xFFF43F5E),
    secondary: Color(0xFFFFF1F2),
    border: Color(0xFFFECDD3),
    background: Color(0xFFFFF9FA),
    textPrimary: Color(0xFF2D0612),
    textMuted: Color(0xFF4C0519),
  ),
  ThemePreset(
    key: 'teal',
    label: 'Ocean Teal',
    tagline: 'Modern Nautical',
    primary: Color(0xFF0F766E),
    accent: Color(0xFF14B8A6),
    secondary: Color(0xFFF0FDFA),
    border: Color(0xFFCCFBF1),
    background: Color(0xFFF7FDFC),
    textPrimary: Color(0xFF134E4A),
    textMuted: Color(0xFF334155),
  ),
  ThemePreset(
    key: 'midnight',
    label: 'Midnight Navy',
    tagline: 'Deep Corporate',
    primary: Color(0xFF0F172A),
    accent: Color(0xFF38BDF8),
    secondary: Color(0xFFF8FAFC),
    border: Color(0xFFE2E8F0),
    background: Color(0xFFF1F5F9),
    textPrimary: Color(0xFF020617),
    textMuted: Color(0xFF475569),
  ),
  ThemePreset(
    key: 'orange',
    label: 'Sunset Orange',
    tagline: 'Warm Creative',
    primary: Color(0xFFC2410C),
    accent: Color(0xFFFB923C),
    secondary: Color(0xFFFFF7ED),
    border: Color(0xFFFED7AA),
    background: Color(0xFFFFFAF5),
    textPrimary: Color(0xFF431407),
    textMuted: Color(0xFF57534E),
  ),
  ThemePreset(
    key: 'rose',
    label: 'Rose Pink',
    tagline: 'Soft Modern',
    primary: Color(0xFF9D174D),
    accent: Color(0xFFF472B6),
    secondary: Color(0xFFFDF2F8),
    border: Color(0xFFFBCFE8),
    background: Color(0xFFFDF7FA),
    textPrimary: Color(0xFF500724),
    textMuted: Color(0xFF701A75),
  ),
  ThemePreset(
    key: 'graphite',
    label: 'Graphite',
    tagline: 'Neutral Minimal',
    primary: Color(0xFF334155),
    accent: Color(0xFF64748B),
    secondary: Color(0xFFF1F5F9),
    border: Color(0xFFE2E8F0),
    background: Color(0xFFF8FAFC),
    textPrimary: Color(0xFF0F172A),
    textMuted: Color(0xFF475569),
  ),
];

/// Lookup used by the settings UI and the shell.
ThemePreset? themePresetByKey(String key) {
  for (final preset in kThemePresets) {
    if (preset.key == key) return preset;
  }
  return null;
}

/// Global, persisted theme state. Colour changes propagate to every screen via
/// [AppThemeScope]; no layout value is ever read from this controller.
final class ThemeController extends ChangeNotifier {
  ThemeController(this._settings, this._preferences);

  /// Stitch's own storage key. Keeping it means a theme chosen in the design
  /// prototype and one chosen in the native app are interchangeable.
  static const String storageKey = 'guras_theme_color';
  static const String modeKey = 'guras_theme_mode';

  final SharedPreferences _preferences;
  ThemeSettings _settings;

  ThemeSettings get settings => _settings;

  static Future<ThemeController> create() async {
    final prefs = await SharedPreferences.getInstance();
    final key = prefs.getString(storageKey) ?? 'crimson';
    final mode = _modeFromString(prefs.getString(modeKey));

    // Stored `custom` selections from the removed colour engine are ignored so
    // a legacy preference can never restore a custom palette.
    final presetKey = kThemePresets.any((p) => p.key == key) ? key : 'crimson';

    return ThemeController(
      ThemeSettings(presetKey: presetKey, mode: mode),
      prefs,
    );
  }

  static AppBrightnessMode _modeFromString(String? value) {
    return switch (value) {
      'dark' => AppBrightnessMode.dark,
      'system' => AppBrightnessMode.system,
      _ => AppBrightnessMode.light,
    };
  }

  static String _modeToString(AppBrightnessMode mode) => switch (mode) {
    AppBrightnessMode.light => 'light',
    AppBrightnessMode.dark => 'dark',
    AppBrightnessMode.system => 'system',
  };

  Future<void> _persist(ThemeSettings next) async {
    _settings = next;
    notifyListeners();
    await _preferences.setString(storageKey, next.presetKey);
    await _preferences.setString(modeKey, _modeToString(next.mode));
  }

  Future<void> setPreset(String key) =>
      _persist(_settings.copyWith(presetKey: key));

  Future<void> setMode(AppBrightnessMode mode) =>
      _persist(_settings.copyWith(mode: mode));

  /// Restores the original Stitch design palette and light mode.
  Future<void> reset() => _persist(const ThemeSettings());

  Brightness resolveBrightness(Brightness platformBrightness) {
    return switch (_settings.mode) {
      AppBrightnessMode.light => Brightness.light,
      AppBrightnessMode.dark => Brightness.dark,
      AppBrightnessMode.system => platformBrightness,
    };
  }

  /// Returns the resolved colours only. No geometry is involved.
  AppPalette paletteFor(Brightness platformBrightness) {
    final brightness = resolveBrightness(platformBrightness);

    final Color primary;
    final Color secondary;
    final Color border;
    final Color background;
    final Color accent;
    final Color textPrimary;
    final Color textMuted;

    final preset = themePresetByKey(_settings.presetKey);

    if (preset != null) {
      primary = preset.primary;
      secondary = preset.secondary;
      border = preset.border;
      background = preset.background;
      accent = preset.accent;
      textPrimary = preset.textPrimary ?? StitchColors.textPrimary;
      textMuted = preset.textMuted ?? StitchColors.textMuted;
    } else {
      primary = StitchColors.primary;
      secondary = StitchColors.secondary;
      border = StitchColors.border;
      background = StitchColors.background;
      accent = StitchColors.accent;
      textPrimary = StitchColors.textPrimary;
      textMuted = StitchColors.textMuted;
    }

    if (brightness == Brightness.light) {
      return AppPalette(
        primary: primary,
        primaryDark: Color.lerp(primary, Colors.black, 0.15)!,
        onPrimary: StitchColors.onPrimary,
        secondary: secondary,
        surface: StitchColors.surface,
        background: background,
        border: border,
        accent: accent,
        textPrimary: textPrimary,
        textMuted: textMuted,
        textStrong: StitchColors.slate900,
        isDark: false,
      );
    }

    // Dark overrides from the Stitch `setAppMode()` / `applyPresetTheme()`
    // script: background #0f172a, surface & card #1e293b, text #f8fafc /
    // #94a3b8. The preset accent is preserved, exactly as in the reference.
    const darkSurface = Color(0xFF1E293B);
    return AppPalette(
      primary: primary,
      primaryDark: Color.lerp(primary, Colors.black, 0.25)!,
      onPrimary: StitchColors.onPrimary,
      secondary: Color.lerp(darkSurface, primary, 0.16)!,
      surface: darkSurface,
      background: const Color(0xFF0F172A),
      border: Color.lerp(darkSurface, primary, 0.14)!,
      accent: accent,
      textPrimary: const Color(0xFFF8FAFC),
      textMuted: const Color(0xFF94A3B8),
      textStrong: const Color(0xFFF8FAFC),
      isDark: true,
    );
  }
}

/// Makes the active controller, resolved palette and Material [ThemeData]
/// available to every widget without coupling screens to persistence.
class AppThemeScope extends InheritedNotifier<ThemeController> {
  const AppThemeScope({
    super.key,
    required ThemeController controller,
    required this.palette,
    required super.child,
  }) : super(notifier: controller);

  final AppPalette palette;

  @override
  bool updateShouldNotify(AppThemeScope oldWidget) =>
      oldWidget.notifier != notifier || oldWidget.palette != palette;

  static AppThemeScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppThemeScope>();
    assert(scope != null, 'AppThemeScope is missing above this widget.');
    return scope!;
  }

  static ThemeController controllerOf(BuildContext context) =>
      of(context).notifier!;

  static AppPalette paletteOf(BuildContext context) => of(context).palette;
}

/// Short semantic accessor used throughout the UI.
abstract final class AppColors {
  static AppPalette of(BuildContext context) =>
      AppThemeScope.paletteOf(context);
}

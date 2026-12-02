import 'package:flutter/material.dart';

/// Immutable raw values transcribed from the Stitch master design.
///
/// These are the literal CSS custom properties declared in `:root` and in the
/// runtime `themePaletteMap`. They are the single source of truth from which
/// every semantic colour in the application is derived.
abstract final class StitchColors {
  // :root design tokens (default / "crimson" theme).
  static const Color primary = Color(0xFF7B1123);
  static const Color primaryHover = Color(0xFF670E1D);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFFFDF4F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFFFF8F8);
  static const Color border = Color(0xFFF3E3E6);
  static const Color accent = Color(0xFFF59E0B);
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textMuted = Color(0xFF64748B);

  // Shared scrims. Every modal sheet/dialog uses one of these two values
  // instead of repeating ARGB literals in individual widgets.
  static const Color scrimModal = Color(0x80000000);
  static const Color scrimSheet = Color(0x8C1A0C10);

  // Slate / rose values used directly in the markup.
  static const Color slate900 = Color(0xFF0F172A);
  static const Color slate800 = Color(0xFF1E293B);
  static const Color slate700 = Color(0xFF334155);
  static const Color slate600 = Color(0xFF475569);
  static const Color slate500 = Color(0xFF64748B);
  static const Color slate400 = Color(0xFF94A3B8);
  static const Color slate300 = Color(0xFFCBD5E1);
  static const Color slate200 = Color(0xFFE2E8F0);
  static const Color slate100 = Color(0xFFF1F5F9);
  static const Color slate50 = Color(0xFFF8FAFC);

  static const Color rose50 = Color(0xFFFFF1F2);
  static const Color rose100 = Color(0xFFFFE4E6);
  static const Color rose600 = Color(0xFFE11D48);
  static const Color notifRose = Color(0xFFF43F5E);
  static const Color headerNotifRose = Color(0xFFFF4D6D);
  static const Color amber300 = Color(0xFFFCD34D);
  static const Color amber50 = Color(0xFFFFFBEB);
  static const Color amber700 = Color(0xFFB45309);
  static const Color emerald50 = Color(0xFFECFDF5);
  static const Color emerald700 = Color(0xFF047857);
  static const Color emerald800 = Color(0xFF065F46);

  // Literal values from the Routine Stitch reference (tailwind.config +
  // utility classes). These extend, rather than replace, the shared tokens.
  static const Color routineAppBg = Color(0xFFFBF8F8);
  static const Color routinePrimaryLight = Color(0xFF9E1C32);
  static const Color routinePrimaryDark = Color(0xFF5A0C19);
  static const Color routinePrimarySoft = Color(0xFFFDECEF);
  static const Color routinePrimaryTint = Color(0xFFFFF5F6);

  static const Color gray50 = Color(0xFFF9FAFB);
  static const Color gray100 = Color(0xFFF3F4F6);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray300 = Color(0xFFD1D5DB);
  static const Color gray400 = Color(0xFF9CA3AF);
  static const Color gray500 = Color(0xFF6B7280);
  static const Color gray600 = Color(0xFF4B5563);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray800 = Color(0xFF1F2937);
  static const Color gray900 = Color(0xFF111827);

  static const Color pink100 = Color(0xFFFCE7F3);
  static const Color rose200 = Color(0xFFFECDD3);
  static const Color rose100At70 = Color(0xB3FFE4E6);
  static const Color rose50At80 = Color(0xCCFFF1F2);
  static const Color amber50At70 = Color(0xB3FFFBEB);
  static const Color rose50At60 = Color(0x99FFF1F2);
  static const Color whiteAt70 = Color(0xB3FFFFFF);
  static const Color whiteAt10 = Color(0x1AFFFFFF);
  static const Color blackAt50 = Color(0x80000000);
  static const Color blackAt40 = Color(0x66000000);

  // Fixed Tailwind tokens used by the Appearance & Theme Settings screen.
  // These come from `tailwind.config` and are intentionally NOT themeable —
  // the Stitch prototype recolours only the `--theme-*` custom properties.
  static const Color secondaryFixed = Color(0xFFFFDADB);
  static const Color surfaceContainer = Color(0xFFF6EBED);
  static const Color surfaceContainerLow = Color(0xFFFCF1F3);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerHigh = Color(0xFFF0E6E8);
  static const Color primaryFixed = Color(0xFFFFDADA);
  static const Color onSurfaceFixed = Color(0xFF1F1A1C);
  static const Color onSurfaceVariantFixed = Color(0xFF574142);
  static const Color onSecondaryFixed = Color(0xFF40000E);
  static const Color toastSuccess = Color(0xFF34D399); // emerald-400

  // Literal values from the Activities Stitch reference (:root + Tailwind).
  static const Color activitiesBackground = Color(0xFFFDF5F6);
  static const Color activitiesPrimaryLight = Color(0xFFFBECEE);
  static const Color blue50 = Color(0xFFEFF6FF);
  static const Color blue800 = Color(0xFF1E40AF);
  static const Color purple50 = Color(0xFFFAF5FF);
  static const Color purple700 = Color(0xFF7E22CE);
  static const Color teal50 = Color(0xFFF0FDFA);
  static const Color teal800 = Color(0xFF115E59);
  static const Color orange50 = Color(0xFFFFF7ED);
  static const Color orange700 = Color(0xFFC2410C);
  static const Color orange800 = Color(0xFF9A3412);
  static const Color amber800 = Color(0xFF92400E);
  static const Color rose800 = Color(0xFF9F1239);
  static const Color sky50 = Color(0xFFF0F9FF);
  static const Color sky100 = Color(0xFFE0F2FE);
  static const Color sky700 = Color(0xFF0369A1);
  static const Color slate900At90 = Color(0xE60F172A); // bg-slate-900/90

  // Literal values from the School Calendar Stitch reference. The Material 3
  // tokens are fixed by the prototype; only the roles resolved through
  // AppPalette (primary / primary-container / on-primary) recolour per theme.
  static const Color calendarPrimary = Color(0xFF570012);
  static const Color calendarPrimaryContainer = Color(0xFF7B1123);
  static const Color calendarSecondary = Color(0xFFA93346);
  static const Color calendarSecondaryContainer = Color(0xFFFC7181);
  static const Color calendarSurfaceVariant = Color(0xFFEAE0E2);
  static const Color calendarOutline = Color(0xFF8B7171);
  static const Color calendarOutlineVariant = Color(0xFFDEBFBF);
  static const Color calendarOnSecondaryFixedVariant = Color(0xFF891930);
  static const Color calendarOnSecondaryContainer = Color(0xFF700120);
  static const Color calendarOnTertiaryContainer = Color(0xFFEB9600);
  static const Color calendarOnTertiaryFixedVariant = Color(0xFF653E00);
  static const Color calendarTertiaryFixed = Color(0xFFFFDDB8);
  static const Color calendarInverseSurface = Color(0xFF352F31);
  static const Color calendarBlackOverlay = Color(0x80000000);

  // Material 3 tokens from the Classes And Subjects Stitch reference. These
  // are literal token values; only roles resolved through AppPalette recolour.
  static const Color blue700 = Color(0xFF1D4ED8);
  static const Color indigo50 = Color(0xFFEEF2FF);
  static const Color indigo700 = Color(0xFF4338CA);
  static const Color amber600 = Color(0xFFD97706);
  static const Color emerald600 = Color(0xFF059669);
  static const Color greenDot = Color(0xFF16A34A);
  static const Color onSurfaceDark = Color(0xFF1F1A1C);

  // Literal palette values from the Events Stitch reference.
  static const Color eventsBackground = Color(0xFFF8FAFC); // brand-surface
  static const Color eventsSoft = Color(0xFFFDF2F4); // brand-soft
  static const Color eventsDark = Color(0xFF580816); // brand-dark
  static const Color eventsBlueText = Color(0xFF2563EB);
  static const Color eventsPurpleText = Color(0xFF9333EA);
  static const Color eventsAmberText = Color(0xFFD97706);
  static const Color eventsBlueTagBg = Color(0xB3BFDBFE); // blue-100/70
  static const Color eventsPurpleTagBg = Color(0xB3E9D5FF);
  static const Color eventsAmberTagBg = Color(0xB3FDE68A);
  static const Color eventsRoseTagBg = Color(0xB3FFE4E6);
  static const Color eventsBlueTagText = Color(0xFF1D4ED8);
  static const Color eventsPurpleTagText = Color(0xFF6B21A8);
  static const Color eventsAmberTagText = Color(0xFFB45309);

  // Literal values from the Student Portal Home Stitch reference.
  static const Color portalHeaderDot = Color(0xFFFF4D6D);
  static const Color portalAlertDot = Color(0xFFF43F5E);

  // Literal values from the Home dashboard overview cards. Themeable roles
  // are resolved through AppPalette; these are the default crimson literals.
  static const Color attendanceOverviewBackground = Color(0xFFFDF2F4);
  static const Color attendanceOverviewBorder = Color(0xFFF3D7DE);
  static const Color attendanceOverviewDecoration = Color(0x1A741123);
  static const Color attendanceOverviewWave = Color(0xFFF3D5DC);
  static const Color attendanceProgressTrack = Color(0xFFF0CDD5);
  static const Color attendanceOverviewDivider = Color(0xFFE3BCC5);
  static const Color feeOverviewBackground = Color(0xFFF1FBF5);
  static const Color feeOverviewBorder = Color(0xFFCFEAD9);
  static const Color feeOverviewAccent = Color(0xFF34A853);
  static const Color feeOverviewDecoration = Color(0x1A34A853);
  static const Color feeOverviewDivider = Color(0xFFCAE3D2);

  // Literal Material 3 values from the Holidays Stitch reference.
  static const Color holidaysErrorContainer = Color(0xFFFFDAD6);
  static const Color holidaysOnErrorContainer = Color(0xFF93000A);
  static const Color holidaysError = Color(0xFFBA1A1A);
  static const Color holidaysTertiaryFixedDim = Color(0xFFFFB95F);
  static const Color holidaysTertiaryContainer = Color(0xFF593600);
  static const Color holidaysOnTertiaryFixed = Color(0xFF2A1700);
  static const Color holidaysSecondaryFixedDim = Color(0xFFFFB2B8);
  static const Color holidaysPrimaryFixedDim = Color(0xFFFFB3B4);
  static const Color holidaysOnPrimaryFixedVariant = Color(0xFF881C2B);

  // Literal Material 3 values from the Student Profile Stitch reference.
  static const Color profileOnPrimaryFixed = Color(0xFF40000B);
  static const Color profileIdMid = Color(0xFF5A0B19);
  static const Color profileIdBackStart = Color(0xFF1F1A1C);
  static const Color profileIdBackEnd = Color(0xFF3A2024);
  static const Color profileEmerald200 = Color(0xFFA7F3D0);
  static const Color profileAmber500 = Color(0xFFF59E0B);
  static const Color profileAmber600 = Color(0xFFD97706);

  // Literal Material 3 and Tailwind values from the Fee And Accounts Stitch
  // reference. Themeable roles are resolved through AppPalette; these are the
  // fixed success, warning and gateway colours written in the markup.
  static const Color feesOnPrimaryContainer = Color(0xFFFF838A);
  static const Color feesEmerald100 = Color(0xFFD1FAE5);
  static const Color feesEmerald300 = Color(0xFF6EE7B7);
  static const Color feesRed600 = Color(0xFFDC2626);
  static const Color feesBlackAt10 = Color(0x1A000000);

  // Literal Tailwind values from the Homework & Classwork Stitch reference.
  // Themeable roles (primary / surface / border) are resolved through
  // AppPalette; these are the fixed badge, status and canvas literals.
  static const Color homeworkCrimson50 = Color(0xFFFFF1F3);
  static const Color homeworkCrimson100 = Color(0xFFFFE4E7);
  static const Color homeworkCrimson200 = Color(0xFFFECDCF);
  static const Color homeworkCrimson900 = Color(0xFF5C0B1A);
  static const Color homeworkWarmBg = Color(0xFFFCF8F8);

  static const Color homeworkStone50 = Color(0xFFFAFAF9);
  static const Color homeworkStone100 = Color(0xFFF5F5F4);
  static const Color homeworkStone200 = Color(0xFFE7E5E4);
  static const Color homeworkStone300 = Color(0xFFD6D3D1);
  static const Color homeworkStone400 = Color(0xFFA8A29E);
  static const Color homeworkStone500 = Color(0xFF78716C);
  static const Color homeworkStone600 = Color(0xFF57534E);
  static const Color homeworkStone800 = Color(0xFF1C1917);
  static const Color homeworkStone900 = Color(0xFF0C0A09);

  static const Color homeworkIndigo100 = Color(0xFFE0E7FF);
  static const Color homeworkIndigo600 = Color(0xFF4F46E5);
  static const Color homeworkRose100 = Color(0xFFFFE4E6);
  static const Color homeworkAmber100 = Color(0xFFFEF3C7);
  static const Color homeworkAmber200 = Color(0xFFFDE68A);
  static const Color homeworkAmber500 = Color(0xFFF59E0B);
  static const Color homeworkAmber600 = Color(0xFFD97706);
  static const Color homeworkAmber700 = Color(0xFFB45309);
  static const Color homeworkEmerald100 = Color(0xFFD1FAE5);
  static const Color homeworkEmerald500 = Color(0xFF10B981);
  static const Color homeworkEmerald900 = Color(0xFF064E3B);
  static const Color homeworkCyan50 = Color(0xFFECFEFF);
  static const Color homeworkCyan100 = Color(0xFFCFFAFE);
  static const Color homeworkCyan200 = Color(0xFFA5F3FC);
  static const Color homeworkCyan600 = Color(0xFF0891B2);
  static const Color homeworkCyan700 = Color(0xFF0E7490);
  static const Color homeworkCyan800 = Color(0xFF155E75);
  static const Color homeworkTeal100 = Color(0xFFCCFBF1);
  static const Color homeworkTeal600 = Color(0xFF0D9488);
  static const Color homeworkTeal700 = Color(0xFF0F766E);
  static const Color homeworkBlue100 = Color(0xFFDBEAFE);
  static const Color homeworkBlue200 = Color(0xFFBFDBFE);
  static const Color homeworkBlue500 = Color(0xFF3B82F6);
  static const Color homeworkBlue600 = Color(0xFF2563EB);
  static const Color homeworkPurple50 = Color(0xFFFAF5FF);
  static const Color homeworkPurple100 = Color(0xFFF3E8FF);
  static const Color homeworkPurple600 = Color(0xFF9333EA);
  static const Color homeworkRose600 = Color(0xFFE11D48);
  static const Color homeworkRose700 = Color(0xFFBE123C);

  /// Theme palette map from the Stitch `initThemeEngine()` script.
  static const Map<String, (Color primary, Color secondary, Color border)>
  presetPalettes = {
    'crimson': (primary, secondary, border),
    'navy': (Color(0xFF1E3A8A), Color(0xFFEFF6FF), Color(0xFFDBEAFE)),
    'emerald': (Color(0xFF065F46), Color(0xFFECFDF5), Color(0xFFD1FAE5)),
    'violet': (Color(0xFF5B21B6), Color(0xFFF5F3FF), Color(0xFFEDE9FE)),
  };

  static const Map<String, String> presetLabels = {
    'crimson': 'Crimson Red',
    'navy': 'Navy Blue',
    'emerald': 'Emerald Green',
    'violet': 'Violet Purple',
  };
}

/// The complete set of semantic colours for the active theme.
///
/// Only colour values live here. Layout, typography, spacing, icon sizes and
/// component structure never depend on the selected theme.
@immutable
class AppPalette {
  const AppPalette({
    required this.primary,
    required this.primaryDark,
    required this.onPrimary,
    required this.secondary,
    required this.surface,
    required this.background,
    required this.border,
    required this.accent,
    required this.textPrimary,
    required this.textMuted,
    required this.textStrong,
    required this.isDark,
  });

  final Color primary;
  final Color primaryDark;
  final Color onPrimary;
  final Color secondary;
  final Color surface;
  final Color background;
  final Color border;
  final Color accent;
  final Color textPrimary;
  final Color textMuted;
  final Color textStrong;
  final bool isDark;

  /// `bg-[var(--theme-secondary)]/60` used by the class and notice rows.
  Color get secondarySubtle =>
      secondary.withValues(alpha: isDark ? 0.10 : 0.60);

  Color get headerIconTint => onPrimary.withValues(alpha: 0.15);
  Color get headerIconBorder => onPrimary.withValues(alpha: 0.20);
  Color get headerButtonTint => onPrimary.withValues(alpha: 0.10);
  Color get headerSubtitle => onPrimary.withValues(alpha: 0.70);

  /// Routine reference derivatives. The default (crimson) palette returns the
  /// exact Stitch literals; every other theme derives the same semantic role
  /// from its own primary colour so only colours change across themes.
  Color get primarySoft => primary == StitchColors.primary
      ? StitchColors.routinePrimarySoft
      : Color.lerp(
          isDark ? surface : Colors.white,
          primary,
          isDark ? 0.20 : 0.08,
        )!;

  Color get primaryTint => primary == StitchColors.primary
      ? StitchColors.routinePrimaryTint
      : Color.lerp(
          isDark ? surface : Colors.white,
          primary,
          isDark ? 0.12 : 0.045,
        )!;

  Color get primaryLight => primary == StitchColors.primary
      ? StitchColors.routinePrimaryLight
      : Color.lerp(primary, Colors.white, 0.20)!;

  /// Activities reference derivatives. The default palette returns the exact
  /// Stitch literals; every other theme derives the same semantic role so the
  /// screen recolours without changing any geometry.
  Color get activitiesBackground => !isDark && primary == StitchColors.primary
      ? StitchColors.activitiesBackground
      : background;

  Color get activitiesPrimaryLight => primary == StitchColors.primary
      ? StitchColors.activitiesPrimaryLight
      : Color.lerp(
          isDark ? surface : Colors.white,
          primary,
          isDark ? 0.22 : 0.07,
        )!;

  /// Classes And Subjects reference derivatives. The default crimson palette
  /// returns the exact Material 3 token literals; other themes derive the same
  /// roles so the screen recolours without any layout change.
  Color get classesContainer => primary == StitchColors.primary
      ? StitchColors.surfaceContainerHigh
      : Color.lerp(background, primary, isDark ? 0.16 : 0.05)!;
  Color get classesLow => primary == StitchColors.primary
      ? StitchColors.surfaceContainerLow
      : Color.lerp(background, primary, isDark ? 0.10 : 0.03)!;
  Color get classesLowest => primary == StitchColors.primary
      ? StitchColors.surfaceContainerLowest
      : surface;
  Color get classesVariant => primary == StitchColors.primary
      ? StitchColors.onSurfaceVariantFixed
      : textMuted;
  Color get classesFixed => primary == StitchColors.primary
      ? StitchColors.primaryFixed
      : Color.lerp(surface, primary, isDark ? 0.28 : 0.14)!;
  Color get classesFixedText => primary == StitchColors.primary
      ? StitchColors.onSurfaceFixed
      : textStrong;
  Color get classesSecondaryFixed => primary == StitchColors.primary
      ? StitchColors.secondaryFixed
      : Color.lerp(surface, primary, isDark ? 0.26 : 0.12)!;
  Color get classesOnSecondaryFixed => primary == StitchColors.primary
      ? StitchColors.onSecondaryFixed
      : primaryDark;
  Color get classesOutlineVariant => primary == StitchColors.primary
      ? StitchColors.calendarOutlineVariant
      : Color.lerp(background, primary, isDark ? 0.12 : 0.14)!;

  /// Events reference derivatives. Default crimson returns the exact Tailwind
  /// literals; other themes resolve the same roles from their own palette.
  Color get eventsBackground => primary == StitchColors.primary
      ? StitchColors.eventsBackground
      : background;
  Color get eventsSoft => primary == StitchColors.primary
      ? StitchColors.eventsSoft
      : Color.lerp(background, primary, isDark ? 0.14 : 0.04)!;
  Color get eventsInk =>
      primary == StitchColors.primary ? StitchColors.slate800 : textStrong;
  Color get eventsMuted =>
      primary == StitchColors.primary ? StitchColors.slate500 : textMuted;
  Color get eventsFaint => primary == StitchColors.primary
      ? StitchColors.slate400
      : (isDark ? textMuted : StitchColors.slate400);
  Color get eventsBorder =>
      primary == StitchColors.primary ? StitchColors.slate200 : border;
  Color get eventsDarkPrimary =>
      primary == StitchColors.primary ? StitchColors.eventsDark : primaryDark;

  /// Student Portal derivatives. Only colour roles change across themes.
  Color get portalSurface =>
      primary == StitchColors.primary ? StitchColors.surface : surface;
  Color get portalBackground =>
      primary == StitchColors.primary ? StitchColors.background : background;
  Color get portalContainer => primary == StitchColors.primary
      ? StitchColors.surfaceContainerLowest
      : (isDark ? surface : Colors.white);
  Color get portalSoftContainer => primary == StitchColors.primary
      ? StitchColors.surfaceContainerLow
      : Color.lerp(background, primary, isDark ? 0.08 : 0.025)!;
  Color get portalFixed => primary == StitchColors.primary
      ? StitchColors.primaryFixed
      : Color.lerp(surface, primary, isDark ? 0.28 : 0.14)!;
  Color get portalOnFixed => primary == StitchColors.primary
      ? StitchColors.onSecondaryFixed
      : (isDark ? onPrimary : primaryDark);
  Color get portalChip => primary == StitchColors.primary
      ? StitchColors.surfaceContainer
      : Color.lerp(background, primary, isDark ? 0.14 : 0.045)!;
  Color get portalUrgentBackground => primary == StitchColors.primary
      ? StitchColors.calendarTertiaryFixed
      : Color.lerp(surface, accent, isDark ? 0.28 : 0.14)!;
  Color get portalUrgentForeground => primary == StitchColors.primary
      ? StitchColors.calendarOnTertiaryFixedVariant
      : accent;

  /// Holidays reference derivatives. The default crimson palette returns the
  /// reference Material 3 literals; other themes resolve the same colour roles
  /// without touching layout or typography.
  Color get holidaysHeaderBg => primary == StitchColors.primary
      ? StitchColors.calendarPrimaryContainer
      : Color.lerp(primary, Colors.white, 0.12)!;
  Color get holidaysCanvas =>
      primary == StitchColors.primary ? StitchColors.background : background;
  Color get holidaysCard => primary == StitchColors.primary
      ? StitchColors.surfaceContainerLowest
      : surface;
  Color get holidaysSoft => primary == StitchColors.primary
      ? StitchColors.surfaceContainerLow
      : Color.lerp(background, primary, isDark ? 0.08 : 0.025)!;
  Color get holidaysChip => primary == StitchColors.primary
      ? StitchColors.surfaceContainer
      : Color.lerp(background, primary, isDark ? 0.14 : 0.045)!;
  Color get holidaysHigh => primary == StitchColors.primary
      ? StitchColors.surfaceContainerHigh
      : Color.lerp(background, primary, isDark ? 0.20 : 0.075)!;
  Color get holidaysOutline => primary == StitchColors.primary
      ? StitchColors.calendarOutlineVariant
      : border;
  Color get holidaysInk => primary == StitchColors.primary
      ? StitchColors.onSurfaceFixed
      : textStrong;
  Color get holidaysMuted => primary == StitchColors.primary
      ? StitchColors.onSurfaceVariantFixed
      : textMuted;
  Color get holidaysErrorBackground => primary == StitchColors.primary
      ? StitchColors.holidaysErrorContainer
      : Color.lerp(surface, StitchColors.holidaysError, isDark ? 0.30 : 0.12)!;
  Color get holidaysErrorForeground => primary == StitchColors.primary
      ? StitchColors.holidaysOnErrorContainer
      : (isDark ? Colors.white : StitchColors.holidaysError);
  Color get holidaysAmberInk => primary == StitchColors.primary
      ? StitchColors.holidaysTertiaryContainer
      : (isDark ? accent : primaryDark);

  /// Student Profile reference derivatives. The default crimson palette
  /// returns the exact Material 3 tokens; other themes resolve the identical
  /// roles, so only colours change across themes.
  Color get profileHeaderBg => holidaysHeaderBg;
  Color get profileCanvas => holidaysCanvas;
  Color get profileCard => holidaysCard;
  Color get profileLow => holidaysSoft;
  Color get profileChip => holidaysChip;
  Color get profileHigh => holidaysHigh;
  Color get profileInk => holidaysInk;
  Color get profileMuted => holidaysMuted;
  Color get profileFaint => primary == StitchColors.primary
      ? StitchColors.calendarOutline
      : textMuted;
  Color get profileDivider => primary == StitchColors.primary
      ? StitchColors.calendarSurfaceVariant
      : border;
  Color get profileContainerInk => holidaysHeaderBg;
  Color get profileErrorBg => holidaysErrorBackground;
  Color get profileErrorInk => holidaysErrorForeground;
  Color get profileSecondaryContainer => primary == StitchColors.primary
      ? StitchColors.calendarSecondaryContainer
      : Color.lerp(surface, secondary, isDark ? 0.45 : 0.55)!;
  Color get profileOnSecondaryContainer => primary == StitchColors.primary
      ? StitchColors.calendarOnSecondaryContainer
      : onPrimary;
  Color get profileSecondaryFixedInk => primary == StitchColors.primary
      ? StitchColors.onSecondaryFixed
      : primaryDark;
  Color get profilePrimaryFixedInk => primary == StitchColors.primary
      ? StitchColors.profileOnPrimaryFixed
      : primaryDark;
  Color get profileGlow => primary == StitchColors.primary
      ? StitchColors.secondaryFixed
      : Color.lerp(surface, secondary, 0.35)!;
  Color get profileGlowAlt => primary == StitchColors.primary
      ? StitchColors.primaryFixed
      : Color.lerp(surface, primary, 0.18)!;

  /// Fee And Accounts reference derivatives. The default crimson palette
  /// returns the exact Material 3 / Tailwind literals; other themes resolve the
  /// same roles so only colours change across themes.
  Color get feesHeaderBg => holidaysHeaderBg;
  Color get feesCanvas => holidaysCanvas;
  Color get feesCard => holidaysCard;
  Color get feesLow => holidaysSoft;
  Color get feesChip => holidaysChip;
  Color get feesHigh => holidaysHigh;
  Color get feesInk => holidaysInk;
  Color get feesMuted => holidaysMuted;
  Color get feesFaint => profileFaint;
  Color get feesDivider => profileDivider;
  Color get feesErrorBg => holidaysErrorBackground;
  Color get feesErrorInk => holidaysErrorForeground;
  Color get feesSecondaryContainer => profileSecondaryContainer;
  Color get feesPrimaryInk => holidaysHeaderBg;
  Color get feesSecondaryInk => primary == StitchColors.primary
      ? StitchColors.calendarSecondary
      : Color.lerp(primary, Colors.white, 0.25)!;
  Color get feesHeaderInk => primary == StitchColors.primary
      ? StitchColors.feesOnPrimaryContainer
      : Color.lerp(onPrimary, primary, isDark ? 0.22 : 0.32)!;
  Color get feesFixedDim => primary == StitchColors.primary
      ? StitchColors.holidaysPrimaryFixedDim
      : Color.lerp(onPrimary, primary, 0.28)!;
  Color get feesFixedTint => primary == StitchColors.primary
      ? StitchColors.primaryFixed
      : Color.lerp(surface, primary, isDark ? 0.28 : 0.14)!;
  Color get feesBadgeBg => primary == StitchColors.primary
      ? StitchColors.secondaryFixed
      : Color.lerp(surface, primary, isDark ? 0.28 : 0.14)!;
  Color get feesBadgeInk => primary == StitchColors.primary
      ? StitchColors.onSecondaryFixed
      : primaryDark;

  /// Homework & Classwork reference derivatives. The default crimson palette
  /// returns the exact Tailwind literals; other themes resolve the same roles
  /// from their own palette so the screen recolours without changing geometry.
  Color get homeworkCanvas => primary == StitchColors.primary
      ? StitchColors.homeworkWarmBg
      : background;
  Color get homeworkHeaderBackground {
    if (primary == StitchColors.primary) return primary;
    return isDark ? Color.lerp(primary, Colors.black, 0.20)! : primary;
  }

  Color get homeworkSwitcherBackground => primary == StitchColors.primary
      ? StitchColors.homeworkCrimson900.withValues(alpha: 0.60)
      : Color.lerp(
          Colors.black,
          primary,
          isDark ? 0.45 : 0.20,
        )!.withValues(alpha: 0.60);
  Color get homeworkBorder => primary == StitchColors.primary
      ? StitchColors.homeworkCrimson100.withValues(alpha: 0.60)
      : border;
  Color get homeworkCardBorder => primary == StitchColors.primary
      ? StitchColors.homeworkCrimson100.withValues(alpha: 0.70)
      : border;
  Color get homeworkSoftTint => primary == StitchColors.primary
      ? StitchColors.homeworkCrimson50
      : (isDark
            ? Color.lerp(surface, primary, 0.22)!
            : Color.lerp(Colors.white, primary, 0.04)!);
  Color get homeworkInk => primary == StitchColors.primary
      ? StitchColors.homeworkStone800
      : textStrong;
  Color get homeworkMuted => primary == StitchColors.primary
      ? StitchColors.homeworkStone500
      : textMuted;
  Color get homeworkFaint => primary == StitchColors.primary
      ? StitchColors.homeworkStone400
      : (isDark ? textMuted : StitchColors.homeworkStone400);
  Color get homeworkDivider => primary == StitchColors.primary
      ? StitchColors.homeworkStone100
      : (isDark ? border : StitchColors.homeworkStone100);

  /// Home dashboard overview-card derivatives. Crimson light mode returns the
  /// exact dashboard literals; every other theme (including dark mode) resolves
  /// the same roles from the active palette without changing any geometry.
  Color get attendanceCardBackground =>
      primary == StitchColors.primary && !isDark
          ? StitchColors.attendanceOverviewBackground
          : secondary;
  Color get attendanceCardBorder =>
      primary == StitchColors.primary && !isDark
          ? StitchColors.attendanceOverviewBorder
          : Color.lerp(
              isDark ? surface : background,
              primary,
              isDark ? 0.26 : 0.16,
            )!;
  Color get attendanceCardAccent => primary == StitchColors.primary
      ? (isDark ? primaryLight : StitchColors.primary)
      : (isDark ? primaryLight : primary);
  Color get attendanceCardDecoration =>
      primary == StitchColors.primary && !isDark
          ? StitchColors.attendanceOverviewDecoration
          : primary.withValues(alpha: isDark ? 0.18 : 0.10);
  Color get attendanceCardWave =>
      primary == StitchColors.primary && !isDark
          ? StitchColors.attendanceOverviewWave
          : Color.lerp(
              isDark ? surface : secondary,
              primary,
              isDark ? 0.26 : 0.12,
            )!;
  Color get attendanceProgressTrack =>
      primary == StitchColors.primary && !isDark
          ? StitchColors.attendanceProgressTrack
          : Color.lerp(
              isDark ? surface : secondary,
              primary,
              isDark ? 0.32 : 0.18,
            )!;
  Color get attendanceCardDivider =>
      primary == StitchColors.primary && !isDark
          ? StitchColors.attendanceOverviewDivider
          : Color.lerp(
              isDark ? surface : secondary,
              primary,
              isDark ? 0.24 : 0.14,
            )!;

  Color get feeOverviewCardBackground =>
      primary == StitchColors.primary && !isDark
          ? StitchColors.feeOverviewBackground
          : secondary;
  Color get feeOverviewCardBorder =>
      primary == StitchColors.primary && !isDark
          ? StitchColors.feeOverviewBorder
          : Color.lerp(
              isDark ? surface : background,
              primary,
              isDark ? 0.26 : 0.16,
            )!;
  Color get feeOverviewCardAccent => primary == StitchColors.primary
      ? StitchColors.feeOverviewAccent
      : (isDark ? primaryLight : primary);
  Color get feeOverviewCardDecoration =>
      primary == StitchColors.primary && !isDark
          ? StitchColors.feeOverviewDecoration
          : primary.withValues(alpha: isDark ? 0.18 : 0.10);
  Color get feeOverviewCardDivider =>
      primary == StitchColors.primary && !isDark
          ? StitchColors.feeOverviewDivider
          : Color.lerp(
              isDark ? surface : secondary,
              primary,
              isDark ? 0.24 : 0.14,
            )!;
}

/// Typography scale. Sizes, weights and line-heights come from the Tailwind
/// classes in the Stitch HTML (translated 1:1 into logical pixels).
abstract final class AppTypography {
  static const String family = 'PlusJakartaSans';

  static const TextStyle _base = TextStyle(
    fontFamily: family,
    color: StitchColors.textPrimary,
    decoration: TextDecoration.none,
  );

  // Header.
  static const TextStyle headerTitle = TextStyle(
    fontFamily: family,
    fontSize: 19,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.475,
    height: 1.1,
  );
  static const TextStyle headerSubtitle = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.0,
    height: 1.2,
  );

  // Greeting card.
  static const TextStyle greetingName = TextStyle(
    fontFamily: family,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.425,
    height: 1.25,
  );
  static const TextStyle greetingMeta = TextStyle(
    fontFamily: family,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 1.25,
  );

  // Progress banner.
  static const TextStyle progressEyebrow = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.0,
    height: 1.2,
  );
  static const TextStyle progressTitle = TextStyle(
    fontFamily: family,
    fontSize: 21,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.525,
    height: 1.2,
  );
  static const TextStyle progressBody = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.375,
  );

  // Section headers and quick actions.
  static const TextStyle sectionTitle = TextStyle(
    fontFamily: family,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.375,
    height: 1.25,
  );
  static const TextStyle sectionEyebrow = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.1,
    height: 1.25,
  );
  static const TextStyle actionLabel = TextStyle(
    fontFamily: family,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 1.25,
  );
  static const TextStyle cardHeading = TextStyle(
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    height: 1.25,
  );

  // Class rows.
  static const TextStyle classNumber = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.0,
  );
  static const TextStyle classTitle = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.375,
  );
  static const TextStyle classMeta = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.25,
  );
  static const TextStyle dateChip = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );

  // Notice card.
  static const TextStyle linkLabel = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );
  static const TextStyle noticeTitle = TextStyle(
    fontFamily: family,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );
  static const TextStyle noticeMeta = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.25,
  );
  static const TextStyle noticeBody = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.625,
  );

  // Bottom navigation.
  static const TextStyle navLabel = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.0,
  );
  static const TextStyle navLabelActive = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    height: 1.0,
  );

  // Generic body styles used across the secondary tabs and sheets.
  static const TextStyle bodySmall = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: family,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );
  static const TextStyle labelSmall = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const TextStyle titleSmall = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.3,
  );
  static const TextStyle titleMedium = TextStyle(
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    height: 1.25,
  );

  // Routine reference typography (text-[..] utilities from the Stitch HTML).
  static const TextStyle routineStatus = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    height: 1.33,
  );
  static const TextStyle routineHeaderTitle = TextStyle(
    fontFamily: family,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.4,
  );
  static const TextStyle routinePill = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.25,
  );
  static const TextStyle routineDayKey = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 1.2,
  );
  static const TextStyle routineDateNumber = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const TextStyle routineDayHeading = TextStyle(
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    height: 1.25,
  );
  static const TextStyle routineCardTitle = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );
  static const TextStyle routineCardMeta = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.25,
  );
  static const TextStyle routineCardTeacher = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.25,
  );
  static const TextStyle routineTiny = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.2,
  );
  static const TextStyle routineBreak = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.25,
  );
  static const TextStyle routineNavLabel = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 1.2,
  );
  static const TextStyle routineNavLabelActive = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const TextStyle routineSheetTitle = TextStyle(
    fontFamily: family,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const TextStyle routineActionLabel = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );

  // School Calendar reference typography (tailwind.config fontSize scale).
  static const TextStyle calendarHeadlineSm = TextStyle(
    fontFamily: family,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.45,
    height: 24 / 18,
  );
  static const TextStyle calendarBodySm = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
  );
  static const TextStyle calendarBodyMd = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
  );
  static const TextStyle calendarLabelSm = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 14 / 10,
  );
  static const TextStyle calendarLabelMd = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
  );
  static const TextStyle calendarLabelLg = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 18 / 14,
  );
  static const TextStyle calendarDayNumber = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.0,
  );

  // Activities reference typography (text-[..] utilities from its HTML).
  static const TextStyle activitiesStatus = TextStyle(
    fontFamily: family,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    height: 1.2,
  );
  static const TextStyle activitiesNavTitle = TextStyle(
    fontFamily: family,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.4,
  );
  static const TextStyle activitiesChip = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.33,
  );
  static const TextStyle activitiesChipActive = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.33,
  );
  static const TextStyle activitiesChipBadge = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 1.0,
  );
  static const TextStyle activitiesBadge = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 1.0,
  );
  static const TextStyle activitiesCardTitle = TextStyle(
    fontFamily: family,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    height: 1.375,
  );
  static const TextStyle activitiesCardMeta = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.33,
  );
  static const TextStyle activitiesCardMetaSmall = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.33,
  );
  static const TextStyle activitiesEmptyTitle = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.3,
  );
  static const TextStyle activitiesInfoLabel = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.2,
    height: 1.4,
  );
  static const TextStyle activitiesInfoValue = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );
  static const TextStyle activitiesInfoSub = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );
  static const TextStyle activitiesCoordinatorLabel = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );
  static const TextStyle activitiesCoordinatorContact = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.35,
  );
  static const TextStyle activitiesSectionHeading = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.4,
    height: 1.33,
  );
  static const TextStyle activitiesBody = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.625,
  );
  static const TextStyle activitiesHighlight = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.35,
  );
  static const TextStyle activitiesButton = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.33,
  );
  static const TextStyle activitiesNavLabel = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 1.2,
  );
  static const TextStyle activitiesNavLabelActive = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );

  // Classes And Subjects reference typography (fontSize config in the HTML).
  static const TextStyle classesHeadlineSm = TextStyle(
    fontFamily: family,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    height: 24 / 18,
  );
  static const TextStyle classesHeadlineMd = TextStyle(
    fontFamily: family,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 28 / 20,
  );
  static const TextStyle classesSubjectTitle = TextStyle(
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 20 / 16,
  );
  static const TextStyle classesLabelLg = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 18 / 14,
  );
  static const TextStyle classesLabelMd = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
  );
  static const TextStyle classesLabelSm = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 14 / 10,
  );
  static const TextStyle classesBodySm = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
  );
  static const TextStyle classesBodyXs = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 15 / 11,
  );
  static const TextStyle classesMetric = TextStyle(
    fontFamily: family,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );

  // Events reference typography (text-[..] utilities in its HTML).
  static const TextStyle eventsTitle = TextStyle(
    fontFamily: family,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.2,
  );
  static const TextStyle eventsHeroEyebrow = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );
  static const TextStyle eventsHeroTitle = TextStyle(
    fontFamily: family,
    fontSize: 20,
    fontWeight: FontWeight.w800,
    height: 1.15,
  );
  static const TextStyle eventsSectionTitle = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    height: 1.3,
  );
  static const TextStyle eventsCardTitle = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );
  static const TextStyle eventsMeta = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.35,
  );
  static const TextStyle eventsMetaSmall = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.35,
  );
  static const TextStyle eventsBadge = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const TextStyle eventsBadgeStrong = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const TextStyle eventsChip = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const TextStyle eventsButton = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const TextStyle eventsPrimaryButton = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const TextStyle eventsNavLabel = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 1.2,
  );
  static const TextStyle eventsBody = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  // Student Portal reference typography.
  static const TextStyle portalAppName = TextStyle(
    fontFamily: family,
    fontSize: 19,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.6,
    height: 1.2,
  );
  static const TextStyle portalAppSubtitle = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.6,
    height: 1.2,
  );
  static const TextStyle portalSectionTitle = TextStyle(
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    height: 1.25,
  );
  static const TextStyle portalNoticeTitle = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );
  static const TextStyle portalPill = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );
  static const TextStyle portalNavLabel = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.2,
  );
  static const TextStyle portalBody = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.65,
  );
  static const TextStyle portalBadge = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const TextStyle portalMeta = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );
  static const TextStyle portalButton = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );

  // Holidays reference typography (the tailwind.config fontSize scale).
  static const TextStyle holidaysTitle = TextStyle(
    fontFamily: family,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.4,
    height: 24 / 18,
  );
  static const TextStyle holidaysCardTitle = TextStyle(
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 22 / 16,
  );
  static const TextStyle holidaysModalTitle = TextStyle(
    fontFamily: family,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 28 / 20,
  );
  static const TextStyle holidaysBadge = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 14 / 10,
  );
  static const TextStyle holidaysLabel = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 18 / 14,
  );
  static const TextStyle holidaysBody = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
  );
  static const TextStyle holidaysSmall = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
  );
  static const TextStyle holidaysNavLabel = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 14 / 10,
  );

  // Student Profile reference typography (the same Material 3 fontSize scale).
  static const TextStyle profileHeadlineSm = holidaysTitle;
  static const TextStyle profileHeadlineMd = holidaysModalTitle;
  static const TextStyle profileLabelLg = holidaysLabel;
  static const TextStyle profileLabelSm = holidaysBadge;
  static const TextStyle profileBodyMd = holidaysBody;
  static const TextStyle profileBodySm = holidaysSmall;
  static const TextStyle profileLabelMd = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
  );

  // Fee And Accounts reference typography (the same fontSize scale).
  static const TextStyle feesTitle = holidaysTitle;
  static const TextStyle feesLabelLarge = holidaysLabel;
  static const TextStyle feesLabelMedium = profileLabelMd;
  static const TextStyle feesLabelSmall = holidaysBadge;
  static const TextStyle feesBodyMedium = holidaysBody;
  static const TextStyle feesBodySmall = holidaysSmall;
  static const TextStyle feesNavLabel = holidaysNavLabel;
  static const TextStyle feesAmount = TextStyle(
    fontFamily: family,
    fontSize: 30,
    fontWeight: FontWeight.w700,
    height: 32 / 30,
  );
  static const TextStyle feesReceiptWatermark = TextStyle(
    fontFamily: family,
    fontSize: 56,
    fontWeight: FontWeight.w700,
    letterSpacing: 6,
  );

  // Appearance & Theme Settings screen. These mirror the Tailwind fontSize
  // entries verbatim: headline-sm 18/24 w600, label-lg 14/18 w600,
  // label-md 12/16 w600, label-sm 10/14 w700, body-md 14/20 w400 and
  // body-sm 12/16 w400.
  static const TextStyle appearanceTitle = TextStyle(
    fontFamily: family,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
  );
  static const TextStyle appearanceLabelLarge = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 18 / 14,
  );
  static const TextStyle appearanceLabelMedium = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
  );
  static const TextStyle appearanceLabelSmall = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 14 / 10,
  );
  static const TextStyle appearanceBodyMedium = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
  );
  static const TextStyle appearanceBodySmall = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
  );

  // Homework & Classwork reference typography (text-[..] utilities from the
  // supplied HTML, translated 1:1 into logical pixels).
  static const TextStyle homeworkStatusTime = TextStyle(
    fontFamily: family,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    height: 16 / 13,
  );
  static const TextStyle homeworkHeaderTitle = TextStyle(
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 24 / 16,
  );
  static const TextStyle homeworkHeaderSubtitle = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 16 / 11,
  );
  static const TextStyle homeworkModeActive = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 16 / 12,
  );
  static const TextStyle homeworkModeInactive = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
  );
  static const TextStyle homeworkDateTitle = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 16 / 12,
  );
  static const TextStyle homeworkDayKey = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 14 / 10,
  );
  static const TextStyle homeworkDayNumber = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
  );
  static const TextStyle homeworkPill = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 14 / 11,
  );
  static const TextStyle homeworkPillActive = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    height: 14 / 11,
  );
  static const TextStyle homeworkBadge = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.55,
    height: 14 / 11,
  );
  static const TextStyle homeworkStatusBadge = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 14 / 11,
  );
  static const TextStyle homeworkCardTitle = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 20 / 14,
  );
  static const TextStyle homeworkDescription = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
  );
  static const TextStyle homeworkMeta = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 14 / 11,
  );
  static const TextStyle homeworkRemark = TextStyle(
    fontFamily: family,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );
  static const TextStyle homeworkFooter = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
  );
  static const TextStyle homeworkAction = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 16 / 12,
  );
  static const TextStyle homeworkModalTitle = TextStyle(
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 24 / 16,
  );
  static const TextStyle homeworkModalLabel = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.5,
    height: 16 / 12,
  );
  static const TextStyle homeworkModalBody = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );
  static const TextStyle homeworkNavLabel = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 14 / 10,
  );
  static const TextStyle homeworkNavLabelActive = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 14 / 10,
  );
  static const TextStyle homeworkEmptyTitle = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 20 / 14,
  );

  /// The [_base] declaration is kept so the family/colour contract is explicit
  /// and analyzers do not flag the shared defaults as dead code.
  static TextStyle get base => _base;
}

/// Spacing scale (logical pixels) taken from the Tailwind utilities in use.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double tiny = 6; // gap-1.5 / py-1.5 in the Stitch markup
  static const double sm = 8;
  static const double compact = 10; // space-y-2.5 / p-2.5 in the Stitch markup
  static const double md = 12;
  static const double section = 14; // gap-3.5 between home sections
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double screenHorizontal = 16; // px-4
  static const double contentMaxWidth = 448; // max-w-md
  static const double headerHeight = 100; // h-11 + h-14 (content; add status bar inset at runtime)
  static const double headerTopOffset = 114; // pt-[114px] on every tab view
  static const double bottomNavHeight = 72; // h-18, comfortable touch targets + labels
  static const double bottomContentInset = 104; // pb for scroll content above bottom nav
  /// Minimum accessible hit target for icon-only controls.
  static const double touchTarget = 44;
}

abstract final class AppRadii {
  static const double sm = 8;
  static const double md = 12; // rounded-xl
  static const double lg = 16; // rounded-2xl in the Tailwind config
  static const double xl = 20; // rounded-2xl (1.25rem)
  static const double sheet = 24; // rounded-t-3xl
  static const double pill = 999;
}

abstract final class AppShadows {
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x08000000), // rgba(0,0,0,0.03)
      blurRadius: 12,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> action = [
    BoxShadow(
      color: Color(0x05000000), // rgba(0,0,0,0.02)
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> header = [
    BoxShadow(
      color: Color(0x2E7B1123), // rgba(123,17,35,0.18)
      blurRadius: 24,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> bottomNav = [
    BoxShadow(
      color: Color(0x0A000000), // rgba(0,0,0,0.04)
      blurRadius: 20,
      offset: Offset(0, -4),
    ),
  ];

  static const List<BoxShadow> progressBanner = [
    BoxShadow(
      color: Color(0x387B1123), // rgba(123,17,35,0.22)
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  // School Calendar reference shadows (shadow-md / shadow-[..] utilities).
  static const List<BoxShadow> calendarHeader = [
    BoxShadow(
      color: Color(0x1F7B1123), // rgba(123,17,35,0.12)
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> calendarCard = [
    BoxShadow(
      color: Color(0x0F7B1123), // rgba(123,17,35,0.06)
      blurRadius: 20,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> calendarEventCard = [
    BoxShadow(
      color: Color(0x0D7B1123), // rgba(123,17,35,0.05)
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> calendarBento = [
    BoxShadow(
      color: Color(0x0A7B1123), // rgba(123,17,35,0.04)
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> calendarEmpty = [
    BoxShadow(
      color: Color(0x087B1123), // rgba(123,17,35,0.03)
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> calendarNav = [
    BoxShadow(
      color: Color(0x0F7B1123), // rgba(123,17,35,0.06)
      blurRadius: 20,
      offset: Offset(0, -4),
    ),
  ];
  static const List<BoxShadow> calendarSheet = [
    BoxShadow(
      color: Color(0x40000000), // shadow-2xl
      blurRadius: 50,
      spreadRadius: -12,
      offset: Offset(0, 25),
    ),
  ];
  static const List<BoxShadow> calendarPrimaryButton = [
    BoxShadow(
      color: Color(0x66000000), // shadow-md
      blurRadius: 6,
      offset: Offset(0, 4),
    ),
  ];

  // Classes And Subjects reference shadows (arbitrary shadow-[..] utilities).
  static const List<BoxShadow> classesHeader = [
    BoxShadow(
      color: Color(0x267B1123), // rgba(123,17,35,0.15)
      blurRadius: 20,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> classesCard = [
    BoxShadow(
      color: Color(0x0A7B1123), // rgba(123,17,35,0.04)
      blurRadius: 12,
      offset: Offset(0, 2),
    ),
  ];
  static const List<BoxShadow> classesPanel = [
    BoxShadow(
      color: Color(0x0D7B1123), // rgba(123,17,35,0.05)
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> classesFeature = [
    BoxShadow(
      color: Color(0x0F7B1123), // rgba(123,17,35,0.06)
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> classesNav = [
    BoxShadow(
      color: Color(0x147B1123), // rgba(123,17,35,0.08)
      blurRadius: 24,
      offset: Offset(0, -4),
    ),
  ];

  // Events reference shadows: shadow-card-subtle and shadow-sheet.
  static const List<BoxShadow> eventsCard = [
    BoxShadow(
      color: Color(0x127B1123), // rgba(123,17,35,0.07)
      blurRadius: 18,
      offset: Offset(0, 4),
      spreadRadius: -2,
    ),
    BoxShadow(
      color: Color(0x0A000000), // rgba(0,0,0,0.04)
      blurRadius: 6,
      offset: Offset(0, 2),
      spreadRadius: -1,
    ),
  ];
  static const List<BoxShadow> eventsSheet = [
    BoxShadow(
      color: Color(0x47000000), // rgba(0,0,0,0.28)
      blurRadius: 40,
      offset: Offset(0, -10),
    ),
  ];

  // Student Portal reference shadows.
  static const List<BoxShadow> portalHeader = [
    BoxShadow(
      color: Color(0x2E7B1123), // rgba(123,17,35,0.18)
      blurRadius: 24,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> portalNav = [
    BoxShadow(
      color: Color(0x0A000000), // rgba(0,0,0,0.04)
      blurRadius: 20,
      offset: Offset(0, -4),
    ),
  ];

  // Holidays reference shadows.
  static const List<BoxShadow> holidaysHeader = [
    BoxShadow(
      color: Color(0x267B1123), // rgba(123,17,35,0.15)
      blurRadius: 20,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> holidaysHero = [
    BoxShadow(
      color: Color(0x2E7B1123), // rgba(123,17,35,0.18)
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];
  static const List<BoxShadow> holidaysCard = [
    BoxShadow(
      color: Color(0x0D7B1123), // rgba(123,17,35,0.05)
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> holidaysNav = [
    BoxShadow(
      color: Color(0x0F7B1123), // rgba(123,17,35,0.06)
      blurRadius: 20,
      offset: Offset(0, -4),
    ),
  ];

  // Student Profile reference shadows.
  static const List<BoxShadow> profileHeader = [
    BoxShadow(
      color: Color(0x1F7B1123), // rgba(123,17,35,0.12)
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> profileCard = [
    BoxShadow(
      color: Color(0x0F7B1123), // rgba(123,17,35,0.06)
      blurRadius: 20,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> profileSection = [
    BoxShadow(
      color: Color(0x0D7B1123), // rgba(123,17,35,0.05)
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> profileNav = [
    BoxShadow(
      color: Color(0x147B1123), // rgba(123,17,35,0.08)
      blurRadius: 24,
      offset: Offset(0, -4),
    ),
  ];

  // Fee And Accounts reference shadows (header, hero, cards, nav and sheet).
  static const List<BoxShadow> feesHeader = [
    BoxShadow(
      color: Color(0x2E7B1123), // rgba(123,17,35,0.18)
      blurRadius: 20,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> feesHero = [
    BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
    BoxShadow(color: Color(0x19000000), blurRadius: 4, offset: Offset(0, 2)),
  ];
  static const List<BoxShadow> feesCard = [
    BoxShadow(color: Color(0x0D000000), blurRadius: 2, offset: Offset(0, 1)),
  ];
  static const List<BoxShadow> feesNav = [
    BoxShadow(
      color: Color(0x147B1123), // rgba(123,17,35,0.08)
      blurRadius: 24,
      offset: Offset(0, -4),
    ),
  ];
  static const List<BoxShadow> feesSheet = [
    BoxShadow(color: Color(0x1A000000), blurRadius: 25, offset: Offset(0, 20)),
    BoxShadow(color: Color(0x19000000), blurRadius: 10, offset: Offset(0, 8)),
  ];

  // Routine reference shadows: shadow-card, shadow-sm, shadow-nav,
  // shadow-sheet and the toast's shadow-xl, in the same order.
  static const List<BoxShadow> routineCard = [
    BoxShadow(
      color: Color(0x0D7B1123), // rgba(123,17,35,0.05)
      blurRadius: 10,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> routineHeader = [
    BoxShadow(
      color: Color(0x0D000000), // rgba(0,0,0,0.05)
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
  ];

  static const List<BoxShadow> routineNav = [
    BoxShadow(
      color: Color(0x0A000000), // rgba(0,0,0,0.04)
      blurRadius: 15,
      offset: Offset(0, -3),
    ),
  ];

  static const List<BoxShadow> routineSheet = [
    BoxShadow(
      color: Color(0x2E000000), // rgba(0,0,0,0.18)
      blurRadius: 28,
      offset: Offset(0, -8),
    ),
  ];

  static const List<BoxShadow> routineToast = [
    BoxShadow(color: Color(0x33000000), blurRadius: 20, offset: Offset(0, 4)),
  ];

  // Homework & Classwork reference shadows (shadow-md, shadow-card,
  // shadow-bottom-nav and shadow-2xl from the supplied HTML).
  static const List<BoxShadow> homeworkHeader = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 6,
      offset: Offset(0, 4),
      spreadRadius: -1,
    ),
    BoxShadow(
      color: Color(0x19000000),
      blurRadius: 4,
      offset: Offset(0, 2),
      spreadRadius: -2,
    ),
  ];
  static const List<BoxShadow> homeworkCard = [
    BoxShadow(
      color: Color(0x0D49101C), // rgba(73, 16, 28, 0.05)
      blurRadius: 12,
      offset: Offset(0, 2),
    ),
  ];
  static const List<BoxShadow> homeworkNav = [
    BoxShadow(
      color: Color(0x0F000000), // rgba(0, 0, 0, 0.06)
      blurRadius: 20,
      offset: Offset(0, -4),
    ),
  ];
  static const List<BoxShadow> homeworkSheet = [
    BoxShadow(
      color: Color(0x40000000), // rgba(0, 0, 0, 0.25)
      blurRadius: 50,
      spreadRadius: -12,
      offset: Offset(0, 25),
    ),
  ];
}

/// Helpers that keep raw Stitch colours readable at call sites.
extension StitchColorX on Color {
  Color withOpacityValue(double value) => withValues(alpha: value);
}

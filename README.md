# Guras EMS — Flutter

Native Flutter implementation of the Google Stitch mobile tab design. The Stitch HTML is the visual specification; every screen is rendered with Flutter widgets only (no WebView, no embedded HTML, no screenshots as screens).

## Run

```bash
flutter pub get
flutter run
```

## Verify

```bash
flutter analyze
flutter test
```

The rendered 390 × 1211 reference frame is checked into `test/goldens/home_390x1211.png` and verified by `flutter test`.

## Architecture

```
lib/
  main.dart                         App entry, theme scope, system UI styling
  core/
    design_system.dart              Colors, typography, spacing, radii, shadows
    theme/
      theme_controller.dart         Presets, light/dark/system, persistence
      app_theme.dart                ThemeData builder (colors are the only input)
    widgets/
      app_card.dart                 Standard Stitch surface card
      app_bottom_sheet.dart         Reusable modal sheet
      sheet_parts.dart              Shared sheet primitives + toast
  features/
    shell/                          Fixed header, bottom tabs, tab switching
    home/                           Home tab (sections + all modal contents)
    account/                        Account tab
    alerts/                         Alerts tab
    more/                           Modules tab + theme customization sheet
```

## Theme customization

Accessible from **More → Primary Color Theme**. Curated Stitch presets, live preview, light/dark/system modes, apply and reset. Settings persist via `shared_preferences` under the same `guras_theme_color` key used by the Stitch prototype. Theme changes only alter colors — no layout, typography, spacing, icon size or navigation value depends on the theme.

## Backend status

No backend existed in the project. All prototype alerts/download actions show honest feedback instead of fabricated data. Modules without a service integration state that explicitly. Connect repositories at the data layer (`lib/features/home/home_data.dart` is the current static source) without changing widget code.

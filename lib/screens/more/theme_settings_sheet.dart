import 'package:flutter/material.dart';

import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/sheet_parts.dart';

/// Global appearance sheet. Every control changes colour tokens only — no
/// layout, typography, spacing or icon-size value is read from here.
class ThemeSettingsSheet extends StatefulWidget {
  const ThemeSettingsSheet({super.key});

  @override
  State<ThemeSettingsSheet> createState() => _ThemeSettingsSheetState();
}

class _ThemeSettingsSheetState extends State<ThemeSettingsSheet> {
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final controller = AppThemeScope.controllerOf(context);
    final settings = controller.settings;
    final paletteForMode = controller.paletteFor(
      MediaQuery.platformBrightnessOf(context),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Live preview — gradient + sample button, reacts instantly.
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.xl),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [paletteForMode.primary, paletteForMode.primaryDark],
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'LIVE PREVIEW',
                    style: AppTypography.labelSmall.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Guras EMS',
                    style: AppTypography.headerTitle.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: paletteForMode.onPrimary,
                  borderRadius: BorderRadius.circular(AppRadii.sm),
                ),
                child: Text(
                  'Button',
                  style: AppTypography.bodySmall.copyWith(
                    color: paletteForMode.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),

        // Appearance mode.
        Text(
          'APPEARANCE',
          style: AppTypography.labelSmall.copyWith(color: palette.textMuted),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            for (final entry in AppBrightnessMode.values) ...[
              if (entry.index > 0) const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _ModeChip(
                  label: switch (entry) {
                    AppBrightnessMode.light => 'Light',
                    AppBrightnessMode.dark => 'Dark',
                    AppBrightnessMode.system => 'System',
                  },
                  icon: switch (entry) {
                    AppBrightnessMode.light => Icons.light_mode_outlined,
                    AppBrightnessMode.dark => Icons.dark_mode_outlined,
                    AppBrightnessMode.system => Icons.brightness_auto_outlined,
                  },
                  selected: settings.mode == entry,
                  onTap: () => controller.setMode(entry),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.lg),

        // Predefined palettes.
        Text(
          'COLOR THEMES',
          style: AppTypography.labelSmall.copyWith(color: palette.textMuted),
        ),
        const SizedBox(height: AppSpacing.sm),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: AppSpacing.sm,
          crossAxisSpacing: AppSpacing.sm,
          childAspectRatio: 3.1,
          children: [
            for (final item in kThemePresets)
              _PresetChip(
                label: item.label,
                color: item.primary,
                selected: settings.presetKey == item.key,
                onTap: () => controller.setPreset(item.key),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),

        SheetPrimaryButton(
          label: 'Apply Theme',
          icon: Icons.check,
          onPressed: () {
            Navigator.of(context).pop();
            showStitchToast(context, 'Theme applied to all screens');
          },
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => controller.reset(),
            icon: const Icon(Icons.restore_outlined, size: 16),
            label: const Text('Reset to Original Design'),
            style: OutlinedButton.styleFrom(
              foregroundColor: palette.primary,
              side: BorderSide(color: palette.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadii.md),
              ),
              textStyle: const TextStyle(
                fontFamily: AppTypography.family,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? palette.primary : palette.secondary,
            borderRadius: BorderRadius.circular(AppRadii.md),
            border: Border.all(
              color: selected ? palette.primary : palette.border,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 18,
                color: selected ? palette.onPrimary : palette.primary,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: AppTypography.bodySmall.copyWith(
                  color: selected ? palette.onPrimary : palette.textMuted,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(AppRadii.md),
            border: Border.all(
              color: selected ? palette.primary : palette.border,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(color: palette.border),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: AppTypography.bodySmall.copyWith(
                    color: palette.textStrong,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (selected)
                Icon(Icons.check_circle, size: 16, color: palette.primary),
            ],
          ),
        ),
      ),
    );
  }
}

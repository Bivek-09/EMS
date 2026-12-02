import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../more/theme_settings_sheet.dart';
import '../portal_data.dart';

/// More tab: module grid plus the appearance settings row.
class PortalMoreView extends StatelessWidget {
  const PortalMoreView({super.key, required this.onOpenActivities});

  final VoidCallback onOpenActivities;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final settings = AppThemeScope.controllerOf(context).settings;
    final themeLabel =
        kThemePresets
            .where((preset) => preset.key == settings.presetKey)
            .cast<ThemePreset?>()
            .firstOrNull
            ?.label ??
        'Crimson Red';

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'All Modules & Settings',
                style: AppTypography.portalSectionTitle.copyWith(
                  color: palette.textStrong,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'v2.4.1',
              style: AppTypography.portalMeta.copyWith(
                color: StitchColors.slate400,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.42,
          children: [
            for (final module in PortalData.modules)
              _ModuleCard(
                module: module,
                palette: palette,
                onTap: () => _onModuleTap(context, module),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: palette.portalContainer,
            border: Border.all(color: palette.border),
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'APPEARANCE',
                style: AppTypography.labelSmall.copyWith(
                  color: palette.textMuted,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _openAppearance(context),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Primary Color Theme',
                            style: AppTypography.portalMeta.copyWith(
                              color: palette.textPrimary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Text(
                          themeLabel.toUpperCase(),
                          style: AppTypography.portalBadge.copyWith(
                            color: palette.primary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.chevron_right,
                          size: 16,
                          color: palette.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _openAppearance(BuildContext context) {
    showAppBottomSheet(
      context: context,
      title: 'Theme Customization',
      icon: Icons.palette_outlined,
      content: const ThemeSettingsSheet(),
    );
  }

  void _onModuleTap(BuildContext context, PortalModule module) {
    if (module.onOpenActivities) {
      onOpenActivities();
      return;
    }
    final palette = AppColors.of(context);
    showAppBottomSheet(
      context: context,
      title: module.title,
      icon: module.icon,
      content: Text(
        '${module.subtitle}. Detailed content will be available once the '
        'school service is connected.',
        style: AppTypography.portalMeta.copyWith(color: palette.textPrimary),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    required this.module,
    required this.palette,
    required this.onTap,
  });

  final PortalModule module;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: palette.portalContainer,
            border: Border.all(color: palette.border),
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(module.icon, size: 24, color: palette.primary),
              const SizedBox(height: 8),
              Text(
                module.title,
                style: AppTypography.titleSmall.copyWith(
                  color: palette.textStrong,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                module.subtitle,
                style: AppTypography.portalMeta.copyWith(
                  color: palette.textMuted,
                  fontSize: 11,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/design_system.dart';
import '../../core/navigation/app_modules.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/app_bottom_sheet.dart';
import '../../core/widgets/sheet_parts.dart';
import '../../main.dart';

/// Tab View 4 — More / all modules and settings.
class MoreScreen extends StatelessWidget {
  const MoreScreen({
    super.key,
    this.onOpenActivities,
    this.onOpenHolidays,
    this.onOpenFees,
  });

  /// When supplied by the shell, "Sports & Clubs" opens the Activities screen.
  final VoidCallback? onOpenActivities;

  /// When supplied by the shell, "Holidays" opens the native academic calendar.
  final VoidCallback? onOpenHolidays;

  /// When supplied by the shell, the "Fee And Accounts" module opens the native
  /// fee overview, invoices and payment reference screen.
  final VoidCallback? onOpenFees;

  /// Modules shown in the grid are registered once in [MoreModule]. Entries
  /// already covered by a Home dashboard shortcut (Routine, Homework, Notices,
  /// Attendance, Subjects, Events, Calendar, Bus Info/Transport) or a bottom
  /// tab (Home, Accounts, Alerts, Profile, Settings) are deliberately not here.
  static const List<MoreModule> modules = MoreModule.values;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    final topInset = MediaQuery.viewPaddingOf(context).top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemUiOverlayStyleFor(
        systemNavigationBarColor: palette.surface,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: palette.background,
        body: ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.screenHorizontal,
            topInset + 14,
            AppSpacing.screenHorizontal,
            32,
          ),
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSpacing.contentMaxWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            'All Modules & Settings',
                            style: AppTypography.titleMedium.copyWith(
                              color: palette.textStrong,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          'v2.4.1',
                          style: AppTypography.bodySmall.copyWith(
                            color: palette.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: AppSpacing.section,
                    crossAxisSpacing: AppSpacing.section,
                    childAspectRatio: 1.42,
                    children: [
                      for (final module in MoreModule.values
                          .where((module) => module != MoreModule.fees))
                        _ModuleCard(
                          module: module,
                          onTap: () => _onModuleTap(context, module),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  /// Resolves a module to the callback supplied by the shell. The switch is
  /// exhaustive over the registry, so a newly added module cannot silently
  /// inherit a wrong destination.
  void _onModuleTap(BuildContext context, MoreModule module) {
    final VoidCallback? target = switch (module) {
      MoreModule.holidays => onOpenHolidays,
      MoreModule.sportsClubs => onOpenActivities,
      MoreModule.fees => onOpenFees,
    };
    if (target != null) {
      target();
      return;
    }
    _showModule(context, module);
  }

  void _showModule(BuildContext context, MoreModule module) {
    final palette = AppColors.of(context);
    showAppBottomSheet(
      context: context,
      title: module.title,
      icon: module.icon,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SheetTintedBox(
            child: Text(
              module.description,
              style: AppTypography.bodyMedium.copyWith(
                color: palette.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'This module is part of the approved design but has no backend '
            'integration yet. No placeholder data is shown until the school '
            'service endpoints are connected.',
            style: AppTypography.bodySmall.copyWith(
              color: palette.textMuted,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({required this.module, required this.onTap});

  final MoreModule module;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(AppRadii.xl),
            border: Border.all(color: palette.border),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(module.icon, size: 24, color: palette.primary),
              const SizedBox(height: 6),
              Text(
                module.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.titleSmall.copyWith(
                  color: palette.textStrong,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                module.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodySmall.copyWith(
                  color: palette.isDark
                      ? palette.textMuted
                      : StitchColors.slate500,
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

import 'package:flutter/material.dart';

import '../design_system.dart';
import '../theme/theme_controller.dart';

/// Reusable screen-specific app bar for Guras EMS.
///
/// Keeps the maroon brand identity, respects Android status-bar insets, and
/// provides consistent height, typography, spacing, and touch targets.
class AppScreenBar extends StatelessWidget implements PreferredSizeWidget {
  const AppScreenBar({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.actions = const [],
    this.showBack = false,
    this.onBack,
    this.centerTitle = false,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final List<Widget> actions;
  final bool showBack;
  final VoidCallback? onBack;
  final bool centerTitle;

  static const double contentHeight = 56;

  @override
  Size get preferredSize => const Size.fromHeight(contentHeight);

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final topInset = MediaQuery.viewPaddingOf(context).top;

    final titleWidget = subtitle == null
        ? Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.titleMedium.copyWith(
              color: palette.onPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          )
        : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment:
                centerTitle ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.titleMedium.copyWith(
                  color: palette.onPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
              Text(
                subtitle!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodySmall.copyWith(
                  color: palette.headerSubtitle,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          );

    return Container(
      padding: EdgeInsets.only(top: topInset),
      decoration: BoxDecoration(
        color: palette.primary,
        boxShadow: AppShadows.header,
      ),
      child: SizedBox(
        height: contentHeight,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Row(
            children: [
              if (leading != null) ...[
                leading!,
                const SizedBox(width: AppSpacing.sm),
              ] else if (showBack) ...[
                AppScreenBarIconButton(
                  tooltip: 'Back',
                  icon: Icons.arrow_back,
                  onTap: onBack ?? () => Navigator.maybePop(context),
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
              Expanded(
                child: centerTitle
                    ? Center(child: titleWidget)
                    : Align(
                        alignment: Alignment.centerLeft,
                        child: titleWidget,
                      ),
              ),
              if (actions.isNotEmpty) ...[
                const SizedBox(width: AppSpacing.sm),
                ..._withSpacing(actions),
              ],
            ],
          ),
        ),
      ),
    );
  }

  static List<Widget> _withSpacing(List<Widget> actions) {
    final widgets = <Widget>[];
    for (var i = 0; i < actions.length; i++) {
      if (i > 0) widgets.add(const SizedBox(width: AppSpacing.xs));
      widgets.add(actions[i]);
    }
    return widgets;
  }
}

/// Compact text action for [AppScreenBar], used where a screen needs a clear
/// action without adding a duplicate heading row.
class AppScreenBarTextAction extends StatelessWidget {
  const AppScreenBarTextAction({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            child: Text(
              label,
              style: AppTypography.bodySmall.copyWith(
                color: palette.onPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Standard icon action button for [AppScreenBar].
class AppScreenBarIconButton extends StatelessWidget {
  const AppScreenBarIconButton({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.onTap,
    this.showDot = false,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Semantics(
      button: true,
      label: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          child: SizedBox(
            width: 44,
            height: 44,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: palette.headerButtonTint,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 20, color: palette.onPrimary),
                ),
                if (showDot)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: StitchColors.headerNotifRose,
                        shape: BoxShape.circle,
                        border: Border.all(color: palette.primary, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

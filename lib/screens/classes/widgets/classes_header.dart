import 'package:flutter/material.dart';

import '../../../core/navigation/app_navigation.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Fixed `h-16` crimson app bar: back, title, search, overflow and avatar.
class ClassesHeader extends StatelessWidget {
  const ClassesHeader({
    super.key,
    this.onBack,
    required this.onSearch,
    required this.onMenu,
    required this.onProfile,
  });

  final VoidCallback? onBack;
  final VoidCallback onSearch;
  final VoidCallback onMenu;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    final topInset = MediaQuery.viewPaddingOf(context).top;
    return Container(
      decoration: BoxDecoration(
        color: palette.primary,
        boxShadow: AppShadows.classesHeader,
      ),
      padding: EdgeInsets.only(top: topInset),
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              _RoundButton(
                tooltip: 'Go Back',
                icon: Icons.arrow_back,
                size: 24,
                color: palette.onPrimary,
                highlight: palette.headerButtonTint,
                onTap: () => onBack != null ? onBack!() : AppNavigation.handleBack(context),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Classes And Subjects',
                  style: AppTypography.classesHeadlineSm.copyWith(
                    color: palette.onPrimary,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.5,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4),
              _RoundButton(
                tooltip: 'Search',
                icon: Icons.search,
                size: 22,
                color: palette.onPrimary,
                highlight: palette.headerButtonTint,
                onTap: onSearch,
              ),
              _RoundButton(
                tooltip: 'Menu actions',
                icon: Icons.more_vert,
                size: 22,
                color: palette.onPrimary,
                highlight: palette.headerButtonTint,
                onTap: onMenu,
              ),
              const SizedBox(width: 4),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onProfile,
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: palette.primaryDark,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.person,
                      size: 18,
                      color: palette.onPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.tooltip,
    required this.icon,
    required this.size,
    required this.color,
    required this.highlight,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final double size;
  final Color color;
  final Color highlight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          splashColor: highlight,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(icon, size: size, color: color),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/navigation/app_navigation.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Fixed Material 3 header from the Holidays reference: a 64px action row with
/// back, title, search, "Filter Calendar" and profile, plus the integrated
/// expandable search bar that slides over the same row.
class HolidaysHeader extends StatelessWidget {
  const HolidaysHeader({
    super.key,
    required this.searchOpen,
    required this.searchController,
    required this.query,
    required this.onSearchChanged,
    required this.onToggleSearch,
    required this.onClearSearch,
    required this.onFilterTap,
    this.onBack,
    required this.onProfileTap,
  });

  final bool searchOpen;
  final TextEditingController searchController;
  final String query;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onToggleSearch;
  final VoidCallback onClearSearch;
  final VoidCallback onFilterTap;
  final VoidCallback? onBack;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    final topInset = MediaQuery.viewPaddingOf(context).top;
    return Container(
      decoration: BoxDecoration(
        color: palette.holidaysHeaderBg,
        boxShadow: AppShadows.holidaysHeader,
      ),
      padding: EdgeInsets.only(top: topInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 64,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: searchOpen
                  ? _searchRow(context, palette)
                  : _defaultRow(context, palette),
            ),
          ),
        ],
      ),
    );
  }

  Widget _defaultRow(BuildContext context, AppPalette palette) {
    return Row(
      children: [
        _circleButton(
          tooltip: 'Go Back',
          icon: Icons.arrow_back,
          size: 24,
          color: palette.onPrimary,
          onTap: () =>
              onBack != null ? onBack!() : AppNavigation.handleBack(context),
        ),
        const SizedBox(width: 4),
        Text(
          'Holidays',
          style: AppTypography.holidaysTitle.copyWith(
            color: palette.onPrimary,
            fontFamily: AppTypography.family,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const Spacer(),
        _circleButton(
          tooltip: 'Search',
          icon: Icons.search,
          size: 22,
          color: palette.onPrimary,
          onTap: onToggleSearch,
        ),
        const SizedBox(width: 4),
        _circleButton(
          tooltip: 'Filter Calendar',
          icon: Icons.tune,
          size: 22,
          color: palette.onPrimary,
          onTap: onFilterTap,
        ),
        const SizedBox(width: 8),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onProfileTap,
            customBorder: const CircleBorder(),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: palette.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.person, size: 18, color: palette.onPrimary),
            ),
          ),
        ),
      ],
    );
  }

  Widget _searchRow(BuildContext context, AppPalette palette) {
    return Row(
      children: [
        _circleButton(
          tooltip: 'Close search',
          icon: Icons.arrow_back,
          size: 22,
          color: palette.onPrimary,
          width: 40,
          onTap: onToggleSearch,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: palette.onPrimary.withValues(alpha: 0.15),
              border: Border.all(
                color: palette.onPrimary.withValues(alpha: 0.20),
              ),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              children: [
                const SizedBox(width: 12),
                Icon(
                  Icons.search,
                  size: 20,
                  color: palette.onPrimary.withValues(alpha: 0.70),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: searchController,
                    onChanged: onSearchChanged,
                    autofocus: true,
                    textInputAction: TextInputAction.search,
                    style: AppTypography.holidaysBody.copyWith(
                      color: palette.onPrimary,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search holidays, festivals, months...',
                      hintStyle: AppTypography.holidaysBody.copyWith(
                        color: palette.onPrimary.withValues(alpha: 0.60),
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                if (query.isNotEmpty)
                  _circleButton(
                    tooltip: 'Clear search',
                    icon: Icons.close,
                    size: 16,
                    color: palette.onPrimary.withValues(alpha: 0.70),
                    width: 28,
                    onTap: onClearSearch,
                  )
                else
                  const SizedBox(width: 10),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _circleButton({
    required String tooltip,
    required IconData icon,
    required double size,
    required Color color,
    required VoidCallback onTap,
    double width = 44,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: width,
            height: width,
            child: Icon(icon, size: size, color: color),
          ),
        ),
      ),
    );
  }
}

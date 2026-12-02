import 'package:flutter/material.dart';

import '../../../core/navigation/app_navigation.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// The Activities reference's crimson status area plus top navigation bar.
///
/// The prototype has an empty `pt-3 px-7 pb-2` status row (20px) followed by a
/// `px-4 py-3.5` action row (60px). The inline search bar replaces the title
/// exactly as the Stitch `search-toggle-btn` handler does.
class ActivitiesHeader extends StatelessWidget {
  const ActivitiesHeader({
    super.key,
    this.onBack,
    required this.searchOpen,
    required this.query,
    required this.controller,
    required this.onSearchToggle,
    required this.onQueryChanged,
    required this.onClearSearch,
  });

  final VoidCallback? onBack;
  final bool searchOpen;
  final String query;
  final TextEditingController controller;
  final VoidCallback onSearchToggle;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onClearSearch;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    final topInset = MediaQuery.viewPaddingOf(context).top;
    return Container(
      decoration: BoxDecoration(
        color: palette.primary,
        boxShadow: AppShadows.routineHeader,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: topInset),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: SizedBox(
              height: 32,
              child: Row(
                children: [
                  if (!searchOpen) ...[
                    _IconButton(
                      tooltip: 'Go Back',
                      icon: Icons.arrow_back,
                      size: 24,
                      padding: 4,
                      color: palette.onPrimary,
                      onTap: () => onBack != null ? onBack!() : AppNavigation.handleBack(context),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Activities',
                        style: AppTypography.activitiesNavTitle.copyWith(
                          color: palette.onPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ] else
                    Expanded(
                      child: Container(
                        height: 32,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: palette.onPrimary.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.search,
                              size: 16,
                              color: palette.onPrimary.withValues(alpha: 0.70),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: controller,
                                onChanged: onQueryChanged,
                                style: AppTypography.activitiesCardMetaSmall
                                    .copyWith(
                                      color: palette.onPrimary,
                                      fontSize: 12,
                                    ),
                                cursorColor: palette.onPrimary,
                                decoration: InputDecoration(
                                  hintText:
                                      'Search activities, venues, tags...',
                                  hintStyle: AppTypography
                                      .activitiesCardMetaSmall
                                      .copyWith(
                                        color: palette.onPrimary.withValues(
                                          alpha: 0.60,
                                        ),
                                        fontSize: 12,
                                      ),
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  contentPadding: EdgeInsets.zero,
                                  isDense: true,
                                ),
                              ),
                            ),
                            if (query.isNotEmpty)
                              InkWell(
                                onTap: onClearSearch,
                                child: Padding(
                                  padding: const EdgeInsets.all(2),
                                  child: Icon(
                                    Icons.close,
                                    size: 14,
                                    color: palette.onPrimary.withValues(
                                      alpha: 0.70,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(width: 8),
                  _IconButton(
                    tooltip: searchOpen ? 'Close search' : 'Search activities',
                    icon: searchOpen ? Icons.close : Icons.search,
                    size: 20,
                    padding: 6,
                    color: palette.onPrimary.withValues(alpha: 0.90),
                    onTap: onSearchToggle,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  const _IconButton({
    required this.tooltip,
    required this.icon,
    required this.size,
    required this.padding,
    required this.color,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final double size;
  final double padding;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: Icon(icon, size: size, color: color),
          ),
        ),
      ),
    );
  }
}

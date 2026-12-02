import 'package:flutter/material.dart';

import '../../../core/navigation/app_navigation.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Fixed crimson status/app bar and the collapsible inline search field.
class EventsHeader extends StatelessWidget {
  const EventsHeader({
    super.key,
    required this.searchOpen,
    required this.query,
    required this.controller,
    this.onBack,
    required this.onSearchToggle,
    required this.onQueryChanged,
    required this.onClearSearch,
  });

  final bool searchOpen;
  final String query;
  final TextEditingController controller;
  final VoidCallback? onBack;
  final VoidCallback onSearchToggle;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onClearSearch;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    final topInset = MediaQuery.viewPaddingOf(context).top;
    return Container(
      color: palette.primary,
      padding: EdgeInsets.only(top: topInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
            child: Column(
              children: [
                
                Row(
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => onBack != null ? onBack!() : AppNavigation.handleBack(context),
                        customBorder: const CircleBorder(),
                        child: const Padding(
                          padding: EdgeInsets.all(4),
                          child: Icon(
                            Icons.arrow_back,
                            size: 24,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Events',
                        style: AppTypography.eventsTitle.copyWith(
                          color: palette.onPrimary,
                        ),
                      ),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onSearchToggle,
                        customBorder: const CircleBorder(),
                        child: const Padding(
                          padding: EdgeInsets.all(8),
                          child: Icon(
                            Icons.search,
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (searchOpen)
            Container(
              decoration: BoxDecoration(
                color: palette.primary.withValues(alpha: 0.95),
                border: Border(
                  top: BorderSide(color: Colors.white.withValues(alpha: 0.10)),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: TextField(
                controller: controller,
                onChanged: onQueryChanged,
                autofocus: true,
                style: AppTypography.eventsMeta.copyWith(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search event by title, venue, or tag...',
                  hintStyle: AppTypography.eventsMeta.copyWith(
                    color: Colors.white.withValues(alpha: 0.70),
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    size: 16,
                    color: Colors.white.withValues(alpha: 0.70),
                  ),
                  suffixIcon: query.isEmpty
                      ? null
                      : IconButton(
                          onPressed: onClearSearch,
                          icon: Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.white.withValues(alpha: 0.70),
                          ),
                        ),
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.15),
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.white.withValues(alpha: 0.20),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.white.withValues(alpha: 0.20),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.white.withValues(alpha: 0.40),
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

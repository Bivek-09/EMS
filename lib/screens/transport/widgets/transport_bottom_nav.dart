import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Floating five-tab bar from the Stitch reference. Transport is the active
/// tab; the remaining tabs delegate back to the app's existing destinations.
class TransportBottomNav extends StatelessWidget {
  const TransportBottomNav({super.key, required this.onTabSelected});

  final ValueChanged<int> onTabSelected;

  static const List<_NavItem> _items = [
    _NavItem(Icons.home, 'Home'),
    _NavItem(Icons.calendar_month, 'Calendar'),
    _NavItem(Icons.directions_bus, 'Transport'),
    _NavItem(Icons.receipt_long, 'Accounts'),
    _NavItem(Icons.grid_view, 'More'),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      decoration: BoxDecoration(
        color: palette.feesCard.withValues(alpha: 0.95),
        boxShadow: AppShadows.feesNav,
      ),
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Padding(
            padding: EdgeInsets.only(bottom: bottomInset),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.sm,
                AppSpacing.screenHorizontal,
                12,
              ),
              child: Container(
                height: 56,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                decoration: BoxDecoration(
                  color: palette.feesCard.withValues(alpha: 0.96),
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                  border: Border.all(color: palette.feesDivider),
                  boxShadow: AppShadows.feesCard,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    for (var i = 0; i < _items.length; i++)
                      _NavButton(
                        item: _items[i],
                        active: i == 2,
                        palette: palette,
                        onTap: () => onTabSelected(i),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

@immutable
class _NavItem {
  const _NavItem(this.icon, this.label);

  final IconData icon;
  final String label;
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.active,
    required this.palette,
    required this.onTap,
  });

  final _NavItem item;
  final bool active;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = active ? palette.onPrimary : palette.feesMuted;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(item.icon, size: 20, color: foreground),
              const SizedBox(height: 2),
              Text(
                item.label,
                style: AppTypography.feesNavLabel.copyWith(
                  color: foreground,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

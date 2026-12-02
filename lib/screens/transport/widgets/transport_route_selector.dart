import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../transport_data.dart';

/// Active-route dropdown plus the three route statistics from the reference.
class TransportRouteSelector extends StatelessWidget {
  const TransportRouteSelector({
    super.key,
    required this.selectedRoute,
    required this.onRouteChanged,
  });

  final String selectedRoute;
  final ValueChanged<String> onRouteChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: palette.feesCard,
        borderRadius: BorderRadius.circular(AppRadii.md),
        boxShadow: AppShadows.feesCard,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'ACTIVE ROUTE',
                style: AppTypography.feesLabelSmall.copyWith(
                  color: palette.feesMuted,
                  letterSpacing: 0.8,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: palette.feesBadgeBg,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Text(
                  TransportData.routeShift,
                  style: AppTypography.feesLabelSmall.copyWith(
                    color: palette.feesBadgeInk,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: palette.feesLow,
              borderRadius: BorderRadius.circular(AppRadii.md),
              border: Border.all(color: palette.feesDivider),
            ),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedRoute,
                      isExpanded: true,
                      icon: const SizedBox.shrink(),
                      style: AppTypography.feesTitle.copyWith(
                        color: palette.feesInk,
                        fontSize: 15,
                      ),
                      dropdownColor: palette.feesCard,
                      items: [
                        for (final route in TransportData.routeOptions)
                          DropdownMenuItem<String>(
                            value: route.value,
                            child: Text(
                              route.label,
                              style: AppTypography.feesBodyMedium.copyWith(
                                color: palette.feesInk,
                                fontSize: 14,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (value) {
                        if (value != null) onRouteChanged(value);
                      },
                    ),
                  ),
                ),
                Icon(
                  Icons.expand_more,
                  size: 20,
                  color: palette.feesPrimaryInk,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _Stat(
                icon: Icons.route,
                label: TransportData.routeLength,
                palette: palette,
              ),
              _Stat(
                icon: Icons.pin_drop,
                label: TransportData.routeStopsCount,
                palette: palette,
              ),
              _Stat(
                icon: Icons.schedule,
                label: TransportData.routeDuration,
                palette: palette,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

@immutable
class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.label, required this.palette});

  final IconData icon;
  final String label;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: palette.feesPrimaryInk),
        const SizedBox(width: 4),
        Text(
          label,
          style: AppTypography.feesBodySmall.copyWith(color: palette.feesMuted),
        ),
      ],
    );
  }
}

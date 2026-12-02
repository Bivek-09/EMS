import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../transport_data.dart';

/// Designated-route teaser shown on the Bus ID tab. Its button switches the
/// parent screen to the live route tab.
class TransportRoutePreviewCard extends StatelessWidget {
  const TransportRoutePreviewCard({super.key, required this.onViewMap});

  final VoidCallback onViewMap;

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
                'DESIGNATED ROUTE',
                style: AppTypography.feesLabelSmall.copyWith(
                  color: palette.feesMuted,
                  letterSpacing: 0.8,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: palette.feesHigh,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Text(
                  TransportData.routeShift,
                  style: AppTypography.feesLabelSmall.copyWith(
                    color: palette.feesPrimaryInk,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            TransportData.routeName,
            style: AppTypography.feesTitle.copyWith(
              color: palette.feesInk,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Icon(
                Icons.multiple_stop,
                size: 18,
                color: palette.feesPrimaryInk,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  TransportData.routePath,
                  style: AppTypography.feesBodyMedium.copyWith(
                    color: palette.feesMuted,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 42,
            child: FilledButton.icon(
              onPressed: onViewMap,
              icon: const Icon(Icons.map, size: 20),
              label: const Text('View Live Route Map'),
              style: FilledButton.styleFrom(
                backgroundColor: palette.feesPrimaryInk,
                foregroundColor: palette.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                textStyle: AppTypography.feesLabelLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../transport_data.dart';

/// Vehicle specification and safety-equipment card.
class TransportSpecsCard extends StatelessWidget {
  const TransportSpecsCard({super.key});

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
              Row(
                children: [
                  Icon(Icons.verified, size: 18, color: palette.feesPrimaryInk),
                  const SizedBox(width: 6),
                  Text(
                    'Vehicle Specifications',
                    style: AppTypography.feesTitle.copyWith(
                      color: palette.feesInk,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: palette.feesHigh,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Text(
                  TransportData.fitnessBadge,
                  style: AppTypography.feesLabelSmall.copyWith(
                    color: palette.feesPrimaryInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: _SpecBox(
                  label: 'Model & Chassis',
                  value: TransportData.model,
                  color: palette.feesInk,
                  background: palette.feesLow,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _SpecBox(
                  label: 'Speed Governor',
                  value: TransportData.speedGovernor,
                  color: palette.feesPrimaryInk,
                  background: palette.feesLow,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var i = 0; i < TransportData.amenities.length; i++)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: palette.feesHigh,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        TransportData.amenityIcons[i],
                        size: 13,
                        color: palette.feesPrimaryInk,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        TransportData.amenities[i],
                        style: AppTypography.feesBodySmall.copyWith(
                          color: palette.feesInk,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

@immutable
class _SpecBox extends StatelessWidget {
  const _SpecBox({
    required this.label,
    required this.value,
    required this.color,
    required this.background,
  });

  final String label;
  final String value;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.feesBodySmall.copyWith(
              color: AppColors.of(context).feesMuted,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: AppTypography.feesLabelMedium.copyWith(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

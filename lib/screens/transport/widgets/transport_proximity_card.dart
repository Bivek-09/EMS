import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Micro-interaction card for the 500m arrival alarm.
class TransportProximityCard extends StatelessWidget {
  const TransportProximityCard({
    super.key,
    required this.enabled,
    required this.onChanged,
  });

  final bool enabled;
  final ValueChanged<bool> onChanged;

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
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: palette.feesBadgeBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_active,
              size: 20,
              color: palette.feesPrimaryInk,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '500m Proximity Alarm',
                  style: AppTypography.feesLabelLarge.copyWith(
                    color: palette.feesInk,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  enabled
                      ? 'SMS & Push alert 500m before pickup'
                      : 'Proximity alerts currently muted',
                  style: AppTypography.feesBodySmall.copyWith(
                    color: palette.feesMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Semantics(
            label: '500m Proximity Alarm',
            child: Switch(
              value: enabled,
              onChanged: onChanged,
              activeThumbColor: palette.onPrimary,
              activeTrackColor: palette.feesPrimaryInk,
              inactiveTrackColor: palette.feesHigh,
              inactiveThumbColor: palette.feesCard,
            ),
          ),
        ],
      ),
    );
  }
}

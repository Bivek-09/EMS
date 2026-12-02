import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../transport_data.dart';
import 'transport_bus_illustration.dart';
import 'transport_pulse_dot.dart';

/// Live transit card: status, bus graphic, plate and four telemetry metrics.
class TransportLiveCard extends StatelessWidget {
  const TransportLiveCard({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: palette.feesCard,
        borderRadius: BorderRadius.circular(AppRadii.md),
        boxShadow: AppShadows.feesHero,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: palette.feesLow,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                  border: Border.all(color: palette.feesBadgeBg),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const TransportPulseDot(size: 10),
                    const SizedBox(width: 6),
                    Text(
                      TransportData.liveStatus,
                      style: AppTypography.feesLabelSmall.copyWith(
                        color: palette.feesPrimaryInk,
                        letterSpacing: 0.4,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Icon(
                    Icons.cell_tower,
                    size: 15,
                    color: palette.feesPrimaryInk,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    TransportData.gpsStatus,
                    style: AppTypography.feesLabelSmall.copyWith(
                      color: palette.feesMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          const Center(child: TransportBusIllustration()),
          const SizedBox(height: AppSpacing.xs),
          Column(
            children: [
              Text(
                TransportData.busNumber,
                style: AppTypography.feesLabelLarge.copyWith(
                  color: palette.feesInk,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: palette.feesHigh,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                  border: Border.all(color: palette.feesDivider),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.directions_car,
                      size: 14,
                      color: palette.feesPrimaryInk,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      TransportData.plateNumber,
                      style: AppTypography.feesLabelMedium.copyWith(
                        color: palette.feesInk,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: palette.feesBadgeBg,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        TransportData.plateCountry,
                        style: AppTypography.feesLabelSmall.copyWith(
                          color: palette.feesBadgeInk,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: palette.feesLow,
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: Row(
              children: [
                for (final metric in TransportData.metrics)
                  Expanded(
                    child: _Metric(metric: metric, palette: palette),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.metric, required this.palette});

  final TransportMetric metric;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final color = metric.emphasize
        ? palette.feesPrimaryInk
        : palette.feesPrimaryInk;
    final labelColor = metric.emphasize
        ? palette.feesPrimaryInk
        : palette.feesMuted;

    return Column(
      children: [
        Icon(metric.icon, size: 20, color: color),
        const SizedBox(height: 4),
        Text(
          metric.value,
          style: AppTypography.feesTitle.copyWith(
            color: color,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          metric.label,
          textAlign: TextAlign.center,
          style: AppTypography.feesLabelSmall.copyWith(
            color: labelColor,
            fontWeight: metric.emphasize ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

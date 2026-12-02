import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../transport_data.dart';

/// Vertical stop stepper shared by the Bus ID preview and the full Route tab.
class TransportStopTimeline extends StatelessWidget {
  const TransportStopTimeline({
    super.key,
    required this.stops,
    required this.onStopTap,
    this.showIndex = false,
    this.onWave,
  });

  final List<TransportStop> stops;
  final ValueChanged<TransportStop> onStopTap;
  final bool showIndex;
  final VoidCallback? onWave;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < stops.length; i++)
          Padding(
            padding: EdgeInsets.only(
              bottom: i == stops.length - 1 ? 0 : AppSpacing.section,
            ),
            child: _StopRow(
              stop: stops[i],
              index: showIndex ? i + 1 : null,
              palette: AppColors.of(context),
              onTap: () => onStopTap(stops[i]),
              onWave: onWave,
            ),
          ),
      ],
    );
  }
}

class _StopRow extends StatelessWidget {
  const _StopRow({
    required this.stop,
    required this.index,
    required this.palette,
    required this.onTap,
    required this.onWave,
  });

  final TransportStop stop;
  final int? index;
  final AppPalette palette;
  final VoidCallback onTap;
  final VoidCallback? onWave;

  bool get _isCurrent => stop.status == TransportStopStatus.current;

  @override
  Widget build(BuildContext context) {
    final markerColor = _isCurrent ? palette.feesPrimaryInk : palette.feesHigh;
    final markerForeground = _isCurrent
        ? palette.onPrimary
        : stop.status == TransportStopStatus.destination
        ? palette.feesPrimaryInk
        : palette.feesMuted;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 24,
          child: Column(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: markerColor,
                  shape: BoxShape.circle,
                  boxShadow: _isCurrent
                      ? [
                          BoxShadow(
                            color: palette.feesBadgeBg,
                            spreadRadius: 3,
                            blurRadius: 2,
                          ),
                        ]
                      : null,
                ),
                child: Icon(
                  _markerIcon(stop.status),
                  size: 13,
                  color: markerForeground,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(AppRadii.md),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: _isCurrent ? palette.feesBadgeBg : palette.feesLow,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  border: _isCurrent
                      ? Border.all(
                          color: palette.feesSecondaryContainer,
                          width: 2,
                        )
                      : null,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            index == null ? stop.name : '$index. ${stop.name}',
                            style: AppTypography.feesTitle.copyWith(
                              color: _isCurrent
                                  ? palette.feesPrimaryInk
                                  : stop.status == TransportStopStatus.departed
                                  ? palette.feesMuted
                                  : palette.feesInk,
                              fontSize: _isCurrent ? 14 : 13,
                              fontWeight: _isCurrent
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          stop.time,
                          style: AppTypography.feesLabelSmall.copyWith(
                            color: _isCurrent
                                ? palette.feesPrimaryInk
                                : palette.feesMuted,
                            fontWeight: _isCurrent
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            stop.location,
                            style: AppTypography.feesBodySmall.copyWith(
                              color: palette.feesMuted,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          stop.statusLabel,
                          style: AppTypography.feesLabelSmall.copyWith(
                            color: _isCurrent
                                ? palette.feesPrimaryInk
                                : stop.status == TransportStopStatus.destination
                                ? palette.feesPrimaryInk
                                : palette.feesMuted,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    if (_isCurrent && onWave != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.near_me,
                                size: 14,
                                color: palette.feesPrimaryInk,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '750m away • In ~4 mins',
                                style: AppTypography.feesLabelSmall.copyWith(
                                  color: palette.feesPrimaryInk,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: onWave,
                              borderRadius: BorderRadius.circular(
                                AppRadii.pill,
                              ),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: palette.feesPrimaryInk,
                                  borderRadius: BorderRadius.circular(
                                    AppRadii.pill,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.waving_hand,
                                      size: 14,
                                      color: palette.onPrimary,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Wave Driver',
                                      style: AppTypography.feesLabelSmall
                                          .copyWith(color: palette.onPrimary),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  IconData _markerIcon(TransportStopStatus status) {
    switch (status) {
      case TransportStopStatus.departed:
        return Icons.check;
      case TransportStopStatus.current:
        return Icons.directions_bus;
      case TransportStopStatus.upcoming:
        return Icons.circle;
      case TransportStopStatus.destination:
        return Icons.school;
    }
  }
}

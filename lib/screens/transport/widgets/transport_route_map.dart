import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import 'transport_pulse_dot.dart';
import 'transport_route_map_painter.dart';

/// Interactive stylised GPS map card from the Stitch Live Route tab.
class TransportRouteMap extends StatelessWidget {
  const TransportRouteMap({
    super.key,
    required this.trafficOn,
    required this.onTrafficToggle,
    required this.onAction,
  });

  final bool trafficOn;
  final VoidCallback onTrafficToggle;
  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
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
                  SizedBox(
                    width: 10,
                    height: 10,
                    child: TransportPulseDot(size: 10),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Live GPS Map View',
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
                  color: palette.feesLow,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Text(
                  'Updated 1s ago',
                  style: AppTypography.feesLabelSmall.copyWith(
                    color: palette.feesMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.md),
            child: SizedBox(
              height: 288,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: TransportRouteMapPainter(trafficOn: trafficOn),
                      child: const SizedBox.expand(),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: palette.feesCard.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                        border: Border.all(color: palette.feesHigh),
                        boxShadow: AppShadows.feesCard,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: palette.feesPrimaryInk,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Bus No. 1 • Approaching Stop 2',
                            style: AppTypography.feesLabelSmall.copyWith(
                              color: palette.feesInk,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Column(
                      children: [
                        _MapButton(
                          tooltip: 'Zoom in',
                          icon: Icons.add,
                          color: palette.feesInk,
                          background: palette.feesCard,
                          onTap: () => onAction('Map zoomed in'),
                        ),
                        const SizedBox(height: 6),
                        _MapButton(
                          tooltip: 'Zoom out',
                          icon: Icons.remove,
                          color: palette.feesInk,
                          background: palette.feesCard,
                          onTap: () => onAction('Map zoomed out'),
                        ),
                        const SizedBox(height: 6),
                        _MapButton(
                          tooltip: 'Center on bus',
                          icon: Icons.my_location,
                          color: palette.onPrimary,
                          background: palette.feesPrimaryInk,
                          onTap: () =>
                              onAction('Re-centering camera on Bus No. 1'),
                        ),
                        const SizedBox(height: 6),
                        _MapButton(
                          tooltip: 'Traffic layer',
                          icon: Icons.traffic,
                          color: trafficOn
                              ? palette.onPrimary
                              : palette.feesMuted,
                          background: trafficOn
                              ? palette.feesPrimaryInk
                              : palette.feesCard,
                          onTap: onTrafficToggle,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 10,
                    right: 10,
                    bottom: 10,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: palette.feesCard.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: palette.feesHigh),
                        boxShadow: AppShadows.feesCard,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.near_me,
                            size: 18,
                            color: palette.feesPrimaryInk,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Sundhara Transit Way',
                                  style: AppTypography.feesLabelSmall.copyWith(
                                    color: palette.feesInk,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'Moderate Traffic • Smooth Flow',
                                  style: AppTypography.feesBodySmall.copyWith(
                                    color: palette.feesMuted,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: palette.feesPrimaryInk,
                              borderRadius: BorderRadius.circular(
                                AppRadii.pill,
                              ),
                            ),
                            child: Text(
                              'ETA 4 min',
                              style: AppTypography.feesLabelSmall.copyWith(
                                color: palette.onPrimary,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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

@immutable
class _MapButton extends StatelessWidget {
  const _MapButton({
    required this.tooltip,
    required this.icon,
    required this.color,
    required this.background,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(8),
                boxShadow: AppShadows.feesCard,
              ),
              child: Icon(icon, size: 18, color: color),
            ),
          ),
        ),
      ),
    );
  }
}

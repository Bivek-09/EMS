import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../transport_data.dart';
import 'transport_route_map.dart';
import 'transport_route_selector.dart';
import 'transport_stop_timeline.dart';

/// Complete Bus Route tab: selector, live map, stop list and route actions.
class TransportRouteView extends StatelessWidget {
  const TransportRouteView({
    super.key,
    required this.selectedRoute,
    required this.onRouteChanged,
    required this.trafficOn,
    required this.onTrafficToggle,
    required this.onMapAction,
    required this.onStopTap,
    required this.onWave,
    required this.onDownload,
    required this.onShare,
  });

  final String selectedRoute;
  final ValueChanged<String> onRouteChanged;
  final bool trafficOn;
  final VoidCallback onTrafficToggle;
  final ValueChanged<String> onMapAction;
  final ValueChanged<TransportStop> onStopTap;
  final VoidCallback onWave;
  final VoidCallback onDownload;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TransportRouteSelector(
          selectedRoute: selectedRoute,
          onRouteChanged: onRouteChanged,
        ),
        const SizedBox(height: AppSpacing.md),
        TransportRouteMap(
          trafficOn: trafficOn,
          onTrafficToggle: onTrafficToggle,
          onAction: onMapAction,
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Route Stoppages & Timings',
                        style: AppTypography.feesTitle.copyWith(
                          color: palette.feesInk,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Tap any stop for schedule and details',
                        style: AppTypography.feesBodySmall.copyWith(
                          color: palette.feesMuted,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: palette.feesLow,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                    ),
                    child: Text(
                      '${TransportData.routeStops.length} Stops',
                      style: AppTypography.feesLabelSmall.copyWith(
                        color: palette.feesPrimaryInk,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              TransportStopTimeline(
                stops: TransportData.routeStops,
                showIndex: true,
                onStopTap: onStopTap,
                onWave: onWave,
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: _RouteAction(
                      icon: Icons.download,
                      label: 'Download PDF',
                      palette: palette,
                      onTap: onDownload,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _RouteAction(
                      icon: Icons.share,
                      label: 'Share Route',
                      palette: palette,
                      onTap: onShare,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

@immutable
class _RouteAction extends StatelessWidget {
  const _RouteAction({
    required this.icon,
    required this.label,
    required this.palette,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: Container(
          height: 42,
          decoration: BoxDecoration(
            color: palette.feesLow,
            borderRadius: BorderRadius.circular(AppRadii.md),
            border: Border.all(color: palette.feesDivider),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: palette.feesPrimaryInk),
              const SizedBox(width: 6),
              Text(
                label,
                style: AppTypography.feesLabelMedium.copyWith(
                  color: palette.feesInk,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

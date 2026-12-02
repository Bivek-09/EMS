import 'package:flutter/material.dart';


import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/floating_toast.dart';
import 'transport_data.dart';
import 'transport_sheets.dart';
import '../shell/app_bottom_nav.dart';
import 'widgets/transport_header.dart';
import 'widgets/transport_live_card.dart';
import 'widgets/transport_proximity_card.dart';
import 'widgets/transport_route_preview_card.dart';
import 'widgets/transport_route_view.dart';
import 'widgets/transport_segmented_control.dart';
import 'widgets/transport_specs_card.dart';
import 'widgets/transport_staff_card.dart';
import 'widgets/transport_student_card.dart';
import 'widgets/transport_stop_timeline.dart';

/// Native Flutter re-engineering of the Stitch "Live Bus Tracker" reference.
/// Two pill tabs (Bus ID and Bus Route) share one fixed header and bottom bar.
class TransportScreen extends StatefulWidget {
  const TransportScreen({
    super.key,
    this.onBack,
    required this.onHomeTap,
    required this.onCalendarTap,
    required this.onAccountTap,
    required this.onMoreTap,
  });

  final VoidCallback? onBack;
  final VoidCallback onHomeTap;
  final VoidCallback onCalendarTap;
  final VoidCallback onAccountTap;
  final VoidCallback onMoreTap;

  @override
  State<TransportScreen> createState() => _TransportScreenState();
}

class _TransportScreenState extends State<TransportScreen> {
  int _tab = 0;
  bool _proximityEnabled = true;
  bool _trafficOn = false;
  String _selectedRoute = 'route1';

  @override
  void dispose() {
    FloatingToast.dismiss();
    super.dispose();
  }

  void _toast(String message, {String icon = '✓'}) {
    FloatingToast.show(context, message, icon: icon, bottom: true);
  }



  void _toggleProximity(bool value) {
    setState(() => _proximityEnabled = value);
    _toast(
      value ? '500m Proximity Alarm Enabled' : 'Proximity Alarm Disabled',
      icon: value ? '✓' : '!',
    );
  }

  void _toggleTraffic() {
    setState(() => _trafficOn = !_trafficOn);
    _toast(
      _trafficOn
          ? 'Traffic overlay enabled: Smooth flow on Route 1'
          : 'Traffic overlay hidden',
      icon: '↗',
    );
  }

  void _changeRoute(String value) {
    setState(() => _selectedRoute = value);
    final route = TransportData.routeOptions
        .where((option) => option.value == value)
        .cast<TransportRouteOption?>()
        .firstOrNull;
    _toast(route?.toast ?? 'Route updated', icon: '↗');
  }

  void _showStop(TransportStop stop) {
    showTransportStopSheet(context, stop: stop);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Scaffold(
      backgroundColor: palette.feesCanvas,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TransportHeader(onBack: widget.onBack),
          Expanded(
            child: ListView(
              key: ValueKey<int>(_tab),
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.section,
                AppSpacing.screenHorizontal,
                120,
              ),
              children: [
                const TransportStudentCard(),
                const SizedBox(height: AppSpacing.md),
                TransportSegmentedControl(
                  selected: _tab,
                  onChanged: (index) => setState(() => _tab = index),
                ),
                const SizedBox(height: AppSpacing.md),
                if (_tab == 0) ...[
                  const TransportLiveCard(),
                  const SizedBox(height: AppSpacing.md),
                  const TransportSpecsCard(),
                  const SizedBox(height: AppSpacing.md),
                  TransportProximityCard(
                    enabled: _proximityEnabled,
                    onChanged: _toggleProximity,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TransportRoutePreviewCard(
                    onViewMap: () => setState(() => _tab = 1),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _StopPreviewCard(onStopTap: _showStop),
                  const SizedBox(height: AppSpacing.md),
                  const TransportStaffCard(),
                ] else ...[
                  TransportRouteView(
                    selectedRoute: _selectedRoute,
                    onRouteChanged: _changeRoute,
                    trafficOn: _trafficOn,
                    onTrafficToggle: _toggleTraffic,
                    onMapAction: (message) => _toast(message, icon: '↗'),
                    onStopTap: _showStop,
                    onWave: () => _toast(
                      'Ping sent! Driver notified you are waiting at Platform 2.',
                      icon: '↗',
                    ),
                    onDownload: () =>
                        _toast('Downloading Route 1 PDF Schedule…', icon: '↓'),
                    onShare: () => _toast(
                      'Route tracking link copied to clipboard!',
                      icon: '↗',
                    ),
                  ),
                ],
              ],
            ),
          ),
          const AppBottomNav(),
        ],
      ),
    );
  }
}

class _StopPreviewCard extends StatelessWidget {
  const _StopPreviewCard({required this.onStopTap});

  final ValueChanged<TransportStop> onStopTap;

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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Stoppages & Timing',
                    style: AppTypography.feesTitle.copyWith(
                      color: palette.feesInk,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Morning Shift • 4 Key Stops Tracked',
                    style: AppTypography.feesBodySmall.copyWith(
                      color: palette.feesMuted,
                    ),
                  ),
                ],
              ),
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
                child: Text(
                  'Live Tracking',
                  style: AppTypography.feesLabelSmall.copyWith(
                    color: palette.feesPrimaryInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          TransportStopTimeline(
            stops: TransportData.previewStops,
            onStopTap: onStopTap,
          ),
        ],
      ),
    );
  }
}

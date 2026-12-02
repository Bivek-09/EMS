import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// Bus ID / Bus Route pill switch from the Stitch reference.
class TransportSegmentedControl extends StatelessWidget {
  const TransportSegmentedControl({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: palette.feesCard,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(color: palette.feesHigh),
        boxShadow: AppShadows.feesCard,
      ),
      child: Row(
        children: [
          _Segment(
            label: 'Bus ID',
            icon: Icons.directions_bus,
            active: selected == 0,
            palette: palette,
            onTap: () => onChanged(0),
          ),
          _Segment(
            label: 'Bus Route',
            icon: Icons.alt_route,
            active: selected == 1,
            palette: palette,
            onTap: () => onChanged(1),
          ),
        ],
      ),
    );
  }
}

@immutable
class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.icon,
    required this.active,
    required this.palette,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool active;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: active ? palette.feesPrimaryInk : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadii.pill),
              boxShadow: active ? AppShadows.feesCard : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: active ? palette.onPrimary : palette.feesMuted,
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: AppTypography.feesLabelMedium.copyWith(
                    color: active ? palette.onPrimary : palette.feesMuted,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

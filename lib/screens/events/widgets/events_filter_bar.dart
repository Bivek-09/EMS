import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../events_data.dart';

/// Horizontally scrolling category chips with live event counts.
class EventsFilterBar extends StatelessWidget {
  const EventsFilterBar({
    super.key,
    required this.activeKey,
    required this.onChanged,
  });

  final String activeKey;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final category in EventsData.categories) ...[
            _FilterChip(
              label: category.$2,
              count: EventsData.countFor(category.$1),
              active: category.$1 == activeKey,
              palette: palette,
              onTap: () => onChanged(category.$1),
            ),
            if (category != EventsData.categories.last)
              const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.count,
    required this.active,
    required this.palette,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool active;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: active ? palette.primary : palette.surface,
            border: active ? null : Border.all(color: palette.eventsBorder),
            borderRadius: BorderRadius.circular(999),
            boxShadow: active ? AppShadows.classesCard : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: AppTypography.eventsChip.copyWith(
                  color: active ? palette.onPrimary : palette.eventsMuted,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: active
                      ? Colors.white.withValues(alpha: 0.25)
                      : StitchColors.slate100,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$count',
                  style: AppTypography.eventsBadge.copyWith(
                    color: active ? palette.onPrimary : StitchColors.slate500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

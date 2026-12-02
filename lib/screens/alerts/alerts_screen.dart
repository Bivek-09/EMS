import 'package:flutter/material.dart';

import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';

/// Tab View 3 — Alerts / Notifications.
class AlertsScreen extends StatelessWidget {
  const AlertsScreen({
    super.key,
    required this.onMarkAllRead,
    this.showInlineHeader = true,
  });

  final VoidCallback onMarkAllRead;
  final bool showInlineHeader;

  static const List<_AlertData> _alerts = [
    _AlertData(
      icon: Icons.campaign_outlined,
      color: StitchColors.primary,
      background: StitchColors.rose50,
      title: 'Mid-Term Exam Schedule',
      time: '10m ago',
      body: 'Exam starts next Monday. Please collect your admit card from the admin desk.',
    ),
    _AlertData(
      icon: Icons.menu_book_outlined,
      color: StitchColors.amber700,
      background: StitchColors.amber50,
      title: 'Math Homework Assigned',
      time: '2h ago',
      body: 'Exercise 4.2: Quadratic Equations submission deadline is tomorrow 9:00 AM.',
    ),
    _AlertData(
      icon: Icons.directions_bus_outlined,
      color: StitchColors.emerald700,
      background: StitchColors.emerald50,
      title: 'Bus Route Update',
      time: 'Yesterday',
      body: 'Bus #4 morning pickup time adjusted by +10 minutes for Route Kalanki.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        14,
        AppSpacing.screenHorizontal,
        32,
      ),
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.contentMaxWidth,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (showInlineHeader) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            'Notifications & Alerts',
                            style: AppTypography.titleMedium.copyWith(
                              color: palette.textStrong,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        InkWell(
                          onTap: onMarkAllRead,
                          child: Text(
                            'Mark all read',
                            style: AppTypography.bodySmall.copyWith(
                              color: palette.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                for (final alert in _alerts) ...[
                  _AlertCard(data: alert),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard({required this.data});

  final _AlertData data;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        border: Border.all(color: palette.border),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: palette.isDark ? palette.secondary : data.background,
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: Icon(data.icon, size: 20, color: data.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        data.title,
                        style: AppTypography.bodySmall.copyWith(
                          color: palette.textStrong,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      data.time,
                      style: AppTypography.bodySmall.copyWith(
                        color: palette.isDark
                            ? palette.textMuted
                            : StitchColors.slate400,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  data.body,
                  style: AppTypography.bodySmall.copyWith(
                    color: palette.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

@immutable
class _AlertData {
  const _AlertData({
    required this.icon,
    required this.color,
    required this.background,
    required this.title,
    required this.time,
    required this.body,
  });

  final IconData icon;
  final Color color;
  final Color background;
  final String title;
  final String time;
  final String body;
}

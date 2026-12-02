import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// The two bento cards under the events list: Annual Sports and PTM Meeting.
class TermHighlights extends StatelessWidget {
  const TermHighlights({
    super.key,
    required this.onAnnualSportsTap,
    required this.onPtmTap,
  });

  final VoidCallback onAnnualSportsTap;
  final VoidCallback onPtmTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Term Highlights',
                style: AppTypography.calendarHeadlineSm.copyWith(
                  color: StitchColors.onSurfaceFixed,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'BS 2082 Kartik - Mangsir',
                style: AppTypography.calendarLabelSm.copyWith(
                  color: StitchColors.onSurfaceVariantFixed,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _HighlightCard(
                    icon: Icons.emoji_events,
                    iconBackground: StitchColors.secondaryFixed,
                    iconColor: StitchColors.calendarOnSecondaryFixedVariant,
                    date: 'Nov 20',
                    dateColor: StitchColors.calendarSecondary,
                    title: 'Annual Sports',
                    body: 'Track & Field finals at Guras Ground',
                    onTap: onAnnualSportsTap,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _HighlightCard(
                    icon: Icons.groups,
                    iconBackground: StitchColors.calendarTertiaryFixed,
                    iconColor: StitchColors.calendarOnTertiaryFixedVariant,
                    date: 'Nov 27',
                    dateColor: StitchColors.calendarOnTertiaryContainer,
                    title: 'PTM Meeting',
                    body: 'Term 2 evaluation discussion',
                    onTap: onPtmTap,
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

class _HighlightCard extends StatelessWidget {
  const _HighlightCard({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.date,
    required this.dateColor,
    required this.title,
    required this.body,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String date;
  final Color dateColor;
  final String title;
  final String body;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.calendarBento,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: iconBackground,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, size: 20, color: iconColor),
                    ),
                    Text(
                      date,
                      style: AppTypography.calendarLabelSm.copyWith(
                        color: dateColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: AppTypography.calendarLabelLg.copyWith(
                    color: StitchColors.onSurfaceFixed,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  body,
                  style: AppTypography.calendarBodySm.copyWith(
                    color: StitchColors.onSurfaceVariantFixed,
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

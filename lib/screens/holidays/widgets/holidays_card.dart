import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../holidays_data.dart';

/// A single `holiday-card` row with the reference 52px icon tile, dual date
/// line, local-language chip and subtle press feedback.
class HolidaysCard extends StatefulWidget {
  const HolidaysCard({super.key, required this.holiday, required this.onTap});

  final HolidayItem holiday;
  final VoidCallback onTap;

  @override
  State<HolidaysCard> createState() => _HolidaysCardState();
}

class _HolidaysCardState extends State<HolidaysCard> {
  double _scale = 1.0;

  void _setPressed(bool pressed) {
    setState(() => _scale = pressed ? 0.99 : 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final item = widget.holiday;
    final style = item.tone.style(palette);

    return AnimatedScale(
      scale: _scale,
      duration: const Duration(milliseconds: 120),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          onTapDown: (_) => _setPressed(true),
          onTapUp: (_) => _setPressed(false),
          onTapCancel: () => _setPressed(false),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: palette.holidaysCard,
              borderRadius: BorderRadius.circular(12),
              boxShadow: AppShadows.holidaysCard,
            ),
            child: Row(
              children: [
                _IconTile(
                  icon: item.icon,
                  color: style.icon,
                  background: style.tile,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.title,
                              style: AppTypography.holidaysCardTitle.copyWith(
                                color: palette.holidaysInk,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: style.badgeBackground,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              item.duration,
                              style: AppTypography.holidaysBadge.copyWith(
                                color: style.badgeForeground,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.adDate,
                        style: AppTypography.holidaysBody.copyWith(
                          color: palette.holidaysMuted,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              item.shortBsDate,
                              style: AppTypography.holidaysSmall.copyWith(
                                color: palette.primary,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              color: palette.holidaysOutline,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: style.scriptBackground,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                item.shortNepali,
                                style: AppTypography.holidaysBadge.copyWith(
                                  color: style.scriptForeground,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right,
                  size: 22,
                  color: palette.holidaysOutline,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({
    required this.icon,
    required this.color,
    required this.background,
  });

  final IconData icon;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 28, color: color),
    );
  }
}

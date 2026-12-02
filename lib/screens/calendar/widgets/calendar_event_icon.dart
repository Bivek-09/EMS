import 'package:flutter/material.dart';

import '../../../core/theme/theme_controller.dart';
import '../calendar_data.dart';

/// Shared 44x44 rounded icon tile used by the event cards and detail sheet.
/// Its colours come from the Stitch `categoryColor` tokens.
class CalendarEventIcon extends StatelessWidget {
  const CalendarEventIcon({
    super.key,
    required this.event,
    this.size = 44,
    this.radius = 12,
    this.iconSize = 24,
  });

  final CalendarEvent event;
  final double size;
  final double radius;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: CalendarData.surfaceColor(event.surface),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(
        event.icon,
        size: iconSize,
        color: CalendarData.foregroundColor(event.tone, palette),
      ),
    );
  }
}

import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../calendar_data.dart';
import 'calendar_event_icon.dart';

/// Native equivalent of the reference `#eventModal`: a blurred scrim and a
/// bottom-aligned sheet capped at 751px with details, guidelines and actions.
Future<void> showCalendarEventSheet({
  required BuildContext context,
  required CalendarEvent event,
  required bool initiallySet,
  required ValueChanged<bool> onReminderChanged,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Event details',
    barrierColor: StitchColors.calendarBlackOverlay,
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (context, animation, secondaryAnimation) => _EventDetailSheet(
      event: event,
      initiallySet: initiallySet,
      onReminderChanged: onReminderChanged,
    ),
  );
}

class _EventDetailSheet extends StatefulWidget {
  const _EventDetailSheet({
    required this.event,
    required this.initiallySet,
    required this.onReminderChanged,
  });

  final CalendarEvent event;
  final bool initiallySet;
  final ValueChanged<bool> onReminderChanged;

  @override
  State<_EventDetailSheet> createState() => _EventDetailSheetState();
}

class _EventDetailSheetState extends State<_EventDetailSheet> {
  late bool _reminderSet = widget.initiallySet;

  void _toggleReminder() {
    setState(() => _reminderSet = !_reminderSet);
    widget.onReminderChanged(_reminderSet);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final event = widget.event;

    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
              child: const SizedBox.expand(),
            ),
          ),
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const SizedBox.expand(),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 512, maxHeight: 751),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: palette.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                boxShadow: AppShadows.calendarSheet,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: Container(
                        width: 48,
                        height: 6,
                        decoration: BoxDecoration(
                          color: StitchColors.calendarSurfaceVariant,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Icon, category pill, title and close.
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CalendarEventIcon(
                                event: event,
                                size: 48,
                                radius: 16,
                                iconSize: 28,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: StitchColors
                                            .calendarSecondaryContainer,
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                      child: Text(
                                        event.category.toUpperCase(),
                                        style: AppTypography.calendarLabelSm
                                            .copyWith(
                                              color: StitchColors
                                                  .calendarOnSecondaryContainer,
                                              letterSpacing: 0.5,
                                            ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      event.title,
                                      style: AppTypography.calendarHeadlineSm
                                          .copyWith(
                                            color: StitchColors.onSurfaceFixed,
                                            fontWeight: FontWeight.w700,
                                            height: 1.4,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => Navigator.of(context).pop(),
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: StitchColors.surfaceContainer,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                size: 20,
                                color: StitchColors.onSurfaceFixed,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Time / venue / coordinator grid.
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: StitchColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _DetailRow(
                            icon: Icons.schedule,
                            label: 'Time & Duration',
                            value: event.time,
                          ),
                          const SizedBox(height: 8),
                          _DetailRow(
                            icon: Icons.location_on,
                            label: 'Venue Location',
                            value: event.location,
                          ),
                          const SizedBox(height: 8),
                          _DetailRow(
                            icon: Icons.person,
                            label: 'Faculty Coordinator',
                            value: event.coordinator,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    Text(
                      'Description & Guidelines',
                      style: AppTypography.calendarLabelLg.copyWith(
                        color: StitchColors.onSurfaceFixed,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      event.description,
                      style: AppTypography.calendarBodyMd.copyWith(
                        color: StitchColors.onSurfaceVariantFixed,
                        height: 1.625,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Actions.
                    Row(
                      children: [
                        Expanded(
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: _toggleReminder,
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: _reminderSet
                                      ? StitchColors.calendarSecondaryContainer
                                      : palette.primary,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: AppShadows.calendarPrimaryButton,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      _reminderSet
                                          ? Icons.check_circle
                                          : Icons.notifications_active,
                                      size: 18,
                                      color: _reminderSet
                                          ? StitchColors
                                                .calendarOnSecondaryContainer
                                          : palette.onPrimary,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      _reminderSet
                                          ? 'Reminder Set'
                                          : 'Set Reminder',
                                      style: AppTypography.calendarLabelLg
                                          .copyWith(
                                            color: _reminderSet
                                                ? StitchColors
                                                      .calendarOnSecondaryContainer
                                                : palette.onPrimary,
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => Navigator.of(context).pop(),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: StitchColors.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Close',
                                style: AppTypography.calendarLabelLg.copyWith(
                                  color: StitchColors.onSurfaceFixed,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, size: 20, color: StitchColors.calendarSecondary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: AppTypography.calendarLabelSm.copyWith(
                  color: StitchColors.onSurfaceVariantFixed,
                ),
              ),
              Text(
                value,
                style: AppTypography.calendarBodyMd.copyWith(
                  color: StitchColors.onSurfaceFixed,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

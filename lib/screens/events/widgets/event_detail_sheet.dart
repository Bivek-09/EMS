import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../events_data.dart';

/// Full event detail sheet with itinerary, coordinator contact, RSVP state and
/// the three secondary actions from the reference.
Future<void> showEventDetailSheet({
  required BuildContext context,
  required EventItem event,
  required bool registered,
  required int attendees,
  required ValueChanged<bool> onRegistrationChanged,
  required VoidCallback onAddToCalendar,
  required VoidCallback onShare,
  required VoidCallback onContact,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close event details',
    barrierColor: const Color(0x99000000),
    transitionDuration: const Duration(milliseconds: 280),
    pageBuilder: (context, _, _) => _EventDetailSheet(
      event: event,
      initiallyRegistered: registered,
      initialAttendees: attendees,
      onRegistrationChanged: onRegistrationChanged,
      onAddToCalendar: onAddToCalendar,
      onShare: onShare,
      onContact: onContact,
    ),
    transitionBuilder: (context, animation, _, child) => SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
          .animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
              reverseCurve: Curves.easeIn,
            ),
          ),
      child: child,
    ),
  );
}

class _EventDetailSheet extends StatefulWidget {
  const _EventDetailSheet({
    required this.event,
    required this.initiallyRegistered,
    required this.initialAttendees,
    required this.onRegistrationChanged,
    required this.onAddToCalendar,
    required this.onShare,
    required this.onContact,
  });

  final EventItem event;
  final bool initiallyRegistered;
  final int initialAttendees;
  final ValueChanged<bool> onRegistrationChanged;
  final VoidCallback onAddToCalendar;
  final VoidCallback onShare;
  final VoidCallback onContact;

  @override
  State<_EventDetailSheet> createState() => _EventDetailSheetState();
}

class _EventDetailSheetState extends State<_EventDetailSheet> {
  late bool _registered = widget.initiallyRegistered;
  late int _attendees = widget.initialAttendees;

  void _toggleRegistration() {
    setState(() {
      _registered = !_registered;
      _attendees += _registered ? 1 : -1;
    });
    widget.onRegistrationChanged(_registered);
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
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: 412,
                  maxHeight: MediaQuery.sizeOf(context).height * 0.88,
                ),
                child: Material(
                  color: palette.surface,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(32),
                  ),
                  clipBehavior: Clip.antiAlias,
                  elevation: 0,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Container(
                            width: 48,
                            height: 4,
                            decoration: BoxDecoration(
                              color: StitchColors.slate300,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      _Badge(
                                        label: event.categoryLabel
                                            .toUpperCase(),
                                        background: StitchColors.rose50,
                                        foreground: palette.primary,
                                        border: StitchColors.rose100,
                                      ),
                                      const SizedBox(width: 8),
                                      _Badge(
                                        label: event.typeLabel.toUpperCase(),
                                        background: StitchColors.slate100,
                                        foreground: palette.eventsMuted,
                                      ),
                                      if (_registered) ...[
                                        const SizedBox(width: 8),
                                        _Badge(
                                          label: '✓ REGISTERED',
                                          background: StitchColors.emerald50,
                                          foreground: StitchColors.emerald700,
                                          border: StitchColors.emerald700,
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    event.title,
                                    style: AppTypography.eventsHeroTitle
                                        .copyWith(color: palette.eventsInk),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.event,
                                        size: 14,
                                        color: palette.primary,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        event.nepaliDate,
                                        style: AppTypography.eventsMeta
                                            .copyWith(
                                              color: palette.primary,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            _CloseButton(palette: palette),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _InfoGrid(
                          event: event,
                          attendees: _attendees,
                          palette: palette,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'ABOUT THE EVENT',
                          style: AppTypography.eventsSectionTitle.copyWith(
                            color: palette.eventsInk,
                            letterSpacing: 0.6,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          event.description,
                          style: AppTypography.eventsBody.copyWith(
                            color: palette.eventsMuted,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: StitchColors.rose50.withValues(alpha: 0.50),
                            border: Border.all(
                              color: StitchColors.rose100.withValues(
                                alpha: 0.70,
                              ),
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.schedule,
                                    size: 16,
                                    color: palette.primary,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'PROGRAM ITINERARY',
                                    style: AppTypography.eventsSectionTitle
                                        .copyWith(
                                          color: palette.primary,
                                          letterSpacing: 0.6,
                                        ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              for (final slot in event.itinerary) ...[
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 64,
                                      child: Text(
                                        slot.time,
                                        style: AppTypography.eventsMetaSmall
                                            .copyWith(
                                              color: palette.primary,
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        slot.description,
                                        style: AppTypography.eventsMetaSmall
                                            .copyWith(
                                              color: palette.eventsMuted,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: palette.eventsSoft,
                            border: Border.all(color: StitchColors.rose100),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: palette.primary,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    event.initials,
                                    style: AppTypography.eventsBadge.copyWith(
                                      color: palette.onPrimary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      event.coordinator,
                                      style: AppTypography.eventsMeta.copyWith(
                                        color: palette.eventsInk,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      event.coordinatorRole,
                                      style: AppTypography.eventsMetaSmall
                                          .copyWith(color: palette.eventsMuted),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              Material(
                                color: palette.surface,
                                borderRadius: BorderRadius.circular(8),
                                child: InkWell(
                                  onTap: widget.onContact,
                                  borderRadius: BorderRadius.circular(8),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Icon(
                                      Icons.mail_outline,
                                      size: 18,
                                      color: palette.primary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _SecondaryAction(
                                icon: Icons.calendar_month_outlined,
                                label: 'Add to Calendar',
                                palette: palette,
                                onTap: widget.onAddToCalendar,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _SecondaryAction(
                                icon: Icons.share_outlined,
                                label: 'Share Event',
                                palette: palette,
                                onTap: widget.onShare,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Material(
                          color: _registered
                              ? StitchColors.emerald700
                              : palette.primary,
                          borderRadius: BorderRadius.circular(12),
                          child: InkWell(
                            onTap: _toggleRegistration,
                            borderRadius: BorderRadius.circular(12),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    _registered
                                        ? Icons.check_circle
                                        : Icons.how_to_reg,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _registered
                                        ? 'Registered ✓ (Click to Cancel)'
                                        : 'RSVP / Register for Event',
                                    style: AppTypography.eventsPrimaryButton
                                        .copyWith(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.background,
    required this.foreground,
    this.border,
  });

  final String label;
  final Color background;
  final Color foreground;
  final Color? border;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        border: border == null ? null : Border.all(color: border!),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTypography.eventsBadge.copyWith(color: foreground),
      ),
    );
  }
}

class _CloseButton extends StatelessWidget {
  const _CloseButton({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: StitchColors.slate100,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: () => Navigator.of(context).pop(),
        customBorder: const CircleBorder(),
        child: const SizedBox(
          width: 32,
          height: 32,
          child: Icon(Icons.close, size: 16, color: StitchColors.slate500),
        ),
      ),
    );
  }
}

class _InfoGrid extends StatelessWidget {
  const _InfoGrid({
    required this.event,
    required this.attendees,
    required this.palette,
  });

  final EventItem event;
  final int attendees;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: StitchColors.slate50,
        border: Border.all(color: palette.eventsBorder),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                _Info(
                  label: 'DATE',
                  value: event.date,
                  icon: Icons.calendar_month_outlined,
                  palette: palette,
                ),
                _Info(
                  label: 'VENUE',
                  value: event.venue,
                  icon: Icons.location_on_outlined,
                  palette: palette,
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                _Info(
                  label: 'TIME',
                  value: event.time,
                  icon: Icons.schedule,
                  palette: palette,
                ),
                _Info(
                  label: 'REGISTERED',
                  value: '$attendees registered',
                  icon: Icons.group_outlined,
                  palette: palette,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({
    required this.label,
    required this.value,
    required this.icon,
    required this.palette,
  });

  final String label;
  final String value;
  final IconData icon;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.eventsBadge.copyWith(
              color: palette.eventsFaint,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              Icon(icon, size: 13, color: palette.primary),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  value,
                  style: AppTypography.eventsMeta.copyWith(
                    color: palette.eventsInk,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SecondaryAction extends StatelessWidget {
  const _SecondaryAction({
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
      color: StitchColors.slate100,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: palette.eventsInk),
              const SizedBox(width: 6),
              Text(
                label,
                style: AppTypography.eventsButton.copyWith(
                  color: palette.eventsInk,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

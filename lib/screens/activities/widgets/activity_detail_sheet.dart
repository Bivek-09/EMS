import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../activities_data.dart';

/// The Stitch `#bottom-sheet` for one activity. Rendered as a native route
/// with a 60% slate-900 barrier, 2px backdrop blur, 32px top corners, a
/// scrollable detail body and two sticky action buttons.
Future<void> showActivityDetailSheet({
  required BuildContext context,
  required ActivityItem item,
  required bool registered,
  required ValueChanged<bool> onRegistrationChanged,
  required VoidCallback onAddToCalendar,
  required VoidCallback onShare,
  required VoidCallback onCall,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close activity details',
    barrierColor: const Color(0x990F172A),
    transitionDuration: const Duration(milliseconds: 280),
    pageBuilder: (context, _, _) => _ActivityDetailSheet(
      item: item,
      initiallyRegistered: registered,
      onRegistrationChanged: onRegistrationChanged,
      onAddToCalendar: onAddToCalendar,
      onShare: onShare,
      onCall: onCall,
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

class _ActivityDetailSheet extends StatefulWidget {
  const _ActivityDetailSheet({
    required this.item,
    required this.initiallyRegistered,
    required this.onRegistrationChanged,
    required this.onAddToCalendar,
    required this.onShare,
    required this.onCall,
  });

  final ActivityItem item;
  final bool initiallyRegistered;
  final ValueChanged<bool> onRegistrationChanged;
  final VoidCallback onAddToCalendar;
  final VoidCallback onShare;
  final VoidCallback onCall;

  @override
  State<_ActivityDetailSheet> createState() => _ActivityDetailSheetState();
}

class _ActivityDetailSheetState extends State<_ActivityDetailSheet> {
  late bool _registered = widget.initiallyRegistered;
  bool _calendarAdded = false;

  void _toggleRegistration() {
    setState(() => _registered = !_registered);
    widget.onRegistrationChanged(_registered);
  }

  void _addToCalendar() {
    setState(() => _calendarAdded = true);
    widget.onAddToCalendar();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final item = widget.item;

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
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.88,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: palette.surface,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  border: Border(top: BorderSide(color: palette.border)),
                  boxShadow: AppShadows.routineSheet,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Drag handle (w-12 h-1.5, pt-3 pb-1.5).
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 12, 0, 6),
                      child: Center(
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Container(
                            width: 48,
                            height: 6,
                            decoration: BoxDecoration(
                              color: palette.isDark
                                  ? StitchColors.slate600
                                  : StitchColors.slate300,
                              borderRadius: BorderRadius.circular(
                                AppRadii.pill,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Header row.
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: palette.isDark
                                ? palette.border
                                : StitchColors.slate100,
                          ),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _Banner(item: item),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 4,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    _Badge(
                                      label: item.category.toUpperCase(),
                                      style: ActivityBadgeStyle(
                                        palette.primary,
                                        palette.activitiesPrimaryLight,
                                      ),
                                      radius: 6,
                                      letterSpacing: 1.0,
                                    ),
                                    _Badge(
                                      label: item.modalStatus,
                                      style: item.statusStyle,
                                      radius: AppRadii.pill,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.fullTitle,
                                  style: AppTypography.titleMedium.copyWith(
                                    color: palette.isDark
                                        ? palette.textStrong
                                        : StitchColors.slate900,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          InkWell(
                            onTap: () => Navigator.of(context).pop(),
                            borderRadius: BorderRadius.circular(AppRadii.pill),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: palette.isDark
                                    ? palette.secondary
                                    : StitchColors.slate100,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.close,
                                size: 20,
                                color: palette.isDark
                                    ? palette.textMuted
                                    : StitchColors.slate500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Scrollable detail body (px-5 py-3.5 space-y-4).
                    Flexible(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _InfoGrid(item: item),
                            const SizedBox(height: 16),
                            _CoordinatorCard(
                              item: item,
                              onShare: widget.onShare,
                              onCall: widget.onCall,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'PROGRAM OVERVIEW & HIGHLIGHTS',
                              style: AppTypography.activitiesSectionHeading
                                  .copyWith(
                                    color: palette.isDark
                                        ? palette.textPrimary
                                        : StitchColors.slate700,
                                  ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.description,
                              style: AppTypography.activitiesBody.copyWith(
                                color: palette.isDark
                                    ? palette.textMuted
                                    : StitchColors.slate600,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Column(
                              children: [
                                for (final highlight in item.highlights)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 6),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Icon(
                                          Icons.check_circle,
                                          size: 14,
                                          color: palette.primary,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            highlight,
                                            style: AppTypography
                                                .activitiesHighlight
                                                .copyWith(
                                                  color: palette.isDark
                                                      ? palette.textMuted
                                                      : StitchColors.slate600,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Sticky bottom actions.
                    Container(
                      padding: EdgeInsets.fromLTRB(
                        16,
                        16,
                        16,
                        16 + MediaQuery.paddingOf(context).bottom,
                      ),
                      decoration: BoxDecoration(
                        color: palette.surface,
                        border: Border(top: BorderSide(color: palette.border)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _ActionButton(
                              label: _calendarAdded
                                  ? 'Added to Calendar ✓'
                                  : 'Add to Calendar',
                              icon: _calendarAdded ? Icons.check : Icons.add,
                              filled: false,
                              onTap: _addToCalendar,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _ActionButton(
                              label: _registered
                                  ? 'Registered ✓'
                                  : 'Register for Event',
                              icon: _registered ? null : Icons.chevron_right,
                              filled: true,
                              registered: _registered,
                              onTap: _toggleRegistration,
                            ),
                          ),
                        ],
                      ),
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

class _Banner extends StatelessWidget {
  const _Banner({required this.item});

  final ActivityItem item;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 48,
        height: 48,
        child: item.imageAsset != null
            ? Image.asset(item.imageAsset!, fit: BoxFit.cover)
            : Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: palette.isDark
                      ? palette.secondary
                      : item.iconBackground,
                  border: Border.all(color: palette.border),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  item.icon ?? Icons.event_available_outlined,
                  size: 26,
                  color: item.iconForeground ?? palette.primary,
                ),
              ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.style,
    required this.radius,
    this.letterSpacing = 0,
  });

  final String label;
  final ActivityBadgeStyle style;
  final double radius;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Text(
        label,
        style: AppTypography.activitiesBadge.copyWith(
          color: style.foreground,
          letterSpacing: letterSpacing,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _InfoGrid extends StatelessWidget {
  const _InfoGrid({required this.item});

  final ActivityItem item;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final iconColor = palette.primary;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: palette.activitiesBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: palette.border),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columnWidth = (constraints.maxWidth - 10) / 2;
          return Wrap(
            spacing: 10,
            runSpacing: 12,
            children: [
              _InfoTile(
                width: columnWidth,
                icon: Icons.calendar_today_outlined,
                color: iconColor,
                label: 'Date',
                value: item.dateNepali,
                sub: item.dateEnglish,
              ),
              _InfoTile(
                width: columnWidth,
                icon: Icons.schedule,
                color: iconColor,
                label: 'Timing & Duration',
                value: item.timing,
                sub: item.duration,
              ),
              _InfoTile(
                width: columnWidth,
                icon: Icons.location_on_outlined,
                color: iconColor,
                label: 'Venue',
                value: item.venue,
                sub: item.venueSub,
              ),
              _InfoTile(
                width: columnWidth,
                icon: Icons.people_outline,
                color: iconColor,
                label: 'Eligibility',
                value: item.eligibility,
                sub: item.eligibilitySub,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.width,
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    required this.sub,
  });

  final double width;
  final IconData icon;
  final Color color;
  final String label;
  final String value;
  final String sub;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return SizedBox(
      width: width,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: palette.activitiesPrimaryLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: AppTypography.activitiesInfoLabel.copyWith(
                    color: palette.textMuted,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: AppTypography.activitiesInfoValue.copyWith(
                    color: palette.isDark
                        ? palette.textStrong
                        : StitchColors.slate800,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 1),
                Text(
                  sub,
                  style: AppTypography.activitiesInfoSub.copyWith(
                    color: palette.isDark
                        ? palette.textMuted
                        : StitchColors.slate400,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CoordinatorCard extends StatelessWidget {
  const _CoordinatorCard({
    required this.item,
    required this.onShare,
    required this.onCall,
  });

  final ActivityItem item;
  final VoidCallback onShare;
  final VoidCallback onCall;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final borderColor = palette.isDark
        ? palette.border
        : const Color(0xCCD1D5DB); // slate-200/80

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: palette.primary,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              item.coordinatorInitials,
              style: AppTypography.activitiesInfoValue.copyWith(
                color: palette.onPrimary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'COORDINATOR / IN-CHARGE',
                  style: AppTypography.activitiesCoordinatorLabel.copyWith(
                    color: palette.textMuted,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 1),
                Text(
                  item.coordinator,
                  style: AppTypography.activitiesInfoValue.copyWith(
                    color: palette.isDark
                        ? palette.textStrong
                        : StitchColors.slate800,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  item.coordinatorContact,
                  style: AppTypography.activitiesCoordinatorContact.copyWith(
                    color: palette.textMuted,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _SmallIconButton(
            tooltip: 'Share Activity',
            icon: Icons.share_outlined,
            color: palette.isDark ? palette.textMuted : StitchColors.slate600,
            onTap: onShare,
          ),
          const SizedBox(width: 6),
          _SmallIconButton(
            tooltip: 'Call coordinator',
            icon: Icons.call_outlined,
            color: palette.primary,
            onTap: onCall,
          ),
        ],
      ),
    );
  }
}

class _SmallIconButton extends StatelessWidget {
  const _SmallIconButton({
    required this.tooltip,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: palette.isDark ? palette.secondary : StitchColors.slate50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: palette.isDark ? palette.border : StitchColors.gray200,
              ),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.filled,
    required this.onTap,
    this.icon,
    this.registered = false,
  });

  final String label;
  final bool filled;
  final VoidCallback onTap;
  final IconData? icon;
  final bool registered;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final background = registered
        ? const Color(0xFF059669) // emerald-600 from the reference script
        : filled
        ? palette.primary
        : Colors.transparent;
    final foreground = filled || registered
        ? palette.onPrimary
        : palette.primary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(12),
            border: filled || registered
                ? null
                : Border.all(color: palette.primary),
            boxShadow: filled || registered ? AppShadows.action : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: foreground),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: AppTypography.activitiesButton.copyWith(
                    color: foreground,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

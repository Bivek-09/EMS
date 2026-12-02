import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../holidays_data.dart';

/// Presents the reference `#holidayModal` bottom sheet with dual-calendar
/// dates, the operational suspension notice and the two interactive actions.
Future<void> showHolidayDetailSheet({
  required BuildContext context,
  required HolidayItem holiday,
  required VoidCallback onAddToCalendar,
  required VoidCallback onDownload,
  String? descriptionOverride,
}) {
  final palette = AppColors.of(context);

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: StitchColors.scrimModal,
    builder: (sheetContext) => Stack(
      children: [
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: const SizedBox.expand(),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: _HolidaySheet(
            holiday: holiday,
            description: descriptionOverride ?? holiday.description,
            palette: palette,
            onAddToCalendar: onAddToCalendar,
            onDownload: onDownload,
          ),
        ),
      ],
    ),
  );
}

class _HolidaySheet extends StatefulWidget {
  const _HolidaySheet({
    required this.holiday,
    required this.description,
    required this.palette,
    required this.onAddToCalendar,
    required this.onDownload,
  });

  final HolidayItem holiday;
  final String description;
  final AppPalette palette;
  final VoidCallback onAddToCalendar;
  final VoidCallback onDownload;

  @override
  State<_HolidaySheet> createState() => _HolidaySheetState();
}

class _HolidaySheetState extends State<_HolidaySheet> {
  bool _synced = false;

  void _handleSync() {
    setState(() => _synced = true);
    widget.onAddToCalendar();
  }

  @override
  Widget build(BuildContext context) {
    final palette = widget.palette;
    final holiday = widget.holiday;
    final style = holiday.tone.style(palette);

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: 480,
        maxHeight: MediaQuery.sizeOf(context).height * 0.85,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: palette.holidaysCard,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 32,
              offset: Offset(0, -8),
            ),
          ],
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            20 + MediaQuery.paddingOf(context).bottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle.
              Center(
                child: Container(
                  width: 48,
                  height: 6,
                  decoration: BoxDecoration(
                    color: palette.holidaysOutline.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _Header(holiday: holiday, style: style, palette: palette),
              const SizedBox(height: 12),
              _DateDetails(holiday: holiday, palette: palette),
              const SizedBox(height: 12),
              _OperationalNotice(palette: palette),
              const SizedBox(height: 16),
              Text(
                'Administrative Note',
                style: AppTypography.holidaysLabel.copyWith(
                  color: palette.holidaysInk,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.description,
                style: AppTypography.holidaysBody.copyWith(
                  color: palette.holidaysMuted,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _handleSync,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: palette.primary,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x29000000),
                                blurRadius: 6,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.event_available,
                                size: 18,
                                color: palette.onPrimary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _synced ? 'Synced!' : 'Add to Calendar',
                                style: AppTypography.holidaysLabel.copyWith(
                                  color: palette.onPrimary,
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
                      onTap: widget.onDownload,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 56,
                        height: 44,
                        decoration: BoxDecoration(
                          color: palette.holidaysHigh,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.file_download,
                          size: 20,
                          color: palette.holidaysInk,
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
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.holiday,
    required this.style,
    required this.palette,
  });

  final HolidayItem holiday;
  final HolidayStyle style;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: style.badgeBackground,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  holiday.pill,
                  style: AppTypography.holidaysBadge.copyWith(
                    color: style.badgeForeground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                holiday.title,
                style: AppTypography.holidaysModalTitle.copyWith(
                  color: palette.holidaysInk,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                holiday.nepaliTitle,
                style: AppTypography.holidaysBody.copyWith(
                  color: palette.secondary,
                  fontWeight: FontWeight.w500,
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
            customBorder: const CircleBorder(),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: palette.holidaysHigh,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.close, size: 20, color: palette.holidaysMuted),
            ),
          ),
        ),
      ],
    );
  }
}

class _DateDetails extends StatelessWidget {
  const _DateDetails({required this.holiday, required this.palette});

  final HolidayItem holiday;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.holidaysSoft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.calendar_today, size: 18, color: palette.primary),
              const SizedBox(width: 6),
              Text(
                'Gregorian (A.D.)',
                style: AppTypography.holidaysBody.copyWith(
                  color: palette.holidaysMuted,
                ),
              ),
              const Spacer(),
              Flexible(
                child: Text(
                  holiday.adDate,
                  style: AppTypography.holidaysBody.copyWith(
                    color: palette.holidaysInk,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.event, size: 18, color: palette.secondary),
              const SizedBox(width: 6),
              Text(
                'Bikram Sambat (B.S.)',
                style: AppTypography.holidaysBody.copyWith(
                  color: palette.holidaysMuted,
                ),
              ),
              const Spacer(),
              Flexible(
                child: Text(
                  holiday.bsDate,
                  style: AppTypography.holidaysBody.copyWith(
                    color: palette.primary,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: palette.holidaysCard.withValues(alpha: 0.70),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Text(
                  'School Reopens',
                  style: AppTypography.holidaysSmall.copyWith(
                    color: palette.holidaysMuted,
                  ),
                ),
                const Spacer(),
                Flexible(
                  child: Text(
                    holiday.reopen,
                    style: AppTypography.holidaysSmall.copyWith(
                      color: palette.primary,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.end,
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

class _OperationalNotice extends StatelessWidget {
  const _OperationalNotice({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: palette.holidaysErrorBackground.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.lock, size: 18, color: StitchColors.holidaysError),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Campus Offices, Transport & Academic Classes Suspended',
              style: AppTypography.holidaysSmall.copyWith(
                color: palette.holidaysErrorForeground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

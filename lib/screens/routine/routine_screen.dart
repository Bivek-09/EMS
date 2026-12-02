import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import 'routine_data.dart';
import 'widgets/calendar_jump_dialog.dart';
import 'widgets/day_schedule.dart';
import 'widgets/month_routine.dart';
import 'widgets/period_sheet.dart';
import '../shell/app_bottom_nav.dart';
import 'widgets/routine_filters.dart';
import 'widgets/routine_header.dart';

/// First screen of the application — a native Flutter re-engineering of the
/// Routine Stitch reference. The legacy shell is kept intact and reachable via
/// the Home, Account and More tabs (and via the back arrow).
class RoutineScreen extends StatefulWidget {
  const RoutineScreen({
    super.key,
    required this.onOpenHome,
    required this.onOpenAccount,
    required this.onOpenMore,
    this.onBack,
  });

  final VoidCallback onOpenHome;
  final VoidCallback onOpenAccount;
  final VoidCallback onOpenMore;

  /// Back arrow behaviour. Falls back to [onOpenHome] when omitted, which
  /// keeps the legacy root navigation working for standalone uses.
  final VoidCallback? onBack;

  @override
  State<RoutineScreen> createState() => _RoutineScreenState();
}

class _RoutineScreenState extends State<RoutineScreen> {
  String _activeDay = 'mon';
  bool _isWeekView = true;
  late final Map<String, List<RoutinePeriod>> _schedules;

  OverlayEntry? _toastEntry;
  Timer? _toastTimer;

  @override
  void initState() {
    super.initState();
    _schedules = RoutineData.createSchedules();
  }

  @override
  void dispose() {
    _toastTimer?.cancel();
    _toastEntry?.remove();
    super.dispose();
  }

  void _showToast(String message, String icon) {
    _toastTimer?.cancel();
    _toastEntry?.remove();

    final entry = OverlayEntry(
      builder: (context) {
        final palette = AppColors.of(context);
        return Positioned(
          top: 64,
          left: 0,
          right: 0,
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.92,
              ),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color:
                      (palette.isDark ? palette.surface : StitchColors.gray900)
                          .withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: StitchColors.whiteAt10),
                  boxShadow: AppShadows.routineToast,
                ),
                child: Row(
                  children: [
                    Text(icon, style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        message,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.routineActionLabel.copyWith(
                          color: palette.isDark
                              ? palette.textPrimary
                              : Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(entry);
    _toastEntry = entry;
    _toastTimer = Timer(const Duration(milliseconds: 2400), () {
      entry.remove();
      if (_toastEntry == entry) _toastEntry = null;
    });
  }

  void _switchDay(String key) {
    if (key == _activeDay) return;
    setState(() => _activeDay = key);
    _showToast('Viewing schedule for ${RoutineData.dayNames[key]}', '📅');
  }

  void _setViewMode(bool week) {
    setState(() => _isWeekView = week);
    _showToast(
      week
          ? 'Switched to Weekly Timetable view'
          : 'Switched to Monthly Academic Overview',
      week ? '📆' : '🗓️',
    );
  }

  void _onMonthDateSelected(int day) {
    if (day >= 16 && day <= 21) {
      const dayMap = {
        16: 'mon',
        17: 'tue',
        18: 'wed',
        19: 'thu',
        20: 'fri',
        21: 'sat',
      };
      _activeDay = dayMap[day]!;
      _setViewMode(true);
      return;
    }
    _showToast('Selected Nov $day, 2026: Regular academic day', '📌');
  }

  void _openPeriodSheet(String dayKey, int index) {
    final period = _schedules[dayKey]![index];
    if (period.isBreak) return;

    showPeriodDetailSheet(
      context: context,
      period: period,
      onContact: () => _showToast('Connecting to ${period.teacher}...', '📞'),
      onWorksheet: () =>
          _showToast('Downloading Homework Worksheet (PDF)...', '📥'),
      onNotes: () =>
          _showToast('Opened Chapter Notes & Reference Materials', '📖'),
      onMarkAttendance: () {
        Navigator.of(context).pop();
        setState(() {
          final periods = _schedules[dayKey]!;
          periods[index] = periods[index].markCompleted();
        });
        _showToast('Attendance verified for ${period.subject}!', '✅');
      },
    );
  }

  void _openJumpDialog() {
    showCalendarJumpDialog(
      context: context,
      activeDay: _activeDay,
      onDaySelected: (key) {
        Navigator.of(context).pop();
        if (!_isWeekView) _setViewMode(true);
        _switchDay(key);
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final background = palette.isDark
        ? palette.background
        : palette.primary == StitchColors.primary
        ? StitchColors.routineAppBg
        : palette.background;

    final nextIndex = RoutineData.dayOrder.indexOf(_activeDay) + 1;
    final nextKey =
        RoutineData.dayOrder[nextIndex % RoutineData.dayOrder.length];

    return Scaffold(
      backgroundColor: background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RoutineHeader(
            onBack: widget.onBack ?? widget.onOpenHome,
            onCalendarTap: _openJumpDialog,
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
              children: [
                ViewFilters(
                  isWeekView: _isWeekView,
                  activeDay: _activeDay,
                  onViewModeChanged: _setViewMode,
                  onDayChanged: _switchDay,
                ),
                const SizedBox(height: 16),
                if (_isWeekView) ...[
                  DayScheduleGroup(
                    dayKey: _activeDay,
                    periods: _schedules[_activeDay]!,
                    isPrimary: true,
                    onPeriodTap: (index) => _openPeriodSheet(_activeDay, index),
                  ),
                  const SizedBox(height: 16),
                  Opacity(
                    opacity: 0.90,
                    child: DayScheduleGroup(
                      dayKey: nextKey,
                      periods: _schedules[nextKey]!,
                      isPrimary: false,
                      onPeriodTap: (index) => _openPeriodSheet(nextKey, index),
                    ),
                  ),
                ] else
                  MonthRoutine(onDateSelected: _onMonthDateSelected),
              ],
            ),
          ),
          const AppBottomNav(),
        ],
      ),
    );
  }
}

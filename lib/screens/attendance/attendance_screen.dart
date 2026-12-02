import 'package:flutter/material.dart';

import '../../core/design_system.dart';
import '../../core/navigation/app_navigation.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/floating_toast.dart';
import '../profile/profile_data.dart';
import '../shell/app_bottom_nav.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({
    super.key,
    this.onBack,
    required this.onHomeTap,
    required this.onAccountTap,
    required this.onMoreTap,
  });

  final VoidCallback? onBack;
  final VoidCallback onHomeTap;
  final VoidCallback onAccountTap;
  final VoidCallback onMoreTap;

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

enum _AttendanceStatus { present, absent, leave, holiday }

class _AttendanceDay {
  const _AttendanceDay({
    required this.day,
    required this.status,
    required this.inTime,
    required this.outTime,
    required this.note,
  });

  final int day;
  final _AttendanceStatus status;
  final String inTime;
  final String outTime;
  final String note;
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  int _monthIndex = 0;
  String _filter = 'all';
  int _selectedDay = 19;

  static const _months = [
    (name: 'November 2026', nepali: 'Kartik 2082', working: 24, saturdays: 4),
    (name: 'December 2026', nepali: 'Mangsir 2082', working: 23, saturdays: 4),
    (name: 'October 2026', nepali: 'Ashwin 2082', working: 22, saturdays: 5),
  ];

  static const List<_AttendanceDay> _days = [
    _AttendanceDay(day: 1, status: _AttendanceStatus.present, inTime: '08:40 AM', outTime: '03:30 PM', note: 'Regular School Attendance'),
    _AttendanceDay(day: 2, status: _AttendanceStatus.present, inTime: '08:35 AM', outTime: '03:30 PM', note: 'Morning assembly presenter'),
    _AttendanceDay(day: 3, status: _AttendanceStatus.present, inTime: '08:48 AM', outTime: '03:30 PM', note: 'On time'),
    _AttendanceDay(day: 4, status: _AttendanceStatus.present, inTime: '08:41 AM', outTime: '03:30 PM', note: 'Attended Math Olympiad session'),
    _AttendanceDay(day: 5, status: _AttendanceStatus.present, inTime: '08:50 AM', outTime: '03:30 PM', note: 'Regular School Day'),
    _AttendanceDay(day: 6, status: _AttendanceStatus.present, inTime: '08:44 AM', outTime: '03:30 PM', note: 'Computer Lab project submitted'),
    _AttendanceDay(day: 7, status: _AttendanceStatus.holiday, inTime: '--', outTime: '--', note: 'Saturday School Weekend'),
    _AttendanceDay(day: 8, status: _AttendanceStatus.present, inTime: '08:40 AM', outTime: '03:30 PM', note: 'Regular School Day'),
    _AttendanceDay(day: 9, status: _AttendanceStatus.present, inTime: '08:38 AM', outTime: '03:30 PM', note: 'Science practical complete'),
    _AttendanceDay(day: 10, status: _AttendanceStatus.present, inTime: '08:45 AM', outTime: '03:30 PM', note: 'Sports day preparation drill'),
    _AttendanceDay(day: 11, status: _AttendanceStatus.leave, inTime: '--', outTime: '--', note: 'Approved Medical Leave (Fever)'),
    _AttendanceDay(day: 12, status: _AttendanceStatus.present, inTime: '08:52 AM', outTime: '03:30 PM', note: 'Returned after medical leave'),
    _AttendanceDay(day: 13, status: _AttendanceStatus.present, inTime: '08:39 AM', outTime: '03:30 PM', note: 'Full day attendance'),
    _AttendanceDay(day: 14, status: _AttendanceStatus.holiday, inTime: '--', outTime: '--', note: 'Saturday School Weekend'),
    _AttendanceDay(day: 15, status: _AttendanceStatus.present, inTime: '08:46 AM', outTime: '03:30 PM', note: 'Regular School Day'),
    _AttendanceDay(day: 16, status: _AttendanceStatus.present, inTime: '08:40 AM', outTime: '03:30 PM', note: 'Mathematics Unit assessment'),
    _AttendanceDay(day: 17, status: _AttendanceStatus.absent, inTime: '--', outTime: '--', note: 'Uninformed Absence recorded'),
    _AttendanceDay(day: 18, status: _AttendanceStatus.present, inTime: '08:45 AM', outTime: '03:30 PM', note: 'Parent explanation verified'),
    _AttendanceDay(day: 19, status: _AttendanceStatus.present, inTime: '08:42 AM', outTime: '03:35 PM', note: 'Attended all morning practical sessions, Science lab and extracurricular games.'),
    _AttendanceDay(day: 20, status: _AttendanceStatus.present, inTime: '08:40 AM', outTime: '03:30 PM', note: 'Regular School Day'),
    _AttendanceDay(day: 21, status: _AttendanceStatus.holiday, inTime: '--', outTime: '--', note: 'Saturday School Weekend'),
    _AttendanceDay(day: 22, status: _AttendanceStatus.present, inTime: '08:43 AM', outTime: '03:30 PM', note: 'English Essay Competition'),
    _AttendanceDay(day: 23, status: _AttendanceStatus.present, inTime: '08:41 AM', outTime: '03:30 PM', note: 'Regular School Day'),
    _AttendanceDay(day: 24, status: _AttendanceStatus.present, inTime: '08:45 AM', outTime: '03:30 PM', note: 'Social Studies field study'),
    _AttendanceDay(day: 25, status: _AttendanceStatus.present, inTime: '08:40 AM', outTime: '03:30 PM', note: 'Debate competition participant'),
    _AttendanceDay(day: 26, status: _AttendanceStatus.present, inTime: '08:39 AM', outTime: '03:30 PM', note: 'Regular School Day'),
    _AttendanceDay(day: 27, status: _AttendanceStatus.present, inTime: '08:44 AM', outTime: '03:30 PM', note: 'Weekly physical training'),
    _AttendanceDay(day: 28, status: _AttendanceStatus.holiday, inTime: '--', outTime: '--', note: 'Saturday School Weekend'),
    _AttendanceDay(day: 29, status: _AttendanceStatus.present, inTime: '08:40 AM', outTime: '03:30 PM', note: 'Regular School Day'),
    _AttendanceDay(day: 30, status: _AttendanceStatus.present, inTime: '08:42 AM', outTime: '03:30 PM', note: 'Month-end wrap up'),
  ];

  _AttendanceDay get _selected =>
      _days.firstWhere((d) => d.day == _selectedDay, orElse: () => _days.last);

  int get _presentCount => _days.where((d) => d.status == _AttendanceStatus.present).length;
  int get _absentCount => _days.where((d) => d.status == _AttendanceStatus.absent).length;
  int get _leaveCount => _days.where((d) => d.status == _AttendanceStatus.leave).length;

  bool _matchesFilter(_AttendanceDay d) {
    return switch (_filter) {
      'present' => d.status == _AttendanceStatus.present,
      'absent' => d.status == _AttendanceStatus.absent,
      'leave' => d.status == _AttendanceStatus.leave,
      _ => true,
    };
  }

  Future<void> _showLeaveSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _LeaveRequestSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final month = _months[_monthIndex];
    final profile = ProfileData.initial;
    final total = TermSnapshot.current.attendanceDays;
    final daysMatch = RegExp(r'(\d+)\s*of\s*(\d+)').firstMatch(total);
    final presentTotal = daysMatch != null ? int.parse(daysMatch.group(1)!) : 178;
    final totalDays = daysMatch != null ? int.parse(daysMatch.group(2)!) : 189;
    final absentTotal = (totalDays - presentTotal - 5).clamp(0, totalDays);
    final leaveTotal = 5;
    final overallPct = totalDays > 0 ? presentTotal / totalDays * 100 : 0.0;

    return Scaffold(
      backgroundColor: palette.background,
      body: Column(
        children: [
          _Header(onBack: widget.onBack ?? () => AppNavigation.handleBack(context)),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
              children: [
                _StudentCard(profile: profile),
                const SizedBox(height: 16),
                _OverviewCard(
                  overallPct: overallPct,
                  totalDays: totalDays,
                  present: presentTotal,
                  absent: absentTotal,
                  leave: leaveTotal,
                ),
                const SizedBox(height: 16),
                _MonthNavigator(
                  month: month.name,
                  nepali: month.nepali,
                  workingDays: month.working,
                  saturdays: month.saturdays,
                  onPrev: () => setState(() => _monthIndex = (_monthIndex - 1 + _months.length) % _months.length),
                  onNext: () => setState(() => _monthIndex = (_monthIndex + 1) % _months.length),
                ),
                const SizedBox(height: 12),
                _FilterTabs(
                  filter: _filter,
                  present: _presentCount,
                  absent: _absentCount,
                  leave: _leaveCount,
                  onChanged: (v) => setState(() => _filter = v),
                ),
                const SizedBox(height: 16),
                _CalendarCard(
                  days: _days,
                  selectedDay: _selectedDay,
                  matchesFilter: _matchesFilter,
                  onSelect: (d) => setState(() => _selectedDay = d),
                ),
                const SizedBox(height: 16),
                _DayDetailCard(day: _selected),
                const SizedBox(height: 16),
                _LeaveCta(onTap: _showLeaveSheet),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 1,
        onTap: (i) {
          if (i == 0) widget.onHomeTap();
          if (i == 1) widget.onAccountTap();
          if (i == 2) AppNavigation.current?.openTab(2);
          if (i == 3) AppNavigation.current?.openTab(3);
          if (i == 4) widget.onMoreTap();
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onBack});
  final VoidCallback onBack;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final top = MediaQuery.viewPaddingOf(context).top;
    return Container(
      padding: EdgeInsets.only(top: top),
      decoration: BoxDecoration(color: palette.primary, boxShadow: AppShadows.header),
      child: SizedBox(
        height: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(onPressed: onBack, icon: const Icon(Icons.arrow_back), color: palette.onPrimary),
              ),
              Text('Attendance', style: AppTypography.titleMedium.copyWith(color: palette.onPrimary, fontWeight: FontWeight.w700, fontSize: 20)),
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  onPressed: () => FloatingToast.show(context, 'Theme settings available in Settings'),
                  icon: const Icon(Icons.palette_outlined),
                  color: palette.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.padding = const EdgeInsets.all(16)});
  final Widget child;
  final EdgeInsets padding;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: palette.border),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: child,
    );
  }
}

class _StudentCard extends StatelessWidget {
  const _StudentCard({required this.profile});
  final StudentProfile profile;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return _Card(
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: palette.primary, width: 1.5), color: palette.secondary),
            child: Icon(Icons.person, color: palette.primary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(profile.fullName, style: AppTypography.titleSmall.copyWith(color: palette.textStrong, fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text('${profile.className} • ${profile.section} • Roll: ${profile.rollNo}', style: AppTypography.bodySmall.copyWith(color: palette.textMuted)),
            ]),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: const Color(0xFFECFDF5), borderRadius: BorderRadius.circular(99), border: Border.all(color: const Color(0xFFA7F3D0))),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle)),
                const SizedBox(width: 6),
                const Text('Enrolled', style: TextStyle(color: Color(0xFF047857), fontSize: 11, fontWeight: FontWeight.w700)),
              ]),
            ),
            const SizedBox(height: 4),
            Text('2082 - 2083', style: AppTypography.bodySmall.copyWith(color: palette.textMuted, fontSize: 10)),
          ]),
        ],
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({required this.overallPct, required this.totalDays, required this.present, required this.absent, required this.leave});
  final double overallPct;
  final int totalDays;
  final int present;
  final int absent;
  final int leave;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final pct = overallPct.clamp(0, 100);
    return _Card(
      child: Column(children: [
        Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('OVERALL ATTENDANCE', style: AppTypography.labelSmall.copyWith(color: palette.textMuted, fontWeight: FontWeight.w700, fontSize: 11, letterSpacing: 0.5)),
            const SizedBox(height: 4),
            Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('${pct.toStringAsFixed(1)}%', style: AppTypography.titleMedium.copyWith(color: palette.textStrong, fontWeight: FontWeight.w800, fontSize: 30, height: 1.1)),
              const SizedBox(width: 8),
              Padding(padding: const EdgeInsets.only(bottom: 4), child: Text('↑ 1.5% this term', style: AppTypography.bodySmall.copyWith(color: const Color(0xFF059669), fontWeight: FontWeight.w600))),
            ]),
          ])),
          SizedBox(
            width: 56, height: 56,
            child: Stack(alignment: Alignment.center, children: [
              CircularProgressIndicator(value: pct / 100, strokeWidth: 5, backgroundColor: palette.border, valueColor: AlwaysStoppedAnimation(palette.primary), strokeCap: StrokeCap.round),
              Text('${pct.round()}%', style: TextStyle(color: palette.primary, fontWeight: FontWeight.w800, fontSize: 11)),
            ]),
          ),
        ]),
        const SizedBox(height: 14),
        Divider(height: 1, color: palette.border),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: _StatPill(label: 'Total', value: '$totalDays', sub: 'Days', bg: palette.background, fg: palette.textStrong, subFg: palette.textMuted)),
          const SizedBox(width: 8),
          Expanded(child: _StatPill(label: 'Present', value: '$present', sub: '${(present / totalDays * 100).toStringAsFixed(1)}%', bg: const Color(0xFFECFDF5), fg: const Color(0xFF065F46), subFg: const Color(0xFF059669))),
          const SizedBox(width: 8),
          Expanded(child: _StatPill(label: 'Absent', value: '$absent', sub: '${(absent / totalDays * 100).toStringAsFixed(1)}%', bg: const Color(0xFFFFF1F2), fg: const Color(0xFF9F1239), subFg: const Color(0xFFE11D48))),
          const SizedBox(width: 8),
          Expanded(child: _StatPill(label: 'Leave', value: '$leave', sub: '${(leave / totalDays * 100).toStringAsFixed(1)}%', bg: const Color(0xFFFFFBEB), fg: const Color(0xFF92400E), subFg: const Color(0xFFD97706))),
        ]),
      ]),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.label, required this.value, required this.sub, required this.bg, required this.fg, required this.subFg});
  final String label, value, sub; final Color bg, fg, subFg;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: Column(children: [
        Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: subFg)),
        const SizedBox(height: 2),
        Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: fg)),
        Text(sub, style: TextStyle(fontSize: 9, color: subFg)),
      ]),
    );
  }
}

class _MonthNavigator extends StatelessWidget {
  const _MonthNavigator({required this.month, required this.nepali, required this.workingDays, required this.saturdays, required this.onPrev, required this.onNext});
  final String month, nepali; final int workingDays, saturdays; final VoidCallback onPrev, onNext;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return _Card(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(children: [
        IconButton(onPressed: onPrev, icon: const Icon(Icons.chevron_left), color: palette.textMuted),
        Expanded(child: Column(children: [
          Wrap(alignment: WrapAlignment.center, crossAxisAlignment: WrapCrossAlignment.center, spacing: 6, runSpacing: 4, children: [
            Text(month, style: AppTypography.bodyMedium.copyWith(color: palette.textStrong, fontWeight: FontWeight.w700)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: palette.secondary, borderRadius: BorderRadius.circular(99)),
              child: Text(nepali, style: TextStyle(color: palette.primary, fontSize: 10, fontWeight: FontWeight.w600)),
            ),
          ]),
          const SizedBox(height: 2),
          Text('$workingDays Working Days • $saturdays Saturdays', style: AppTypography.bodySmall.copyWith(color: palette.textMuted, fontSize: 10)),
        ])),
        IconButton(onPressed: onNext, icon: const Icon(Icons.chevron_right), color: palette.textMuted),
      ]),
    );
  }
}

class _FilterTabs extends StatelessWidget {
  const _FilterTabs({required this.filter, required this.present, required this.absent, required this.leave, required this.onChanged});
  final String filter; final int present, absent, leave; final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    Widget tab(String key, String label) {
      final active = filter == key;
      return Expanded(child: GestureDetector(
        onTap: () => onChanged(key),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(color: active ? palette.surface : Colors.transparent, borderRadius: BorderRadius.circular(10), boxShadow: active ? [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 4)] : null),
          alignment: Alignment.center,
          child: Text(label, style: TextStyle(fontSize: 11, fontWeight: active ? FontWeight.w700 : FontWeight.w600, color: active ? palette.primary : palette.textMuted)),
        ),
      ));
    }
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: palette.isDark ? palette.surface : const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        tab('all', 'All Days'),
        tab('present', 'Present ($present)'),
        tab('absent', 'Absent ($absent)'),
        tab('leave', 'Leave ($leave)'),
      ]),
    );
  }
}

class _CalendarCard extends StatelessWidget {
  const _CalendarCard({required this.days, required this.selectedDay, required this.matchesFilter, required this.onSelect});
  final List<_AttendanceDay> days;
  final int selectedDay;
  final bool Function(_AttendanceDay) matchesFilter;
  final ValueChanged<int> onSelect;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    const weekdays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    return _Card(
      child: Column(children: [
        Row(children: weekdays.map((w) => Expanded(child: Center(child: Text(w, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: w == 'Sat' ? const Color(0xFFF43F5E) : palette.textMuted))))).toList()),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: days.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, mainAxisSpacing: 6, crossAxisSpacing: 4, childAspectRatio: 0.95),
          itemBuilder: (context, i) {
            final d = days[i];
            final selected = d.day == selectedDay;
            final dimmed = !matchesFilter(d);
            final isSat = d.day % 7 == 0;
            Color dotColor = switch (d.status) {
              _AttendanceStatus.present => const Color(0xFF10B981),
              _AttendanceStatus.absent => const Color(0xFFF43F5E),
              _AttendanceStatus.leave => const Color(0xFFF59E0B),
              _AttendanceStatus.holiday => palette.textMuted.withValues(alpha: 0.4),
            };
            return Opacity(
              opacity: dimmed ? 0.3 : 1,
              child: InkWell(
                onTap: () => onSelect(d.day),
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  decoration: BoxDecoration(
                    color: selected ? palette.secondary : null,
                    borderRadius: BorderRadius.circular(10),
                    border: selected ? Border.all(color: palette.primary, width: 1.5) : null,
                  ),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text('${d.day}', style: TextStyle(fontSize: 12, fontWeight: selected ? FontWeight.w800 : FontWeight.w500, color: selected ? palette.primary : (isSat ? const Color(0xFFE11D48) : palette.textStrong))),
                    const SizedBox(height: 3),
                    Container(width: 6, height: 6, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle)),
                  ]),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        Divider(height: 1, color: palette.border),
        const SizedBox(height: 12),
        const Wrap(spacing: 12, runSpacing: 8, alignment: WrapAlignment.spaceBetween, children: [
          _Legend(color: Color(0xFF10B981), label: 'Present'),
          _Legend(color: Color(0xFFF43F5E), label: 'Absent'),
          _Legend(color: Color(0xFFF59E0B), label: 'Leave'),
          _Legend(color: Color(0xFF94A3B8), label: 'Weekend/Holiday'),
        ]),
      ]),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});
  final Color color; final String label;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
      const SizedBox(width: 6),
      Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: palette.textMuted)),
    ]);
  }
}

class _DayDetailCard extends StatelessWidget {
  const _DayDetailCard({required this.day});
  final _AttendanceDay day;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final weekday = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'][(day.day - 1) % 7];
    final (statusLabel, statusBg, statusFg, statusIcon) = switch (day.status) {
      _AttendanceStatus.present => ('Present (On Time)', const Color(0xFFD1FAE5), const Color(0xFF065F46), Icons.check),
      _AttendanceStatus.absent => ('Absent', const Color(0xFFFFE4E6), const Color(0xFF9F1239), Icons.close),
      _AttendanceStatus.leave => ('Approved Leave', const Color(0xFFFEF3C7), const Color(0xFF92400E), Icons.event_busy),
      _AttendanceStatus.holiday => ('Weekend Holiday', const Color(0xFFF1F5F9), const Color(0xFF334155), Icons.weekend),
    };
    return _Card(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('DAY DETAILS', style: AppTypography.labelSmall.copyWith(color: palette.textMuted, fontWeight: FontWeight.w700, fontSize: 11, letterSpacing: 0.5)),
        const SizedBox(height: 6),
        Row(children: [
          Expanded(child: Text('$weekday, Nov ${day.day}, 2026', style: AppTypography.titleSmall.copyWith(color: palette.textStrong, fontWeight: FontWeight.w700))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(99)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(statusIcon, size: 14, color: statusFg),
              const SizedBox(width: 4),
              Text(statusLabel, style: TextStyle(color: statusFg, fontSize: 11, fontWeight: FontWeight.w700)),
            ]),
          ),
        ]),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: _DetailInfo(title: 'RFID In-Time', value: day.inTime, icon: Icons.schedule, iconColor: const Color(0xFF059669), sub: day.status == _AttendanceStatus.present ? 'Gate 1 • Scanner OK' : day.note)),
          const SizedBox(width: 10),
          Expanded(child: _DetailInfo(title: 'RFID Out-Time', value: day.outTime, icon: Icons.logout, iconColor: const Color(0xFF2563EB), sub: day.status == _AttendanceStatus.present ? 'Bus Service #1' : '—')),
        ]),
        const SizedBox(height: 10),
        Text(day.note, style: AppTypography.bodySmall.copyWith(color: palette.textMuted)),
      ]),
    );
  }
}

class _DetailInfo extends StatelessWidget {
  const _DetailInfo({required this.title, required this.value, required this.icon, required this.iconColor, required this.sub});
  final String title, value, sub; final IconData icon; final Color iconColor;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: palette.background, borderRadius: BorderRadius.circular(12), border: Border.all(color: palette.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Icon(icon, size: 14, color: iconColor), const SizedBox(width: 4), Flexible(child: Text(title, style: TextStyle(fontSize: 11, color: palette.textMuted, fontWeight: FontWeight.w500)))]),
        const SizedBox(height: 6),
        Text(value, style: AppTypography.bodyMedium.copyWith(color: palette.textStrong, fontWeight: FontWeight.w700)),
        const SizedBox(height: 2),
        Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 10, color: palette.textMuted)),
      ]),
    );
  }
}

class _LeaveCta extends StatelessWidget {
  const _LeaveCta({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [palette.primary, palette.primaryDark]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Give the copy all remaining horizontal space so the title and
          // description wrap as normal lines instead of collapsing into a
          // one-letter-per-line column when space is tight.
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need a Day Off?',
                  textAlign: TextAlign.start,
                  style: AppTypography.titleSmall.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Submit digital leave slip for parent approval',
                  textAlign: TextAlign.start,
                  softWrap: true,
                  style: AppTypography.bodySmall.copyWith(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          FilledButton(
            onPressed: onTap,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: palette.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Apply Leave',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _LeaveRequestSheet extends StatelessWidget {
  const _LeaveRequestSheet();
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      decoration: BoxDecoration(color: palette.surface, borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
      padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + MediaQuery.paddingOf(context).bottom),
      child: SafeArea(top: false, child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Center(child: Container(width: 48, height: 5, decoration: BoxDecoration(color: palette.border, borderRadius: BorderRadius.circular(99)))),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: Text('Submit Leave Request', style: AppTypography.titleMedium.copyWith(color: palette.textStrong, fontWeight: FontWeight.w700))),
          IconButton(onPressed: () => Navigator.pop(context), icon: Icon(Icons.close, color: palette.textMuted)),
        ]),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: 'Medical / Sickness',
          decoration: InputDecoration(labelText: 'Reason for Leave', filled: true, fillColor: palette.background, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
          items: const ['Medical / Sickness', 'Family Occasion / Festival', 'Urgent Domestic Work', 'Other Emergency'].map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 13)))).toList(),
          onChanged: (_) {},
        ),
        const SizedBox(height: 12),
        TextFormField(initialValue: 'Briefly describe reasons for teacher review...', maxLines: 2, decoration: InputDecoration(labelText: "Parent's Note / Remarks", filled: true, fillColor: palette.background, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
        const SizedBox(height: 14),
        FilledButton(
          onPressed: () { Navigator.pop(context); FloatingToast.show(context, 'Leave request forwarded to Class Teacher & Principal for approval!'); },
          style: FilledButton.styleFrom(backgroundColor: palette.primary, foregroundColor: palette.onPrimary, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: const Text('Confirm & Send Request', style: TextStyle(fontWeight: FontWeight.w700)),
        ),
      ])),
    );
  }
}

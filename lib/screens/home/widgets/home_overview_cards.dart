import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/navigation/app_navigation.dart';
import '../../../core/theme/theme_controller.dart';
import '../../fees/fees_data.dart';
import '../../profile/profile_data.dart';
import '../home_data.dart';

class HomeOverviewCards extends StatelessWidget {
  const HomeOverviewCards({
    super.key,
    required this.onOpenDestination,
  });

  final ValueChanged<DashboardDestination> onOpenDestination;

  @override
  Widget build(BuildContext context) {
    final attendance = _AttendanceOverviewCard(
      onTap: () => onOpenDestination(DashboardDestination.attendance),
    );
    final fee = _FeeOverviewCard(
      onTap: () => AppNavigation.current?.openRoute(AppRoute.fees),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        // The 390px reference canvas fits both cards at their original size.
        // Below that, the fixed attendance ring and stat rows need the full
        // width, so the same cards stack instead of being squeezed.
        if (constraints.maxWidth < 340) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              attendance,
              const SizedBox(height: 12),
              fee,
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: attendance),
            const SizedBox(width: 12),
            Expanded(child: fee),
          ],
        );
      },
    );
  }
}

class _AttendanceOverviewCard extends StatelessWidget {
  const _AttendanceOverviewCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final days = _parseAttendanceDays(TermSnapshot.current.attendanceDays);
    final present = days.$1;
    final total = days.$2;
    final absent = (total - present).clamp(0, total);
    final percent = total > 0 ? (present / total * 100).round() : 0;
    final progress = total > 0 ? present / total : 0.0;

    final bg = palette.attendanceCardBackground;
    final border = palette.attendanceCardBorder;
    final accent = palette.attendanceCardAccent;

    return _OverviewCardShell(
      background: bg,
      border: border,
      decorationColor: palette.attendanceCardDecoration,
      borderRadius: 22,
      waveColor: palette.attendanceCardWave,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardHeader(
            icon: Icons.calendar_month_rounded,
            iconBackground: accent,
            title: 'Attendance Overview',
            titleColor: palette.textStrong,
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 88,
            child: Row(
              children: [
                SizedBox(
                  width: 84,
                  height: 84,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 84,
                        height: 84,
                        child: CircularProgressIndicator(
                          value: progress.clamp(0.0, 1.0),
                          strokeWidth: 8,
                          strokeCap: StrokeCap.round,
                          backgroundColor: palette.attendanceProgressTrack,
                          valueColor: AlwaysStoppedAnimation<Color>(accent),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                '$percent%',
                                style: AppTypography.titleSmall.copyWith(
                                  color: palette.textStrong,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 20,
                                  height: 1.0,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Present',
                              style: AppTypography.bodySmall.copyWith(
                                color: palette.textMuted,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                height: 1.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 1,
                  height: 64,
                  color: palette.attendanceCardDivider,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _AttendanceStatRow(
                        icon: Icons.check_rounded,
                        iconColor: const Color(0xFF22C55E),
                        value: '$present',
                        label: 'Present',
                      ),
                      const SizedBox(height: 10),
                      _AttendanceStatRow(
                        icon: Icons.close_rounded,
                        iconColor: const Color(0xFFEF4444),
                        value: '$absent',
                        label: 'Absent',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static (int, int) _parseAttendanceDays(String value) {
    final match = RegExp(r'(\d+)\s*of\s*(\d+)').firstMatch(value);
    if (match == null) return (0, 0);
    return (int.parse(match.group(1)!), int.parse(match.group(2)!));
  }
}

class _FeeOverviewCard extends StatelessWidget {
  const _FeeOverviewCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final total = FeesData.totalAnnual;
    final paid = FeesData.initialPaid.clamp(0, total);
    final pending = (total - paid).clamp(0, total);

    final bg = palette.feeOverviewCardBackground;
    final border = palette.feeOverviewCardBorder;
    final accent = palette.feeOverviewCardAccent;

    return _OverviewCardShell(
      background: bg,
      border: border,
      decorationColor: palette.feeOverviewCardDecoration,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardHeader(
            icon: Icons.account_balance_wallet_rounded,
            iconBackground: accent,
            title: 'Fee Overview',
            titleColor: palette.textStrong,
          ),
          const SizedBox(height: 10),
          Text(
            'NPR ${FeesData.format(total)}',
            style: AppTypography.titleMedium.copyWith(
              color: palette.textStrong,
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            'Total Fee',
            style: AppTypography.bodySmall.copyWith(
              color: palette.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Container(height: 1, color: palette.feeOverviewCardDivider),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _FeeStat(
                  icon: Icons.check_circle_rounded,
                  iconColor: accent,
                  amount: 'NPR ${FeesData.format(paid)}',
                  label: 'Paid',
                ),
              ),
              Container(
                width: 1,
                height: 42,
                color: palette.feeOverviewCardDivider,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _FeeStat(
                  icon: Icons.schedule_rounded,
                  iconColor: const Color(0xFFEF4444),
                  amount: 'NPR ${FeesData.format(pending)}',
                  label: 'Pending',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OverviewCardShell extends StatelessWidget {
  const _OverviewCardShell({
    required this.background,
    required this.border,
    required this.decorationColor,
    required this.onTap,
    required this.child,
    this.borderRadius = 18,
    this.waveColor,
  });

  final Color background;
  final Color border;
  final Color decorationColor;
  final VoidCallback onTap;
  final Widget child;
  final double borderRadius;
  final Color? waveColor;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          constraints: const BoxConstraints(minHeight: 156),
          decoration: BoxDecoration(
            color: background,
            borderRadius: radius,
            border: Border.all(color: border),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              if (waveColor != null)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: SizedBox(
                    height: 44,
                    child: CustomPaint(
                      painter: _BottomWavePainter(color: waveColor!),
                    ),
                  ),
                )
              else
                Positioned(
                  left: -20,
                  right: -20,
                  bottom: -28,
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(
                      color: decorationColor,
                      borderRadius: const BorderRadius.all(
                        Radius.elliptical(200, 56),
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: child,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader({
    required this.icon,
    required this.iconBackground,
    required this.title,
    required this.titleColor,
  });

  final IconData icon;
  final Color iconBackground;
  final String title;
  final Color titleColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: iconBackground,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 14, color: Colors.white),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: AppTypography.bodySmall.copyWith(
              color: titleColor,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Icon(Icons.chevron_right_rounded, size: 18, color: titleColor.withValues(alpha: 0.7)),
      ],
    );
  }
}

class _AttendanceStatRow extends StatelessWidget {
  const _AttendanceStatRow({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: iconColor,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 11, color: Colors.white),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: value,
                  style: AppTypography.bodySmall.copyWith(
                    color: palette.textStrong,
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    height: 1.1,
                  ),
                ),
                TextSpan(
                  text: ' $label',
                  style: AppTypography.bodySmall.copyWith(
                    color: palette.textMuted,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    height: 1.1,
                  ),
                ),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _BottomWavePainter extends CustomPainter {
  const _BottomWavePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, size.height * 0.55)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.2,
        size.width * 0.55,
        size.height * 0.58,
      )
      ..quadraticBezierTo(
        size.width * 0.8,
        size.height * 0.9,
        size.width,
        size.height * 0.65,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BottomWavePainter oldDelegate) =>
      oldDelegate.color != color;
}

class _FeeStat extends StatelessWidget {
  const _FeeStat({
    required this.icon,
    required this.iconColor,
    required this.amount,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String amount;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 13, color: iconColor),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                amount,
                style: AppTypography.bodySmall.copyWith(
                  color: palette.textStrong,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTypography.bodySmall.copyWith(
            color: palette.textMuted,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

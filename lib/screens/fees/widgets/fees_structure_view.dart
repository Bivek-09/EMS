import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../fees_data.dart';
import 'fees_parts.dart';

/// The initially visible fee-structure tab: annual summary, term clearance,
/// standard matrix, payment channels and the finance helpdesk.
class FeesStructureView extends StatelessWidget {
  const FeesStructureView({
    super.key,
    required this.clearance,
    required this.onContact,
  });

  final double clearance;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SummaryCard(clearance: clearance),
        const SizedBox(height: 16),
        const _MatrixCard(),
        const SizedBox(height: 16),
        const _GatewayCard(),
        const SizedBox(height: 16),
        _SupportCard(onTap: onContact),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.clearance});

  final double clearance;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return FeeSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Academic Year Fee Summary (2082)',
                      style: AppTypography.feesTitle.copyWith(
                        color: palette.feesInk,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Total vs Paid vs Remaining Breakdown',
                      style: AppTypography.feesBodySmall.copyWith(
                        color: palette.feesMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FeePill(
                label: 'Grade 10',
                background: palette.feesBadgeBg,
                foreground: palette.feesBadgeInk,
                letterSpacing: 0.5,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: palette.feesLow,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _SummaryMetric(
                    label: 'Total Annual',
                    value: FeesData.npr(FeesData.totalAnnual),
                    color: palette.feesInk,
                    labelColor: palette.feesFaint,
                  ),
                ),
                _SummaryDivider(palette: palette),
                Expanded(
                  child: _SummaryMetric(
                    label: 'Total Cleared',
                    value: FeesData.npr(FeesData.initialPaid),
                    color: StitchColors.emerald800,
                    labelColor: StitchColors.emerald700,
                  ),
                ),
                _SummaryDivider(palette: palette),
                Expanded(
                  child: _SummaryMetric(
                    label: 'Remaining Due',
                    value: FeesData.npr(FeesData.initialOutstanding),
                    color: palette.feesSecondaryInk,
                    labelColor: palette.feesSecondaryInk,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: palette.feesLow,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: palette.feesDivider),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.bar_chart,
                      size: 18,
                      color: palette.feesPrimaryInk,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'TERM-WISE CLEARANCE PROGRESS',
                        style: AppTypography.feesLabelMedium.copyWith(
                          color: palette.feesInk,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      'Session 2082',
                      style: AppTypography.feesLabelSmall.copyWith(
                        color: palette.feesFaint,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                for (final term in FeesData.terms) ...[
                  _TermProgressRow(term: term),
                  const SizedBox(height: 10),
                ],
                Row(
                  children: [
                    _LegendDot(
                      color: StitchColors.emerald600,
                      label: 'Cleared',
                    ),
                    const SizedBox(width: 12),
                    _LegendDot(
                      color: palette.feesSecondaryContainer,
                      label: 'Due Now',
                    ),
                    const SizedBox(width: 12),
                    _LegendDot(color: palette.feesChip, label: 'Scheduled'),
                    const Spacer(),
                    Text(
                      'Cumulative: ${clearance.toStringAsFixed(1)}%',
                      style: AppTypography.feesLabelSmall.copyWith(
                        color: palette.feesPrimaryInk,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          for (final summary in FeesData.termSummaries) ...[
            _TermSummaryCard(summary: summary),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.label,
    required this.value,
    required this.color,
    required this.labelColor,
  });

  final String label;
  final String value;
  final Color color;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: AppTypography.feesLabelSmall.copyWith(color: labelColor),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTypography.feesLabelLarge.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _SummaryDivider extends StatelessWidget {
  const _SummaryDivider({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 30, color: palette.feesDivider);
  }
}

class _TermProgressRow extends StatelessWidget {
  const _TermProgressRow({required this.term});

  final TermProgress term;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(term.status.iconData, size: 14, color: term.status.icon),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                term.name,
                style: AppTypography.feesBodySmall.copyWith(
                  color: palette.feesInk,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              term.ratio,
              style: AppTypography.feesLabelSmall.copyWith(
                color: palette.feesMuted,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: term.status.badgeBackgroundFor(palette),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                term.percent,
                style: AppTypography.feesLabelSmall.copyWith(
                  color: term.status.badgeForegroundFor(palette),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            color: palette.feesChip,
            borderRadius: BorderRadius.circular(999),
          ),
          child: FeeProgressTrack(
            paidFraction: term.paidFraction,
            dueFraction: term.dueFraction,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            FeeLabelValue(
              label: term.paidLabel,
              value: term.paidValue,
              valueColor: term.status == FeeTermStatus.cleared
                  ? StitchColors.emerald700
                  : palette.feesInk,
            ),
            const Spacer(),
            Flexible(
              child: Text(
                term.closingLabel,
                textAlign: TextAlign.right,
                style: AppTypography.feesLabelSmall.copyWith(
                  color: term.status.closingColor,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: AppTypography.feesLabelSmall.copyWith(
            color: palette.feesMuted,
          ),
        ),
      ],
    );
  }
}

class _TermSummaryCard extends StatelessWidget {
  const _TermSummaryCard({required this.summary});

  final TermSummary summary;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final current = summary.status == FeeTermStatus.current;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: current ? palette.feesFixedTint : palette.feesCard,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: current
              ? palette.feesSecondaryInk.withValues(alpha: 0.3)
              : palette.feesDivider,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                summary.status.iconData,
                size: 20,
                color: summary.status.icon,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      summary.name,
                      style: AppTypography.feesLabelLarge.copyWith(
                        color: palette.feesInk,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      summary.detail,
                      style: AppTypography.feesBodySmall.copyWith(
                        color: palette.feesMuted,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              FeePill(
                label: summary.badge,
                background: summary.status.badgeBackgroundFor(palette),
                foreground: summary.status.badgeForegroundFor(palette),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Divider(height: 1, color: palette.feesDivider),
          const SizedBox(height: 8),
          Row(
            children: [
              FeeLabelValue(
                label: summary.clearingLabel,
                value: summary.clearingValue,
                fontSize: 12,
              ),
              const Spacer(),
              Flexible(
                child: Text(
                  summary.closingLabel,
                  textAlign: TextAlign.right,
                  style: AppTypography.feesBodySmall.copyWith(
                    color: summary.status.closingColor,
                    fontWeight: current ? FontWeight.w700 : FontWeight.w600,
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

class _MatrixCard extends StatelessWidget {
  const _MatrixCard();

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return FeeSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Class 10 Standard Matrix',
                      style: AppTypography.feesTitle.copyWith(
                        color: palette.feesInk,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Approved by District Education Board',
                      style: AppTypography.feesBodySmall.copyWith(
                        color: palette.feesMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: palette.feesFixedTint,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '2082–2083',
                  style: AppTypography.feesLabelSmall.copyWith(
                    color: palette.feesBadgeInk,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Divider(height: 1, color: palette.feesDivider),
          const SizedBox(height: 8),
          for (final row in FeesData.matrix) ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    row.$1,
                    style: AppTypography.feesBodyMedium.copyWith(
                      color: palette.feesInk,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  row.$2,
                  style: AppTypography.feesLabelLarge.copyWith(
                    color: palette.feesInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
          ],
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: palette.feesChip,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Early payment discount of 5% applies if cleared within first 7 '
              'days of the Nepali calendar month.',
              textAlign: TextAlign.center,
              style: AppTypography.feesBodySmall.copyWith(
                color: palette.feesMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GatewayCard extends StatelessWidget {
  const _GatewayCard();

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return FeeSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'SUPPORTED ONLINE CHANNELS',
                  style: AppTypography.feesLabelSmall.copyWith(
                    color: palette.feesFaint,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Row(
                children: [
                  Icon(Icons.lock, size: 14, color: StitchColors.emerald700),
                  const SizedBox(width: 4),
                  Text(
                    '256-Bit SSL Encrypted',
                    style: AppTypography.feesLabelSmall.copyWith(
                      color: StitchColors.emerald700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final gateway in FeesData.gateways) ...[
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: palette.feesLow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: gateway.color,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              gateway.initials,
                              style: AppTypography.feesLabelSmall.copyWith(
                                color: palette.onPrimary,
                                fontWeight: FontWeight.w700,
                                fontSize: gateway.initials.length > 2 ? 10 : 11,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          gateway.label,
                          style: AppTypography.feesLabelSmall.copyWith(
                            color: palette.feesInk,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
                if (gateway != FeesData.gateways.last) const SizedBox(width: 8),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.verified_user,
                size: 15,
                color: palette.feesSecondaryInk,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  'Instant receipt generated & SMS confirmed immediately '
                  'upon payment',
                  textAlign: TextAlign.center,
                  style: AppTypography.feesBodySmall.copyWith(
                    color: palette.feesMuted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SupportCard extends StatelessWidget {
  const _SupportCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.feesLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: palette.feesHeaderBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.support_agent,
              size: 20,
              color: palette.onPrimary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Accounts Department',
                  style: AppTypography.feesLabelLarge.copyWith(
                    color: palette.feesInk,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  'Sun–Fri • 9:00 AM – 4:00 PM',
                  style: AppTypography.feesBodySmall.copyWith(
                    color: palette.feesMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: palette.feesCard,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: AppShadows.feesCard,
                ),
                child: Text(
                  'Contact',
                  style: AppTypography.feesLabelMedium.copyWith(
                    color: palette.feesPrimaryInk,
                    fontWeight: FontWeight.w600,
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

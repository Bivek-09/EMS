import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../fees_data.dart';
import 'fees_parts.dart';

/// Outstanding-dues hero with the animated clearance metrics, quick action row
/// and decorative background circles from the Fee And Accounts reference.
class FeesHero extends StatelessWidget {
  const FeesHero({
    super.key,
    required this.paid,
    required this.remaining,
    required this.clearance,
    required this.selectedTotal,
    required this.onPay,
    required this.onDownloadStatement,
  });

  final int paid;
  final int remaining;
  final double clearance;
  final int selectedTotal;
  final VoidCallback onPay;
  final VoidCallback onDownloadStatement;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final percent = clearance.toStringAsFixed(1);
    final milestone = clearance >= 100
        ? 'Completed (100%)'
        : 'Kartik ($percent%)';

    return Container(
      decoration: BoxDecoration(
        color: palette.feesHeaderBg,
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppShadows.feesHero,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -40,
            bottom: -40,
            child: _DecorativeCircle(size: 144, color: palette.onPrimary),
          ),
          Positioned(
            right: 56,
            top: -24,
            child: _DecorativeCircle(size: 80, color: palette.onPrimary),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'TOTAL OUTSTANDING DUES',
                        style: AppTypography.feesLabelMedium.copyWith(
                          color: palette.feesHeaderInk,
                          letterSpacing: 0.8,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    FeePill(
                      label: 'Due in 7 Days',
                      icon: Icons.alarm,
                      background: palette.feesErrorBg,
                      foreground: palette.feesErrorInk,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      'NPR',
                      style: AppTypography.feesBodyMedium.copyWith(
                        color: palette.feesFixedDim,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      FeesData.format(remaining),
                      style: AppTypography.feesAmount.copyWith(
                        color: palette.onPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'Before Kartik 30, 2082',
                          style: AppTypography.feesBodySmall.copyWith(
                            color: palette.feesHeaderInk,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0x33000000),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _Metric(
                              label: 'Total Annual',
                              value: FeesData.npr(FeesData.totalAnnual),
                              color: palette.onPrimary,
                              alignment: Alignment.centerLeft,
                            ),
                          ),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  left: BorderSide(
                                    color: palette.onPrimary.withValues(
                                      alpha: 0.15,
                                    ),
                                  ),
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              child: Column(
                                children: [
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'TOTAL PAID',
                                          style: AppTypography.feesLabelSmall
                                              .copyWith(
                                                color: palette.onPrimary
                                                    .withValues(alpha: 0.7),
                                              ),
                                        ),
                                        const SizedBox(width: 4),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 4,
                                            vertical: 1,
                                          ),
                                          decoration: BoxDecoration(
                                            color: StitchColors.emerald600
                                                .withValues(alpha: 0.6),
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                          child: Text(
                                            '$percent%',
                                            style: AppTypography.feesLabelSmall
                                                .copyWith(
                                                  color: StitchColors
                                                      .feesEmerald100,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    FeesData.format(paid),
                                    style: AppTypography.feesTitle.copyWith(
                                      color: StitchColors.feesEmerald300,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  left: BorderSide(
                                    color: palette.onPrimary.withValues(
                                      alpha: 0.15,
                                    ),
                                  ),
                                ),
                              ),
                              padding: const EdgeInsets.only(right: 4),
                              child: _Metric(
                                label: 'Remaining',
                                value: FeesData.format(remaining),
                                color: palette.feesBadgeBg,
                                alignment: Alignment.centerRight,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Fee Clearance Progress',
                              style: AppTypography.feesLabelSmall.copyWith(
                                color: palette.onPrimary.withValues(alpha: 0.8),
                                fontWeight: FontWeight.w700,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              '$percent% Cleared (NPR ${FeesData.format(paid)} / '
                              '${FeesData.format(FeesData.totalAnnual)})',
                              textAlign: TextAlign.right,
                              style: AppTypography.feesLabelSmall.copyWith(
                                color: StitchColors.feesEmerald300,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 10,
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: palette.onPrimary.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: (clearance / 100).clamp(0, 1),
                            child: Container(
                              decoration: BoxDecoration(
                                color: StitchColors.emerald600,
                                borderRadius: BorderRadius.circular(999),
                                boxShadow: AppShadows.feesCard,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            'Baishakh (Start)',
                            style: AppTypography.feesLabelSmall.copyWith(
                              color: palette.onPrimary.withValues(alpha: 0.6),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              milestone,
                              textAlign: TextAlign.center,
                              style: AppTypography.feesLabelSmall.copyWith(
                                color: palette.onPrimary.withValues(alpha: 0.6),
                              ),
                            ),
                          ),
                          Text(
                            'Chaitra (Target)',
                            style: AppTypography.feesLabelSmall.copyWith(
                              color: palette.onPrimary.withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onPay,
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: palette.onPrimary,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: AppShadows.feesCard,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.account_balance_wallet,
                                  size: 18,
                                  color: palette.feesHeaderBg,
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    'Pay Dues (NPR '
                                    '${FeesData.format(selectedTotal)})',
                                    style: AppTypography.feesLabelLarge
                                        .copyWith(
                                          color: palette.feesPrimaryInk,
                                          fontWeight: FontWeight.w600,
                                        ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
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
                        onTap: onDownloadStatement,
                        customBorder: const CircleBorder(),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: palette.onPrimary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Tooltip(
                            message: 'Download Account Statement',
                            child: Icon(
                              Icons.description,
                              size: 20,
                              color: palette.onPrimary,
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
        ],
      ),
    );
  }
}

class _DecorativeCircle extends StatelessWidget {
  const _DecorativeCircle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    required this.color,
    required this.alignment,
  });

  final String label;
  final String value;
  final Color color;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: AppTypography.feesLabelSmall.copyWith(
            color: palette.onPrimary.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 2),
        Align(
          alignment: alignment,
          widthFactor: 1,
          child: Text(
            value,
            style: AppTypography.feesTitle.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

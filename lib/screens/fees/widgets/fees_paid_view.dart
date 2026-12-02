import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../fees_data.dart';
import 'fees_parts.dart';

/// Cleared receipts from session 2082, each with a receipt viewer action.
class FeesPaidView extends StatelessWidget {
  const FeesPaidView({super.key, required this.onViewReceipt});

  final ValueChanged<PaidReceipt> onViewReceipt;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Payment History (Session 2082)',
                style: AppTypography.feesLabelLarge.copyWith(
                  color: palette.feesInk,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '3 Cleared',
              style: AppTypography.feesBodySmall.copyWith(
                color: palette.feesMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final receipt in FeesData.receipts) ...[
          FeeSectionCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          FeePill(
                            label: 'Paid',
                            icon: Icons.check_circle,
                            background: StitchColors.feesEmerald100,
                            foreground: StitchColors.emerald800,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Trx: ${receipt.transaction}',
                              style: AppTypography.feesLabelSmall.copyWith(
                                color: palette.feesFaint,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        receipt.title,
                        style: AppTypography.feesTitle.copyWith(
                          color: palette.feesInk,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        receipt.meta,
                        style: AppTypography.feesBodySmall.copyWith(
                          color: palette.feesMuted,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      receipt.amount,
                      style: AppTypography.feesTitle.copyWith(
                        color: palette.feesInk,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => onViewReceipt(receipt),
                        borderRadius: BorderRadius.circular(4),
                        child: Text(
                          'View Receipt',
                          style: AppTypography.feesLabelSmall.copyWith(
                            color: palette.feesSecondaryInk,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

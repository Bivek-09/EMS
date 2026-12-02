import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../fees_data.dart';
import 'fees_parts.dart';

/// Selectable payable invoices and the live settlement summary.
class FeesDuesView extends StatelessWidget {
  const FeesDuesView({
    super.key,
    required this.selectedIds,
    required this.selectedTotal,
    required this.onToggle,
    required this.onToggleAll,
  });

  final Set<String> selectedIds;
  final int selectedTotal;
  final ValueChanged<String> onToggle;
  final VoidCallback onToggleAll;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              'Payable Invoices',
              style: AppTypography.feesLabelLarge.copyWith(
                color: palette.feesInk,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                '(Select items to pay)',
                style: AppTypography.feesBodySmall.copyWith(
                  color: palette.feesMuted,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onToggleAll,
                borderRadius: BorderRadius.circular(4),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    selectedIds.length == FeesData.invoices.length
                        ? 'Deselect All'
                        : 'Select All',
                    style: AppTypography.feesLabelMedium.copyWith(
                      color: palette.feesSecondaryInk,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final invoice in FeesData.invoices) ...[
          _InvoiceCard(
            invoice: invoice,
            selected: selectedIds.contains(invoice.id),
            onToggle: () => onToggle(invoice.id),
          ),
          const SizedBox(height: 8),
        ],
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: palette.feesLow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.checklist, size: 20, color: palette.feesSecondaryInk),
              const SizedBox(width: 8),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${selectedIds.length}',
                        style: AppTypography.feesBodySmall.copyWith(
                          color: palette.feesInk,
                        ),
                      ),
                      TextSpan(
                        text: ' items selected for settlement',
                        style: AppTypography.feesBodySmall.copyWith(
                          color: palette.feesInk,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Selected Total',
                    style: AppTypography.feesLabelSmall.copyWith(
                      color: palette.feesFaint,
                    ),
                  ),
                  Text(
                    FeesData.npr(selectedTotal),
                    style: AppTypography.feesTitle.copyWith(
                      color: palette.feesPrimaryInk,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InvoiceCard extends StatelessWidget {
  const _InvoiceCard({
    required this.invoice,
    required this.selected,
    required this.onToggle,
  });

  final FeeInvoice invoice;
  final bool selected;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return FeeSectionCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onToggle,
              customBorder: const CircleBorder(),
              child: Container(
                width: 24,
                height: 24,
                margin: const EdgeInsets.only(top: 2),
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: selected ? palette.feesHeaderBg : Colors.transparent,
                    border: Border.all(color: palette.feesHeaderBg, width: 1.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: selected
                      ? Icon(Icons.check, size: 14, color: palette.onPrimary)
                      : null,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        invoice.title,
                        style: AppTypography.feesTitle.copyWith(
                          color: palette.feesInk,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    FeePill(
                      label: invoice.badge,
                      background: invoice.badgeTone == FeeBadgeTone.urgent
                          ? palette.feesErrorBg
                          : palette.feesHigh,
                      foreground: invoice.badgeTone == FeeBadgeTone.urgent
                          ? palette.feesErrorInk
                          : palette.feesMuted,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  invoice.meta,
                  style: AppTypography.feesBodySmall.copyWith(
                    color: palette.feesMuted,
                  ),
                ),
                if (invoice.breakdown.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: palette.feesLow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final row in invoice.breakdown) ...[
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  row.$1,
                                  style: AppTypography.feesBodySmall.copyWith(
                                    color: palette.feesMuted,
                                  ),
                                ),
                              ),
                              Text(
                                row.$2,
                                style: AppTypography.feesBodySmall.copyWith(
                                  color: palette.feesInk,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                        ],
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      'Subtotal:',
                      style: AppTypography.feesLabelSmall.copyWith(
                        color: palette.feesMuted,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'NPR ${invoice.amountText}',
                      style: AppTypography.feesTitle.copyWith(
                        color: palette.feesPrimaryInk,
                        fontWeight: FontWeight.w700,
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

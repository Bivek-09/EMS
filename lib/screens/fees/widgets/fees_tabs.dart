import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../fees_data.dart';

/// Pill-shaped three-way switcher above the fee views.
class FeesTabs extends StatelessWidget {
  const FeesTabs({super.key, required this.active, required this.onChanged});

  final String active;
  final ValueChanged<String> onChanged;

  static const List<(String key, String label, double minWidth)> _tabs = [
    (FeesData.tabDues, 'Current Dues (3)', 100),
    (FeesData.tabPaid, 'Paid Receipts (3)', 100),
    (FeesData.tabStructure, 'Structure', 90),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: palette.feesChip,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          for (final tab in _tabs)
            Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onChanged(tab.$1),
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: tab.$3,
                      minHeight: 36,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: active == tab.$1
                          ? palette.feesHeaderBg
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: active == tab.$1 ? AppShadows.feesCard : null,
                    ),
                    child: Text(
                      tab.$2,
                      textAlign: TextAlign.center,
                      style: AppTypography.feesLabelMedium.copyWith(
                        color: active == tab.$1
                            ? palette.onPrimary
                            : palette.feesMuted,
                        fontWeight: active == tab.$1
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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

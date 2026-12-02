import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../transport_data.dart';

/// Student identity strip that pins the tracker to the current rider.
class TransportStudentCard extends StatelessWidget {
  const TransportStudentCard({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: palette.feesCard,
        borderRadius: BorderRadius.circular(AppRadii.md),
        boxShadow: AppShadows.feesCard,
      ),
      child: Row(
        children: [
          ClipOval(
            child: SizedBox(
              width: 48,
              height: 48,
              child: Image.asset(
                TransportData.portraitAsset,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: palette.feesHigh,
                  child: Icon(Icons.person, color: palette.feesPrimaryInk),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        TransportData.studentName,
                        style: AppTypography.feesTitle.copyWith(
                          color: palette.feesInk,
                          fontSize: 18,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: palette.feesHigh,
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                      ),
                      child: Text(
                        TransportData.roll,
                        style: AppTypography.feesLabelSmall.copyWith(
                          color: palette.feesPrimaryInk,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  TransportData.studentMeta,
                  style: AppTypography.feesBodySmall.copyWith(
                    color: palette.feesMuted,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: palette.feesBadgeBg,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: palette.feesSecondaryInk,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      TransportData.shift,
                      style: AppTypography.feesLabelSmall.copyWith(
                        color: palette.feesBadgeInk,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                TransportData.seat,
                style: AppTypography.feesBodySmall.copyWith(
                  color: palette.feesMuted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

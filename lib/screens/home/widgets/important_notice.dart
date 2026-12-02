import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../home_data.dart';

/// Section E — Important Notice preview card.
class ImportantNotice extends StatelessWidget {
  const ImportantNotice({
    super.key,
    required this.onNoticeTap,
    required this.onViewAllTap,
  });

  final VoidCallback onNoticeTap;
  final VoidCallback onViewAllTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        border: Border.all(color: palette.border),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.campaign_outlined,
                      size: 20,
                      color: palette.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      child: Text(
                        'Important Notice',
                        style: AppTypography.cardHeading.copyWith(
                          color: palette.textStrong,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              InkWell(
                onTap: onViewAllTap,
                child: Row(
                  children: [
                    Text(
                      'View All',
                      style: AppTypography.linkLabel.copyWith(
                        color: palette.primary,
                      ),
                    ),
                    Icon(Icons.arrow_forward, size: 15, color: palette.primary),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onNoticeTap,
              borderRadius: BorderRadius.circular(AppRadii.md),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: palette.secondarySubtle,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  border: Border.all(color: palette.border),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: palette.isDark
                            ? palette.secondary
                            : StitchColors.rose100,
                        borderRadius: BorderRadius.circular(AppRadii.sm),
                      ),
                      child: Icon(
                        Icons.notifications_active_outlined,
                        size: 18,
                        color: palette.primary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  HomeData.noticeTitle,
                                  style: AppTypography.noticeTitle.copyWith(
                                    color: palette.textStrong,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                HomeData.noticeTime,
                                style: AppTypography.noticeMeta.copyWith(
                                  color: palette.isDark
                                      ? palette.textMuted
                                      : StitchColors.slate500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            HomeData.noticeBody,
                            style: AppTypography.noticeBody.copyWith(
                              color: palette.textMuted,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

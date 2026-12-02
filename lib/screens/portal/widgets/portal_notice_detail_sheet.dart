import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../portal_data.dart';

/// Notice detail modal from the reference: category badges, issuer/date strip,
/// scrollable body, optional attachment chip and Acknowledge action.
Future<void> showPortalNoticeSheet({
  required BuildContext context,
  required PortalNotice notice,
  required VoidCallback onDownload,
  required VoidCallback onAcknowledge,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close notice details',
    barrierColor: StitchColors.scrimSheet, // rgba(26, 12, 16, 0.55)
    transitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (context, _, _) => _NoticeSheet(
      notice: notice,
      onDownload: onDownload,
      onAcknowledge: onAcknowledge,
    ),
    transitionBuilder: (context, animation, _, child) => SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
          .animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
              reverseCurve: Curves.easeIn,
            ),
          ),
      child: child,
    ),
  );
}

class _NoticeSheet extends StatelessWidget {
  const _NoticeSheet({
    required this.notice,
    required this.onDownload,
    required this.onAcknowledge,
  });

  final PortalNotice notice;
  final VoidCallback onDownload;
  final VoidCallback onAcknowledge;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
              child: const SizedBox.expand(),
            ),
          ),
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const SizedBox.expand(),
            ),
          ),
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: 412,
                  maxHeight: MediaQuery.sizeOf(context).height * 0.86,
                ),
                child: Material(
                  color: palette.portalContainer,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  clipBehavior: Clip.antiAlias,
                  elevation: 0,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      12,
                      20,
                      20 + MediaQuery.paddingOf(context).bottom,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Center(
                          child: Container(
                            width: 48,
                            height: 6,
                            decoration: BoxDecoration(
                              color: palette.isDark
                                  ? StitchColors.slate600
                                  : StitchColors.slate300,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: palette.portalFixed,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(
                                Icons.campaign,
                                size: 22,
                                color: palette.portalOnFixed,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 4,
                                    children: [
                                      _Badge(
                                        label: notice.category,
                                        background: palette.portalFixed,
                                        foreground: palette.portalOnFixed,
                                      ),
                                      if (notice.urgent)
                                        _Badge(
                                          label: 'Urgent',
                                          background:
                                              palette.portalUrgentBackground,
                                          foreground:
                                              palette.portalUrgentForeground,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    notice.title,
                                    style: AppTypography.portalSectionTitle
                                        .copyWith(color: palette.textStrong),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Material(
                              color: palette.portalChip,
                              borderRadius: BorderRadius.circular(999),
                              child: InkWell(
                                onTap: () => Navigator.of(context).pop(),
                                customBorder: const CircleBorder(),
                                child: const SizedBox(
                                  width: 32,
                                  height: 32,
                                  child: Icon(
                                    Icons.close,
                                    size: 18,
                                    color: StitchColors.slate500,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: palette.portalSoftContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.account_balance_outlined,
                                    size: 16,
                                    color: palette.primary,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    notice.issuer,
                                    style: AppTypography.labelSmall.copyWith(
                                      color: palette.textStrong,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today_outlined,
                                    size: 16,
                                    color: palette.primary,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      '${notice.dateAd} • ${notice.dateBs}',
                                      style: AppTypography.portalMeta.copyWith(
                                        color: palette.textMuted,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxHeight: 280),
                          child: SingleChildScrollView(
                            child: Text(
                              notice.body,
                              style: AppTypography.portalBody.copyWith(
                                color: palette.textPrimary,
                              ),
                            ),
                          ),
                        ),
                        if (notice.attachment != null) ...[
                          const SizedBox(height: 16),
                          Material(
                            color: palette.portalSoftContainer,
                            borderRadius: BorderRadius.circular(16),
                            child: InkWell(
                              onTap: onDownload,
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: palette.border),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: palette.portalFixed,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(
                                        Icons.picture_as_pdf_outlined,
                                        size: 18,
                                        color: palette.portalOnFixed,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            notice.attachment!,
                                            style: AppTypography.labelSmall
                                                .copyWith(
                                                  color: palette.textStrong,
                                                ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          Text(
                                            'Tap to download attachment',
                                            style: AppTypography.portalMeta
                                                .copyWith(
                                                  color: palette.textMuted,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      Icons.download,
                                      size: 20,
                                      color: palette.primary,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 16),
                        Material(
                          color: palette.primary,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            onTap: () {
                              Navigator.of(context).pop();
                              onAcknowledge();
                            },
                            borderRadius: BorderRadius.circular(16),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Center(
                                child: Text(
                                  'Acknowledge & Close',
                                  style: AppTypography.portalButton.copyWith(
                                    color: palette.onPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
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

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTypography.portalBadge.copyWith(color: foreground),
      ),
    );
  }
}

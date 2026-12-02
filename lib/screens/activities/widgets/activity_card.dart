import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../activities_data.dart';

/// One `<article class="activity-card">` from the reference list: a 64px
/// thumbnail, two compact badge rows, a bold title, optional subtitle and a
/// calendar/meta line, with a trailing chevron.
class ActivityCard extends StatelessWidget {
  const ActivityCard({super.key, required this.item, required this.onTap});

  final ActivityItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return _PressScale(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: palette.border),
              boxShadow: AppShadows.action,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Transform.translate(
                  offset: const Offset(0, 2),
                  child: _Thumbnail(item: item),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: _Badge(
                              label: item.cardCategoryLabel,
                              style: item.cardCategoryStyle,
                              rounded: false,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: _Badge(
                              label: item.status,
                              style: item.statusStyle,
                              rounded: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.title,
                        style: AppTypography.activitiesCardTitle.copyWith(
                          color: palette.isDark
                              ? palette.textStrong
                              : StitchColors.slate800,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (item.subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          item.subtitle!,
                          style: AppTypography.activitiesCardMetaSmall.copyWith(
                            color: palette.isDark
                                ? palette.textMuted
                                : StitchColors.slate600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 14,
                            color: palette.isDark
                                ? palette.textMuted
                                : StitchColors.slate400,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              item.dateNepali,
                              style: AppTypography.activitiesCardMeta.copyWith(
                                color: palette.isDark
                                    ? palette.textMuted
                                    : StitchColors.slate500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (item.cardMeta.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            Text(
                              '•',
                              style: AppTypography.activitiesCardMeta.copyWith(
                                color: StitchColors.slate300,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                item.cardMeta,
                                style: AppTypography.activitiesCardMetaSmall
                                    .copyWith(
                                      color: palette.isDark
                                          ? palette.textMuted
                                          : StitchColors.slate400,
                                    ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: StitchColors.slate300,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Mirrors the reference's `.card-tap-effect:active { scale: 0.985 }`. A raw
/// [Listener] is used so the scale animation never competes with [InkWell]'s
/// gesture recognizer for the tap.
class _PressScale extends StatefulWidget {
  const _PressScale({required this.child});

  final Widget child;

  @override
  State<_PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<_PressScale> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => setState(() => _pressed = true),
      onPointerUp: (_) => setState(() => _pressed = false),
      onPointerCancel: (_) => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.985 : 1,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.item});

  final ActivityItem item;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 64,
        height: 64,
        child: item.imageAsset != null
            ? Image.asset(item.imageAsset!, fit: BoxFit.cover)
            : Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: palette.isDark
                      ? palette.secondary
                      : item.iconBackground,
                  border: Border.all(color: palette.border),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  item.icon ?? Icons.event_available_outlined,
                  size: 32,
                  color: item.iconForeground ?? palette.primary,
                ),
              ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.style,
    required this.rounded,
  });

  final String label;
  final ActivityBadgeStyle style;
  final bool rounded;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: rounded
            ? BorderRadius.circular(AppRadii.pill)
            : BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: AppTypography.activitiesBadge.copyWith(color: style.foreground),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

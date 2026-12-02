import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';

/// White section container with the reference uppercase section label.
class ProfileSectionCard extends StatelessWidget {
  const ProfileSectionCard({
    super.key,
    required this.title,
    required this.rows,
  });

  final String title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      decoration: BoxDecoration(
        color: palette.profileCard,
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppShadows.profileSection,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Text(
              title.toUpperCase(),
              style: AppTypography.profileLabelSm.copyWith(
                color: palette.profileFaint,
                letterSpacing: 1,
              ),
            ),
          ),
          ...rows,
        ],
      ),
    );
  }
}

/// One tappable account/preference row (40px icon, title, preview, chevron).
class ProfileInfoRow extends StatelessWidget {
  const ProfileInfoRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: palette.profileLow,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 18, color: palette.profileContainerInk),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.profileLabelLg.copyWith(
                        color: palette.profileInk,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: AppTypography.profileBodySm.copyWith(
                        color: palette.profileFaint,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, size: 20, color: palette.profileFaint),
            ],
          ),
        ),
      ),
    );
  }
}

/// Soft tile with a leading circular icon and a label/value pair.
class ProfileIconDetailTile extends StatelessWidget {
  const ProfileIconDetailTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.background,
    this.foreground,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color? background;
  final Color? foreground;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: palette.profileLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: background ?? palette.profileContainerInk,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 20, color: foreground ?? palette.onPrimary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.profileLabelMd.copyWith(
                    color: palette.profileFaint,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: AppTypography.profileLabelLg.copyWith(
                    color: palette.profileInk,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Compact or spacious soft tile used throughout the detail sheets.
class ProfileValueTile extends StatelessWidget {
  const ProfileValueTile({
    super.key,
    required this.label,
    required this.value,
    this.subLabel,
    this.valueColor,
    this.bold = false,
    this.trailing,
    this.compact = false,
    this.icon,
    this.iconColor,
  });

  final String label;
  final String value;
  final String? subLabel;
  final Color? valueColor;
  final bool bold;
  final Widget? trailing;
  final bool compact;
  final IconData? icon;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final valueStyle = AppTypography.profileLabelMd.copyWith(
      color: valueColor ?? palette.profileInk,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
    );

    return Container(
      padding: EdgeInsets.all(compact ? 12 : 14),
      decoration: BoxDecoration(
        color: palette.profileLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 22, color: iconColor ?? palette.primary),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.profileLabelSm.copyWith(
                    color: palette.profileFaint,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: valueStyle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subLabel != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subLabel!,
                    style: AppTypography.profileBodySm.copyWith(
                      color: palette.profileFaint,
                    ),
                  ),
                ],
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// A pair of equal-width tiles laid out in one row.
class ProfileValueGrid extends StatelessWidget {
  const ProfileValueGrid({super.key, required this.tiles});

  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < tiles.length; i++) ...[
          Expanded(child: tiles[i]),
          if (i != tiles.length - 1) const SizedBox(width: 10),
        ],
      ],
    );
  }
}

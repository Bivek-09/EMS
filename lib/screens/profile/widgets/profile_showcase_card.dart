import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../profile_data.dart';

/// Profile showcase card: ambient glows, avatar with edit badge, identity
/// chips, student ID meta and the two primary actions.
class ProfileShowcaseCard extends StatelessWidget {
  const ProfileShowcaseCard({
    super.key,
    required this.profile,
    required this.onAvatarTap,
    required this.onEdit,
    required this.onViewProfile,
  });

  final StudentProfile profile;
  final VoidCallback onAvatarTap;
  final VoidCallback onEdit;
  final VoidCallback onViewProfile;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Container(
      decoration: BoxDecoration(
        color: palette.profileCard,
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppShadows.profileCard,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Ambient festive glows from the reference card corners.
          Positioned(
            right: -48,
            top: -48,
            child: _Glow(color: palette.profileGlow, size: 128, alpha: 0.30),
          ),
          Positioned(
            left: -40,
            bottom: -40,
            child: _Glow(color: palette.profileGlowAlt, size: 112, alpha: 0.20),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _AvatarButton(
                  profile: profile,
                  palette: palette,
                  onTap: onAvatarTap,
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      profile.fullName,
                      style: AppTypography.profileHeadlineMd.copyWith(
                        color: palette.profileInk,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onEdit,
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Icon(
                            Icons.edit_note,
                            size: 18,
                            color: palette.profileFaint,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: palette.profileHigh,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        profile.classSection,
                        style: AppTypography.profileLabelMd.copyWith(
                          color: palette.profileContainerInk,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: palette.profileLow,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        profile.rollLabel,
                        style: AppTypography.profileLabelMd.copyWith(
                          color: palette.profileMuted,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.school, size: 14, color: palette.profileFaint),
                    const SizedBox(width: 4),
                    Text(
                      'ID: ',
                      style: AppTypography.profileBodySm.copyWith(
                        color: palette.profileFaint,
                      ),
                    ),
                    Text(
                      profile.studentId,
                      style: AppTypography.profileBodySm.copyWith(
                        color: palette.profileMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ActionButton(
                      label: 'View Full Profile',
                      icon: Icons.chevron_right,
                      filled: false,
                      palette: palette,
                      onTap: onViewProfile,
                    ),
                    const SizedBox(width: 8),
                    _ActionButton(
                      label: 'Edit',
                      icon: Icons.edit,
                      filled: true,
                      palette: palette,
                      onTap: onEdit,
                      compact: true,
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

class _Glow extends StatelessWidget {
  const _Glow({required this.color, required this.size, required this.alpha});

  final Color color;
  final double size;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: alpha),
            color.withValues(alpha: 0),
          ],
          stops: const [0.35, 1.0],
        ),
      ),
    );
  }
}

class _AvatarButton extends StatelessWidget {
  const _AvatarButton({
    required this.profile,
    required this.palette,
    required this.onTap,
  });

  final StudentProfile profile;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 96,
          height: 96,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: palette.profileLow,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.transparent, width: 2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              ClipOval(
                child: Image.asset(
                  ProfileData.assetAvatar,
                  width: 88,
                  height: 88,
                  fit: BoxFit.cover,
                  semanticLabel: 'Student Profile Avatar',
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: palette.primary,
                    shape: BoxShape.circle,
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x29000000),
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(Icons.edit, size: 16, color: palette.onPrimary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.icon,
    required this.filled,
    required this.palette,
    required this.onTap,
    this.compact = false,
  });

  final String label;
  final IconData icon;
  final bool filled;
  final AppPalette palette;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 14 : 16,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: filled ? palette.profileContainerInk : palette.profileLow,
            borderRadius: BorderRadius.circular(999),
            boxShadow: const [
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style:
                    (compact
                            ? AppTypography.profileLabelMd
                            : AppTypography.profileLabelLg)
                        .copyWith(
                          color: filled
                              ? palette.onPrimary
                              : palette.profileContainerInk,
                        ),
              ),
              const SizedBox(width: 4),
              Icon(
                icon,
                size: compact ? 16 : 18,
                color: filled ? palette.onPrimary : palette.profileContainerInk,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

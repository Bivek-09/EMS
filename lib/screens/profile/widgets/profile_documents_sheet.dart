import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/floating_toast.dart';
import '../profile_data.dart';
import 'profile_parts.dart';
import 'profile_sheet.dart';

/// `modal-docs`: a flippable digital ID card followed by the verified document
/// list. The CSS 3D flip is reproduced with a perspective matrix transform.
Future<void> showDocumentsSheet({
  required BuildContext context,
  required StudentProfile profile,
}) {
  return showProfileSheet<void>(
    context: context,
    maxHeightFactor: 0.9,
    builder: (_) => ProfileDocumentsSheet(profile: profile),
  );
}

class ProfileDocumentsSheet extends StatefulWidget {
  const ProfileDocumentsSheet({super.key, required this.profile});

  final StudentProfile profile;

  @override
  State<ProfileDocumentsSheet> createState() => _ProfileDocumentsSheetState();
}

class _ProfileDocumentsSheetState extends State<ProfileDocumentsSheet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flip = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );

  @override
  void dispose() {
    _flip.dispose();
    super.dispose();
  }

  void _flipCard() {
    if (_flip.isAnimating) return;
    if (_flip.isCompleted) {
      _flip.reverse();
    } else {
      _flip.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return ProfileSheet(
      title: 'Documents & Digital ID',
      subtitle: 'Official Academic Credentials',
      maxHeightFactor: 0.9,
      footer: ProfileFooterButton(
        label: 'Close Documents',
        onTap: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AnimatedBuilder(
              animation: _flip,
              builder: (context, _) {
                final angle = math.pi * _flip.value;
                final showBack = angle >= math.pi / 2;
                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateY(angle),
                  child: showBack
                      ? Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()..rotateY(math.pi),
                          child: _IdCardBack(
                            palette: palette,
                            onFlip: _flipCard,
                          ),
                        )
                      : _IdCardFront(
                          profile: widget.profile,
                          palette: palette,
                          onFlip: _flipCard,
                        ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _DownloadButton(
                  label: 'Download ID PDF',
                  icon: Icons.download,
                  palette: palette,
                  onTap: () => FloatingToast.show(
                    context,
                    'Downloading Student ID PDF (Offline Copy)...',
                    bottom: true,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _DownloadButton(
                  label: 'Flip Side',
                  icon: Icons.sync,
                  palette: palette,
                  onTap: _flipCard,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'DOWNLOADABLE DOCUMENTS',
            style: AppTypography.profileLabelSm.copyWith(
              color: palette.profileFaint,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          ProfileValueTile(
            label: 'Grade 9 Official Marksheet',
            value: 'Verified BS 2081 • 450 KB',
            icon: Icons.description,
            iconColor: palette.primary,
            trailing: _CircleAction(
              icon: Icons.visibility,
              palette: palette,
              onTap: () => FloatingToast.show(
                context,
                'Previewing: Grade 9 Official Marksheet.pdf',
                bottom: true,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ProfileValueTile(
            label: 'Character Certificate',
            value: 'Issued by Headmaster • 320 KB',
            icon: Icons.verified,
            iconColor: palette.primary,
            trailing: _CircleAction(
              icon: Icons.download,
              palette: palette,
              onTap: () => FloatingToast.show(
                context,
                'Downloading Character Certificate.pdf',
                bottom: true,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ProfileValueTile(
            label: 'Health & Vaccine Card',
            value: 'Verified record • 180 KB',
            icon: Icons.medical_services,
            iconColor: palette.primary,
            trailing: _CircleAction(
              icon: Icons.download,
              palette: palette,
              onTap: () => FloatingToast.show(
                context,
                'Downloading Health & Vaccine Card.pdf',
                bottom: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IdCardFront extends StatelessWidget {
  const _IdCardFront({
    required this.profile,
    required this.palette,
    required this.onFlip,
  });

  final StudentProfile profile;
  final AppPalette palette;
  final VoidCallback onFlip;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onFlip,
      child: Container(
        height: 208,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              palette.profileContainerInk,
              StitchColors.profileIdMid,
              palette.primary,
            ],
          ),
          border: Border.all(color: const Color(0x1FFFFFFF)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  Icons.school,
                  size: 24,
                  color: StitchColors.secondaryFixed,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GURAS SECONDARY SCHOOL',
                        style: AppTypography.profileBodySm.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Pokhara, Kaski • Student Identity',
                        style: AppTypography.profileLabelSm.copyWith(
                          color: const Color(0xB3FFFFFF),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0x33FFFFFF),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '2082-83',
                    style: const TextStyle(
                      fontFamily: AppTypography.family,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    ProfileData.assetAvatar,
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                    semanticLabel: 'Student photo',
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.fullName,
                        style: AppTypography.profileHeadlineMd.copyWith(
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        profile.idCardLine,
                        style: AppTypography.profileBodySm.copyWith(
                          color: const Color(0xE6FFFFFF),
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        profile.idLabel,
                        style: AppTypography.profileLabelMd.copyWith(
                          color: const Color(0xCCFFFFFF),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0x4D10B981),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Active',
                          style: AppTypography.profileLabelSm.copyWith(
                            color: StitchColors.profileEmerald200,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '||| | |||| | ||||| | ||',
                  style: AppTypography.profileLabelMd.copyWith(
                    color: const Color(0xCCFFFFFF),
                    letterSpacing: 1,
                  ),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.touch_app,
                      size: 13,
                      color: StitchColors.secondaryFixed,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Tap to Flip',
                      style: AppTypography.profileLabelSm.copyWith(
                        color: StitchColors.secondaryFixed,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _IdCardBack extends StatelessWidget {
  const _IdCardBack({required this.palette, required this.onFlip});

  final AppPalette palette;
  final VoidCallback onFlip;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onFlip,
      child: Container(
        height: 208,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              StitchColors.profileIdBackStart,
              StitchColors.profileIdBackEnd,
            ],
          ),
          border: Border.all(color: const Color(0x1FFFFFFF)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  Icons.local_library,
                  size: 15,
                  color: StitchColors.secondaryFixed,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'LIBRARY & CAMPUS PASS',
                    style: AppTypography.profileLabelMd.copyWith(
                      color: StitchColors.secondaryFixed,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0x1FFFFFFF),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'LIB-8842',
                    style: AppTypography.profileLabelSm.copyWith(
                      color: const Color(0xB3FFFFFF),
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            for (final line in const [
              '• Allowed borrow limit: 3 books concurrently',
              '• Emergency Transit Zone: Lake Sector Gate 2',
              '• Barcode verified with Pokhara Municipal Edu-Link',
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  line,
                  style: AppTypography.profileBodySm.copyWith(
                    color: const Color(0xCCFFFFFF),
                  ),
                ),
              ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Principal's Stamp: Verified ✓",
                  style: AppTypography.profileLabelSm.copyWith(
                    color: const Color(0xB3FFFFFF),
                  ),
                ),
                Text(
                  'Tap to Flip Front',
                  style: AppTypography.profileLabelSm.copyWith(
                    color: StitchColors.secondaryFixed,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DownloadButton extends StatelessWidget {
  const _DownloadButton({
    required this.label,
    required this.icon,
    required this.palette,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: palette.profileChip,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: palette.profileContainerInk),
              const SizedBox(width: 6),
              Text(
                label,
                style: AppTypography.profileLabelMd.copyWith(
                  color: palette.profileContainerInk,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({
    required this.icon,
    required this.palette,
    required this.onTap,
  });

  final IconData icon;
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
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: palette.profileChip,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: palette.profileContainerInk),
        ),
      ),
    );
  }
}

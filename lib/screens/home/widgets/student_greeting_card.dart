import 'package:flutter/material.dart';

import '../../../core/accessibility/accessible_icon_button.dart';
import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../home_data.dart';

/// Section A — student greeting card.
class StudentGreetingCard extends StatelessWidget {
  const StudentGreetingCard({
    super.key,
    required this.onProfileTap,
    required this.onBadgeTap,
  });

  final VoidCallback onProfileTap;
  final VoidCallback onBadgeTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onProfileTap,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(AppRadii.xl),
            border: Border.all(color: palette.border),
            boxShadow: AppShadows.card,
          ),
          child: Row(
            children: [
              // Portrait: 52px frame with a 48px image inside (w-13 / w-12).
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: palette.isDark
                      ? palette.secondary
                      : StitchColors.rose50,
                  shape: BoxShape.circle,
                  border: Border.all(color: palette.surface, width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      blurRadius: 4,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    HomeData.portraitAsset,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, ${HomeData.studentName}!',
                      style: AppTypography.greetingName.copyWith(
                        color: palette.textStrong,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    // Flexible labels keep this metadata row from overflowing
                    // on narrow screens or with large accessibility text.
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            HomeData.studentClass,
                            style: AppTypography.greetingMeta.copyWith(
                              color: palette.textMuted,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: palette.isDark
                                ? StitchColors.slate600
                                : StitchColors.slate300,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            HomeData.studentSection,
                            style: AppTypography.greetingMeta.copyWith(
                              color: palette.textMuted,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              // Verified badge button.
              AccessibleIconButton(
                label: 'View student verification',
                onTap: onBadgeTap,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: palette.secondary,
                    shape: BoxShape.circle,
                    border: Border.all(color: palette.border),
                  ),
                  child: Icon(
                    Icons.verified_outlined,
                    size: 17,
                    color: palette.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

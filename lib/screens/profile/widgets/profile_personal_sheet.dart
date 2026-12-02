import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/floating_toast.dart';
import '../profile_data.dart';
import 'profile_parts.dart';
import 'profile_sheet.dart';

/// `modal-profile`: verified registry details with call action and an edit
/// shortcut back to the shared edit form.
Future<void> showPersonalDetailsSheet({
  required BuildContext context,
  required StudentProfile profile,
  required VoidCallback onEdit,
}) {
  return showProfileSheet<void>(
    context: context,
    maxHeightFactor: 0.88,
    builder: (_) => ProfilePersonalSheet(profile: profile, onEdit: onEdit),
  );
}

class ProfilePersonalSheet extends StatelessWidget {
  const ProfilePersonalSheet({
    super.key,
    required this.profile,
    required this.onEdit,
  });

  final StudentProfile profile;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return ProfileSheet(
      title: 'Personal Details',
      subtitle: 'Verified student registry',
      maxHeightFactor: 0.88,
      headerTrailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                Navigator.of(context).pop();
                onEdit();
              },
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: palette.profileLow,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.edit,
                      size: 16,
                      color: palette.profileContainerInk,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Edit',
                      style: AppTypography.profileLabelSm.copyWith(
                        color: palette.profileContainerInk,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const ProfileCloseButton(),
        ],
      ),
      footer: ProfileFooterButton(
        label: 'Done',
        onTap: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ProfileIconDetailTile(
            icon: Icons.badge,
            label: 'Full Legal Name',
            value: profile.legalName,
          ),
          const SizedBox(height: 10),
          ProfileValueTile(
            label: 'Date of Birth (BS)',
            value: profile.dobBs,
            subLabel: profile.dobAd,
          ),
          const SizedBox(height: 10),
          ProfileValueTile(
            label: 'Residential Address',
            value: profile.address,
            compact: false,
          ),
          const SizedBox(height: 10),
          ProfileValueGrid(
            tiles: [
              ProfileValueTile(label: 'Gender', value: 'Male', compact: true),
              ProfileValueTile(
                label: 'Nationality',
                value: 'Nepali',
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: 10),
          ProfileValueTile(
            label: 'Student Mobile',
            value: profile.phone,
            subLabel: 'Registered SMS contact',
            trailing: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => FloatingToast.show(
                  context,
                  'Initiating call to student mobile...',
                  bottom: true,
                ),
                customBorder: const CircleBorder(),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: palette.profileContainerInk,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.call, size: 20, color: palette.onPrimary),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

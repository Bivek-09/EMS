import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/floating_toast.dart';
import '../profile_data.dart';
import 'profile_sheet.dart';

/// Bottom sheet equivalent of the reference `modal-avatar-picker`. Presets and
/// gallery upload update the shared avatar state through [onSelected].
Future<void> showAvatarPickerSheet({
  required BuildContext context,
  ValueChanged<String>? onSelected,
}) {
  return showProfileSheet<void>(
    context: context,
    builder: (_) => ProfileAvatarPickerSheet(onSelected: onSelected),
  );
}

class ProfileAvatarPickerSheet extends StatefulWidget {
  const ProfileAvatarPickerSheet({super.key, this.onSelected});

  final ValueChanged<String>? onSelected;

  @override
  State<ProfileAvatarPickerSheet> createState() =>
      _ProfileAvatarPickerSheetState();
}

class _ProfileAvatarPickerSheetState extends State<ProfileAvatarPickerSheet> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return ProfileSheet(
      title: 'Choose Student Avatar',
      maxHeightFactor: 0.88,
      footer: ProfileFooterButton(
        label: 'Confirm Avatar',
        onTap: () {
          widget.onSelected?.call(ProfileData.avatarPresets[_selected]);
          Navigator.of(context).pop();
          FloatingToast.show(context, 'Student avatar chosen!', bottom: true);
        },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Select an official academic student avatar preset or upload a '
            'passport photo.',
            style: AppTypography.profileBodySm.copyWith(
              color: palette.profileFaint,
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              for (var i = 0; i < ProfileData.avatarPresets.length; i++)
                _PresetTile(
                  label: ProfileData.avatarPresets[i],
                  selected: i == _selected,
                  palette: palette,
                  onTap: () => setState(() => _selected = i),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.only(top: 12),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: palette.profileDivider)),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => FloatingToast.show(
                  context,
                  'Gallery / camera upload is not available on this device.',
                  bottom: true,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: palette.profileDivider,
                      style: BorderStyle.solid,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.photo_camera,
                        size: 18,
                        color: palette.profileContainerInk,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Upload from Gallery / Camera',
                        style: AppTypography.profileLabelMd.copyWith(
                          color: palette.profileContainerInk,
                        ),
                      ),
                    ],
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

class _PresetTile extends StatelessWidget {
  const _PresetTile({
    required this.label,
    required this.selected,
    required this.palette,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Tooltip(
          message: label,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: palette.profileLow,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: selected
                    ? palette.profileContainerInk
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Image.asset(
                      ProfileData.assetAvatar,
                      fit: BoxFit.cover,
                      semanticLabel: label,
                    ),
                  ),
                ),
                if (selected)
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: palette.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check,
                        size: 12,
                        color: palette.onPrimary,
                      ),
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

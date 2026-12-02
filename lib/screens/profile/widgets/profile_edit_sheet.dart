import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../profile_data.dart';
import 'profile_avatar_picker_sheet.dart';
import 'profile_sheet.dart';

/// Bottom sheet equivalent of the reference `modal-edit-profile`: one shared
/// form whose save updates the showcase card, personal sheet and ID card.
class ProfileEditSheet extends StatefulWidget {
  const ProfileEditSheet({super.key, required this.profile});

  final StudentProfile profile;

  @override
  State<ProfileEditSheet> createState() => _ProfileEditSheetState();
}

class _ProfileEditSheetState extends State<ProfileEditSheet> {
  late final TextEditingController _name;
  late final TextEditingController _roll;
  late final TextEditingController _id;
  late final TextEditingController _dob;
  late final TextEditingController _address;
  late final TextEditingController _phone;
  late String _classValue;
  late String _sectionValue;

  @override
  void initState() {
    super.initState();
    final p = widget.profile;
    _name = TextEditingController(text: p.fullName);
    _roll = TextEditingController(text: p.rollNo);
    _id = TextEditingController(text: p.studentId);
    _dob = TextEditingController(text: p.dobBs);
    _address = TextEditingController(text: p.address);
    _phone = TextEditingController(text: p.phone);
    _classValue = p.className;
    _sectionValue = p.section;
  }

  @override
  void dispose() {
    _name.dispose();
    _roll.dispose();
    _id.dispose();
    _dob.dispose();
    _address.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) return;
    final updated = widget.profile.copyWith(
      fullName: name,
      legalName: name,
      className: _classValue,
      section: _sectionValue,
      rollNo: _roll.text.trim(),
      studentId: _id.text.trim(),
      dobBs: _dob.text.trim(),
      address: _address.text.trim(),
      phone: _phone.text.trim(),
    );
    Navigator.of(context).pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return ProfileSheet(
      title: 'Edit Student Profile',
      icon: Icons.manage_accounts,
      maxHeightFactor: 0.9,
      footer: Column(
        children: [
          ProfileFooterButton(
            label: 'Cancel',
            filled: false,
            onTap: () => Navigator.of(context).pop(),
          ),
          const SizedBox(height: 10),
          ProfileFooterButton(label: 'Save Changes', onTap: _save),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _AvatarPreview(
            palette: palette,
            onChange: () => showAvatarPickerSheet(context: context),
          ),
          const SizedBox(height: 14),
          _Field(label: 'Full Legal Name', controller: _name),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _SelectField(
                  label: 'Class',
                  value: _classValue,
                  options: ProfileData.classes,
                  onChanged: (value) => setState(() => _classValue = value),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SelectField(
                  label: 'Section',
                  value: _sectionValue,
                  options: ProfileData.sections,
                  onChanged: (value) => setState(() => _sectionValue = value),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _Field(
                  label: 'Roll Number',
                  controller: _roll,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _Field(label: 'Student ID Code', controller: _id),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _Field(label: 'DOB (Bikram Sambat)', controller: _dob),
          const SizedBox(height: 12),
          _Field(label: 'Residential Address', controller: _address),
          const SizedBox(height: 12),
          _Field(label: 'Student Phone / Mobile', controller: _phone),
        ],
      ),
    );
  }
}

/// Opens the edit sheet and returns the saved profile, if any.
Future<StudentProfile?> showProfileEditSheet({
  required BuildContext context,
  required StudentProfile profile,
}) {
  return showProfileSheet<StudentProfile>(
    context: context,
    builder: (_) => ProfileEditSheet(profile: profile),
  );
}

class _AvatarPreview extends StatelessWidget {
  const _AvatarPreview({required this.palette, required this.onChange});

  final AppPalette palette;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: palette.profileLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: Image.asset(
              ProfileData.assetAvatar,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              semanticLabel: 'Avatar',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Profile Photo',
                  style: AppTypography.profileLabelMd.copyWith(
                    color: palette.profileInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Tap presets to swap look',
                  style: AppTypography.profileBodySm.copyWith(
                    color: palette.profileFaint,
                  ),
                ),
              ],
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onChange,
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: palette.profileContainerInk,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Change',
                  style: AppTypography.profileBodySm.copyWith(
                    color: palette.onPrimary,
                    fontWeight: FontWeight.w600,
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

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.controller,
    this.keyboardType,
  });

  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.profileLabelSm.copyWith(
            color: palette.profileMuted,
          ),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: AppTypography.profileBodyMd.copyWith(
            color: palette.profileInk,
          ),
          decoration: _inputDecoration(palette),
        ),
      ],
    );
  }
}

class _SelectField extends StatelessWidget {
  const _SelectField({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<ProfileOption> options;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.profileLabelSm.copyWith(
            color: palette.profileMuted,
          ),
        ),
        const SizedBox(height: 4),
        DropdownButton<String>(
          value: value,
          isExpanded: true,
          underline: const SizedBox.shrink(),
          borderRadius: BorderRadius.circular(12),
          dropdownColor: palette.profileCard,
          icon: Icon(Icons.expand_more, size: 18, color: palette.profileMuted),
          style: AppTypography.profileBodyMd.copyWith(
            color: palette.profileInk,
          ),
          items: [
            for (final option in options)
              DropdownMenuItem<String>(
                value: option.value,
                child: Text(
                  option.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: (next) {
            if (next != null) onChanged(next);
          },
        ),
      ],
    );
  }
}

InputDecoration _inputDecoration(AppPalette palette) {
  return InputDecoration(
    filled: true,
    fillColor: palette.profileLow,
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: palette.profileContainerInk, width: 2),
    ),
  );
}

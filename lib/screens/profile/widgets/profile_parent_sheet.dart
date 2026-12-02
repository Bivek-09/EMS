import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/floating_toast.dart';
import '../profile_data.dart';
import 'profile_sheet.dart';

/// `modal-parent`: two verified guardian cards plus an inline phone editor that
/// updates the shared state and the showcase preview on save.
Future<void> showParentInfoSheet({
  required BuildContext context,
  required StudentProfile profile,
  required ValueChanged<StudentProfile> onSave,
}) {
  return showProfileSheet<void>(
    context: context,
    maxHeightFactor: 0.88,
    builder: (_) => ProfileParentSheet(profile: profile, onSave: onSave),
  );
}

class ProfileParentSheet extends StatefulWidget {
  const ProfileParentSheet({
    super.key,
    required this.profile,
    required this.onSave,
  });

  final StudentProfile profile;
  final ValueChanged<StudentProfile> onSave;

  @override
  State<ProfileParentSheet> createState() => _ProfileParentSheetState();
}

class _ProfileParentSheetState extends State<ProfileParentSheet> {
  late final TextEditingController _father;
  late final TextEditingController _mother;

  @override
  void initState() {
    super.initState();
    _father = TextEditingController(text: widget.profile.fatherPhone);
    _mother = TextEditingController(text: widget.profile.motherPhone);
  }

  @override
  void dispose() {
    _father.dispose();
    _mother.dispose();
    super.dispose();
  }

  void _saveContacts() {
    final father = _father.text.trim();
    final mother = _mother.text.trim();
    if (father.isEmpty || mother.isEmpty) return;
    widget.onSave(
      widget.profile.copyWith(fatherPhone: father, motherPhone: mother),
    );
    FloatingToast.show(context, 'Parent contacts updated!', bottom: true);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final profile = widget.profile;

    return ProfileSheet(
      title: 'Parent & Guardian Info',
      subtitle: 'Verified Emergency Contacts',
      maxHeightFactor: 0.88,
      footer: ProfileFooterButton(
        label: 'Done',
        onTap: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _GuardianCard(
            name: profile.fatherName,
            role: 'Father • Civil Engineer',
            phone: profile.fatherPhone,
            avatar: Icons.person,
            background: palette.profileContainerInk,
            foreground: palette.onPrimary,
            primary: true,
            palette: palette,
            onChat: () => FloatingToast.show(
              context,
              'Messaging father on WhatsApp: ${profile.fatherPhone}',
              bottom: true,
            ),
            onCall: () => FloatingToast.show(
              context,
              'Calling ${profile.fatherName}...',
              bottom: true,
            ),
          ),
          const SizedBox(height: 12),
          _GuardianCard(
            name: profile.motherName,
            role: 'Mother • Educator',
            phone: profile.motherPhone,
            avatar: Icons.person_4,
            background: palette.profileSecondaryContainer,
            foreground: palette.profileOnSecondaryContainer,
            palette: palette,
            onChat: () => FloatingToast.show(
              context,
              'Messaging mother on WhatsApp: ${profile.motherPhone}',
              bottom: true,
            ),
            onCall: () => FloatingToast.show(
              context,
              'Calling ${profile.motherName}...',
              bottom: true,
            ),
          ),
          const SizedBox(height: 12),
          _ContactEditor(
            father: _father,
            mother: _mother,
            palette: palette,
            onSave: _saveContacts,
          ),
        ],
      ),
    );
  }
}

class _GuardianCard extends StatelessWidget {
  const _GuardianCard({
    required this.name,
    required this.role,
    required this.phone,
    required this.avatar,
    required this.background,
    required this.foreground,
    required this.palette,
    required this.onChat,
    required this.onCall,
    this.primary = false,
  });

  final String name;
  final String role;
  final String phone;
  final IconData avatar;
  final Color background;
  final Color foreground;
  final AppPalette palette;
  final VoidCallback onChat;
  final VoidCallback onCall;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: palette.profileLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: palette.profileDivider.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: background,
                  shape: BoxShape.circle,
                ),
                child: Icon(avatar, size: 20, color: foreground),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTypography.profileLabelLg.copyWith(
                        color: palette.profileInk,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      role,
                      style: AppTypography.profileBodySm.copyWith(
                        color: palette.profileFaint,
                      ),
                    ),
                  ],
                ),
              ),
              if (primary)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: palette.profileGlow,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Primary',
                    style: AppTypography.profileBodySm.copyWith(
                      color: palette.profileSecondaryFixedInk,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                phone,
                style: AppTypography.profileLabelMd.copyWith(
                  color: palette.profileInk,
                ),
              ),
              Row(
                children: [
                  _CircleAction(
                    icon: Icons.chat,
                    background: palette.profileChip,
                    foreground: palette.profileContainerInk,
                    onTap: onChat,
                  ),
                  const SizedBox(width: 8),
                  _CircleAction(
                    icon: Icons.call,
                    background: palette.profileContainerInk,
                    foreground: palette.onPrimary,
                    onTap: onCall,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({
    required this.icon,
    required this.background,
    required this.foreground,
    required this.onTap,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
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
          decoration: BoxDecoration(color: background, shape: BoxShape.circle),
          child: Icon(icon, size: 16, color: foreground),
        ),
      ),
    );
  }
}

class _ContactEditor extends StatelessWidget {
  const _ContactEditor({
    required this.father,
    required this.mother,
    required this.palette,
    required this.onSave,
  });

  final TextEditingController father;
  final TextEditingController mother;
  final AppPalette palette;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(top: 4),
        iconColor: palette.profileContainerInk,
        collapsedIconColor: palette.profileContainerInk,
        title: Text(
          'Edit Parent Phone Numbers',
          style: AppTypography.profileLabelMd.copyWith(
            color: palette.profileContainerInk,
          ),
        ),
        children: [
          TextField(
            controller: father,
            style: AppTypography.profileBodySm.copyWith(
              color: palette.profileInk,
            ),
            decoration: InputDecoration(
              labelText: "Father's Contact",
              labelStyle: AppTypography.profileBodySm.copyWith(
                color: palette.profileFaint,
              ),
              filled: true,
              fillColor: palette.profileChip,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: mother,
            style: AppTypography.profileBodySm.copyWith(
              color: palette.profileInk,
            ),
            decoration: InputDecoration(
              labelText: "Mother's Contact",
              labelStyle: AppTypography.profileBodySm.copyWith(
                color: palette.profileFaint,
              ),
              filled: true,
              fillColor: palette.profileChip,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ProfileFooterButton(label: 'Save Contact Numbers', onTap: onSave),
        ],
      ),
    );
  }
}

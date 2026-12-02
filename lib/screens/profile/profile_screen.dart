import 'package:flutter/material.dart';


import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/floating_toast.dart';
import 'profile_data.dart';
import 'widgets/profile_academic_sheet.dart';
import 'widgets/profile_avatar_picker_sheet.dart';
import '../shell/app_bottom_nav.dart';
import 'widgets/profile_documents_sheet.dart';
import 'widgets/profile_edit_sheet.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_parent_sheet.dart';
import 'widgets/profile_parts.dart';
import 'widgets/profile_personal_sheet.dart';

import 'widgets/profile_showcase_card.dart';

/// Native Flutter re-engineering of the Student Profile Stitch reference. One
/// fixed header, one scrollable profile body, one translucent tab bar. The
/// shared [StudentProfile] state is edited by every sheet in the reference.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    this.onBack,
    required this.onHomeTap,
    required this.onCalendarTap,
    required this.onMoreTap,
    this.showBottomNav = true,
    this.showHeader = true,
    this.onEditProfile,
  });

  final VoidCallback? onBack;
  final VoidCallback onHomeTap;
  final VoidCallback onCalendarTap;
  final VoidCallback onMoreTap;
  final bool showBottomNav;
  final bool showHeader;
  final VoidCallback? onEditProfile;

  @override
  State<ProfileScreen> createState() => ProfileScreenState();
}

class ProfileScreenState extends State<ProfileScreen> {
  StudentProfile _profile = ProfileData.initial;
  final String _language = 'en';

  Map<String, String> get _labels =>
      _language == 'ne' ? ProfileData.nepaliLabels : ProfileData.englishLabels;

  @override
  void dispose() {
    FloatingToast.dismiss();
    super.dispose();
  }

  Future<void> openEditProfile() => _editProfile();

  Future<void> _editProfile() async {
    final updated = await showProfileEditSheet(
      context: context,
      profile: _profile,
    );
    if (updated == null || !mounted) return;
    setState(() => _profile = updated);
    FloatingToast.show(
      context,
      'Profile details updated successfully!',
      bottom: true,
    );
  }

  void _persistParentProfile(StudentProfile profile) {
    if (!mounted) return;
    setState(() => _profile = profile);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);



    return Scaffold(
      backgroundColor: palette.profileCanvas,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.showHeader)
            ProfileHeader(
              title: _labels['title'] ?? 'Profile',
              onBack: widget.onBack,
              onNotificationsTap: () => FloatingToast.show(
                context,
                'You have 2 unread school announcements',
                bottom: true,
              ),
              onEditTap: _editProfile,
            ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProfileShowcaseCard(
                    profile: _profile,
                    onAvatarTap: () => showAvatarPickerSheet(context: context),
                    onEdit: _editProfile,
                    onViewProfile: () => showPersonalDetailsSheet(
                      context: context,
                      profile: _profile,
                      onEdit: _editProfile,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ProfileSectionCard(
                    title: 'Account & Academic Info',
                    rows: [
                      ProfileInfoRow(
                        icon: Icons.person,
                        title: 'Personal Details',
                        subtitle: _profile.addressPreview,
                        onTap: () => showPersonalDetailsSheet(
                          context: context,
                          profile: _profile,
                          onEdit: _editProfile,
                        ),
                      ),
                      ProfileInfoRow(
                        icon: Icons.school,
                        title: 'Academic Info',
                        subtitle: 'Sagarmatha • 95.4% Attendance • GPA 3.85',
                        onTap: () => showAcademicDossierSheet(context: context),
                      ),
                      ProfileInfoRow(
                        icon: Icons.family_restroom,
                        title: 'Parent Info',
                        subtitle: _profile.parentPreview,
                        onTap: () => showParentInfoSheet(
                          context: context,
                          profile: _profile,
                          onSave: _persistParentProfile,
                        ),
                      ),
                      ProfileInfoRow(
                        icon: Icons.badge,
                        title: 'Documents & ID Card',
                        subtitle:
                            'Smart ID Card, Marksheet & Passes (4 active)',
                        onTap: () => showDocumentsSheet(
                          context: context,
                          profile: _profile,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _Footer(palette: palette),
                ],
              ),
            ),
          ),
          if (widget.showBottomNav) const AppBottomNav(),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Text(
            'Guras EMS v2.4.1',
            style: AppTypography.profileBodySm.copyWith(
              color: palette.profileFaint,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Academic Session 2082-83 BS • Pokhara Valley',
            style: AppTypography.profileLabelSm.copyWith(
              color: palette.profileFaint.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

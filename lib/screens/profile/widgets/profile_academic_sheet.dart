import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/floating_toast.dart';
import '../profile_data.dart';
import 'profile_parts.dart';
import 'profile_sheet.dart';

/// `modal-academic`: the term toggle swaps exactly the figures transcribed in
/// [TermSnapshot]; no other content or geometry changes.
Future<void> showAcademicDossierSheet({required BuildContext context}) {
  return showProfileSheet<void>(
    context: context,
    maxHeightFactor: 0.88,
    builder: (_) => const ProfileAcademicSheet(),
  );
}

class ProfileAcademicSheet extends StatefulWidget {
  const ProfileAcademicSheet({super.key});

  @override
  State<ProfileAcademicSheet> createState() => _ProfileAcademicSheetState();
}

class _ProfileAcademicSheetState extends State<ProfileAcademicSheet> {
  bool _currentTerm = true;

  TermSnapshot get _term =>
      _currentTerm ? TermSnapshot.current : TermSnapshot.first;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final term = _term;

    return ProfileSheet(
      title: 'Academic Dossier',
      subtitle: ProfileData.session,
      maxHeightFactor: 0.88,
      footer: ProfileFooterButton(
        label: 'Done',
        onTap: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: palette.profileLow,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _TermButton(
                    label: TermSnapshot.current.label,
                    selected: _currentTerm,
                    palette: palette,
                    onTap: () => setState(() => _currentTerm = true),
                  ),
                ),
                Expanded(
                  child: _TermButton(
                    label: TermSnapshot.first.label,
                    selected: !_currentTerm,
                    palette: palette,
                    onTap: () => setState(() => _currentTerm = false),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ProfileValueTile(
            label: 'School House',
            value: 'Sagarmatha (Red House)',
            icon: Icons.flag,
            iconColor: palette.profileSecondaryFixedInk,
            trailing: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: palette.primary,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(height: 10),
          ProfileValueTile(
            label: 'Class Teacher',
            value: 'Mr. Ramesh Adhikari',
            subLabel: 'Senior Faculty, Mathematics Dept.',
            trailing: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => FloatingToast.show(
                  context,
                  'Messaging Teacher: Mr. Ramesh Adhikari',
                  bottom: true,
                ),
                customBorder: const CircleBorder(),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: palette.profileChip,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.chat,
                    size: 18,
                    color: palette.profileContainerInk,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          ProfileValueGrid(
            tiles: [
              ProfileValueTile(
                label: 'Overall Attendance',
                value: term.attendance,
                subLabel: term.attendanceDays,
                compact: true,
                bold: true,
                valueColor: palette.primary,
              ),
              ProfileValueTile(
                label: 'Term Rank & GPA',
                value: term.rank,
                subLabel: term.gpa,
                compact: true,
                bold: true,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: palette.profileLow,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Subject Breakdown (Latest)',
                      style: AppTypography.profileLabelMd.copyWith(
                        color: palette.profileInk,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: palette.profileGlow,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        term.badge,
                        style: AppTypography.profileBodySm.copyWith(
                          color: palette.profilePrimaryFixedInk,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _ScoreRow(
                  label: 'Comp. Mathematics',
                  score: term.math,
                  palette: palette,
                ),
                const SizedBox(height: 8),
                _ScoreRow(
                  label: 'Science & Tech',
                  score: term.science,
                  palette: palette,
                ),
                const SizedBox(height: 8),
                _ScoreRow(
                  label: 'English Literature',
                  score: term.english,
                  palette: palette,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TermButton extends StatelessWidget {
  const _TermButton({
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
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? palette.profileCard : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: selected
                ? const [
                    BoxShadow(
                      color: Color(0x14000000),
                      blurRadius: 2,
                      offset: Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.profileLabelMd.copyWith(
              color: selected ? palette.primary : palette.profileMuted,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _ScoreRow extends StatelessWidget {
  const _ScoreRow({
    required this.label,
    required this.score,
    required this.palette,
  });

  final String label;
  final String score;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTypography.profileBodySm.copyWith(
            color: palette.profileFaint,
          ),
        ),
        Text(
          score,
          style: AppTypography.profileBodySm.copyWith(
            color: palette.profileInk,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

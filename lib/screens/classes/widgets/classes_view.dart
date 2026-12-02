import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../classes_data.dart';

/// "My Class" panel: filter pills, active class summary, quick stats,
/// leadership and the branded affiliation banner.
class ClassesView extends StatefulWidget {
  const ClassesView({super.key});

  @override
  State<ClassesView> createState() => _ClassesViewState();
}

class _ClassesViewState extends State<ClassesView> {
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: 8),
            _ClassPill(
              label: 'Current',
              active: _filter == 0,
              palette: palette,
              onTap: () => setState(() => _filter = 0),
            ),
            const SizedBox(width: 8),
            _ClassPill(
              label: 'All Classes',
              active: _filter == 1,
              palette: palette,
              onTap: () => setState(() => _filter = 1),
            ),
            const SizedBox(width: 8),
          ],
        ),
        const SizedBox(height: 16),
        _ActiveClassCard(palette: palette),
        const SizedBox(height: 8),
        _QuickStats(palette: palette),
        const SizedBox(height: 16),
        _ClassLeadership(palette: palette),
        const SizedBox(height: 16),
        _BrandBanner(palette: palette),
      ],
    );
  }
}

class _ClassPill extends StatelessWidget {
  const _ClassPill({
    required this.label,
    required this.active,
    required this.palette,
    required this.onTap,
  });

  final String label;
  final bool active;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          decoration: BoxDecoration(
            color: active ? palette.primary : palette.classesContainer,
            borderRadius: BorderRadius.circular(999),
            boxShadow: active ? AppShadows.classesCard : null,
          ),
          child: Text(
            label,
            style: AppTypography.classesLabelMd.copyWith(
              color: active ? palette.onPrimary : palette.classesVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _ActiveClassCard extends StatelessWidget {
  const _ActiveClassCard({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.classesLowest,
        borderRadius: BorderRadius.circular(AppRadii.md),
        boxShadow: AppShadows.classesFeature,
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: StitchColors.indigo50,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.groups,
              size: 26,
              color: StitchColors.indigo700,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      ClassesData.className,
                      style: AppTypography.classesHeadlineSm.copyWith(
                        color: palette.classesFixedText,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: palette.classesFixed,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        ClassesData.section,
                        style: AppTypography.classesLabelSm.copyWith(
                          color: palette.classesFixedText,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  'Class Teacher: ${ClassesData.classTeacher}',
                  style: AppTypography.classesBodySm.copyWith(
                    color: palette.classesVariant,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.meeting_room, size: 14, color: palette.primary),
                    const SizedBox(width: 4),
                    Text(
                      ClassesData.classRoom,
                      style: AppTypography.classesLabelSm.copyWith(
                        color: palette.classesVariant,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(Icons.badge, size: 14, color: palette.primary),
                    const SizedBox(width: 4),
                    Text(
                      ClassesData.studentCount,
                      style: AppTypography.classesLabelSm.copyWith(
                        color: palette.classesVariant,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: palette.classesContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.chevron_right,
              size: 20,
              color: palette.classesVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickStats extends StatelessWidget {
  const _QuickStats({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            palette: palette,
            label: 'Attendance',
            icon: Icons.how_to_reg,
            iconColor: StitchColors.emerald600,
            value: ClassesData.attendance,
            note: ClassesData.attendanceNote,
            noteColor: StitchColors.emerald700,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StatCard(
            palette: palette,
            label: 'Class Rank',
            icon: Icons.military_tech,
            iconColor: StitchColors.amber600,
            value: ClassesData.rank,
            note: ClassesData.rankNote,
            noteColor: palette.classesVariant,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.palette,
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.note,
    required this.noteColor,
  });

  final AppPalette palette;
  final String label;
  final IconData icon;
  final Color iconColor;
  final String value;
  final String note;
  final Color noteColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.classesLowest,
        borderRadius: BorderRadius.circular(AppRadii.md),
        boxShadow: AppShadows.classesCard,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label.toUpperCase(),
                style: AppTypography.classesLabelSm.copyWith(
                  color: palette.classesVariant,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 1,
                ),
              ),
              Icon(icon, size: 18, color: iconColor),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTypography.classesMetric.copyWith(
              color: palette.classesFixedText,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            note,
            style: AppTypography.classesBodyXs.copyWith(color: noteColor),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ClassLeadership extends StatelessWidget {
  const _ClassLeadership({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.classesLowest,
        borderRadius: BorderRadius.circular(AppRadii.md),
        boxShadow: AppShadows.classesCard,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Class Leadership',
                style: AppTypography.classesLabelLg.copyWith(
                  color: palette.classesFixedText,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              Text(
                '2082 Session',
                style: AppTypography.classesLabelSm.copyWith(
                  color: palette.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          for (final leader in ClassesData.leaders) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: leader.background,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        leader.initials,
                        style: AppTypography.classesLabelMd.copyWith(
                          color: leader.foreground,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          leader.name,
                          style: AppTypography.classesLabelMd.copyWith(
                            color: palette.classesFixedText,
                          ),
                        ),
                        Text(
                          leader.role,
                          style: AppTypography.classesBodyXs.copyWith(
                            color: palette.classesVariant,
                          ),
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
                      color: palette.classesContainer,
                      borderRadius: BorderRadius.circular(AppRadii.sm),
                    ),
                    child: Text(
                      leader.roll,
                      style: AppTypography.classesLabelSm.copyWith(
                        color: palette.classesVariant,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BrandBanner extends StatelessWidget {
  const _BrandBanner({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            palette.classesLow,
            palette.classesContainer,
            palette.classesSecondaryFixed.withValues(alpha: 0.30),
          ],
        ),
        boxShadow: AppShadows.classesPanel,
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: palette.primary.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.school, size: 36, color: palette.primary),
          ),
          const SizedBox(height: 12),
          Text(
            'Reach Higher',
            style: AppTypography.classesHeadlineSm.copyWith(
              color: palette.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 260),
            child: Text(
              'with Guras EMS Student Portal',
              style: AppTypography.classesLabelMd.copyWith(
                color: palette.classesVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 4),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 240),
            child: Text(
              'Nurturing intellect, character & ethical leadership for tomorrow',
              style: AppTypography.classesBodyXs.copyWith(
                color: palette.classesVariant.withValues(alpha: 0.80),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: palette.classesLowest.withValues(alpha: 0.80),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: StitchColors.greenDot,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'Affiliated to NEB Board Nepal'.toUpperCase(),
                  style: AppTypography.classesLabelSm.copyWith(
                    color: palette.classesVariant,
                    fontSize: 10,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

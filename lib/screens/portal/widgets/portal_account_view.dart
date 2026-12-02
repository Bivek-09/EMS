import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../portal_data.dart';

/// Account tab: student profile, information grid and account actions.
class PortalAccountView extends StatelessWidget {
  const PortalAccountView({super.key, required this.onFeeInvoices});

  final VoidCallback onFeeInvoices;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
      children: [
        _Card(
          palette: palette,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: StitchColors.rose100, width: 4),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/student_portrait.jpg'),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: AppShadows.card,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  PortalData.studentName,
                  style: AppTypography.portalAppName.copyWith(
                    color: palette.textStrong,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  PortalData.studentRoll,
                  style: AppTypography.portalMeta.copyWith(
                    color: palette.textMuted,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: StitchColors.emerald50,
                    border: Border.all(
                      color: StitchColors.emerald700.withValues(alpha: 0.25),
                    ),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: StitchColors.emerald700,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Active Student',
                        style: AppTypography.portalMeta.copyWith(
                          color: StitchColors.emerald700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _Card(
          palette: palette,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Student Information',
                  style: AppTypography.titleSmall.copyWith(
                    color: palette.textStrong,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _InfoTile(
                        label: 'Student ID',
                        value: PortalData.studentId,
                        palette: palette,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _InfoTile(
                        label: 'Guardian',
                        value: PortalData.guardian,
                        palette: palette,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _InfoTile(
                        label: 'Emergency Contact',
                        value: PortalData.emergencyContact,
                        palette: palette,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _Card(
          palette: palette,
          child: Column(
            children: [
              _ActionTile(
                icon: Icons.receipt_long_outlined,
                label: 'Fee Invoices & Dues',
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: StitchColors.emerald50,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'Cleared',
                    style: AppTypography.portalBadge.copyWith(
                      color: StitchColors.emerald700,
                    ),
                  ),
                ),
                palette: palette,
                onTap: onFeeInvoices,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.palette, required this.child});

  final AppPalette palette;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: palette.portalContainer,
        border: Border.all(color: palette.border),
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.card,
      ),
      child: child,
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.label,
    required this.value,
    required this.palette,
  });

  final String label;
  final String value;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: StitchColors.slate50,
        border: Border.all(color: StitchColors.slate100),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.portalMeta.copyWith(
              color: StitchColors.slate400,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: AppTypography.labelSmall.copyWith(
              color: StitchColors.slate800,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.trailing,
    required this.palette,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Widget trailing;
  final AppPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(icon, size: 20, color: palette.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: AppTypography.titleSmall.copyWith(
                    color: palette.textStrong,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}

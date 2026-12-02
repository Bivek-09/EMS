import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../transport_data.dart';
import '../transport_sheets.dart';

/// Transport staff dossier and the central helpline row.
class TransportStaffCard extends StatelessWidget {
  const TransportStaffCard({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'Transport Staff',
                    style: AppTypography.feesTitle.copyWith(
                      color: palette.feesInk,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: palette.feesHigh,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                    ),
                    child: Text(
                      'Duty Active',
                      style: AppTypography.feesLabelSmall.copyWith(
                        color: palette.feesPrimaryInk,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                'Assigned 2 Staff',
                style: AppTypography.feesBodySmall.copyWith(
                  color: palette.feesMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        for (final staff in TransportData.staff)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: _StaffTile(
              staff: staff,
              palette: palette,
              onCall: () => showTransportCallSheet(context, staff: staff),
            ),
          ),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: palette.feesHigh,
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: palette.feesCard,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.support_agent,
                  size: 20,
                  color: palette.feesPrimaryInk,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      TransportData.controlDeskName,
                      style: AppTypography.feesLabelMedium.copyWith(
                        color: palette.feesInk,
                      ),
                    ),
                    Text(
                      TransportData.controlDeskPhone,
                      style: AppTypography.feesBodySmall.copyWith(
                        color: palette.feesMuted,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => showTransportCallSheet(
                    context,
                    staff: const TransportStaff(
                      name: TransportData.controlDeskName,
                      role: 'Central School Transport Helpline',
                      credential: 'Toll-Free Control Desk',
                      phone: TransportData.controlDeskDial,
                      icon: Icons.support_agent,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: palette.feesCard,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      boxShadow: AppShadows.feesCard,
                    ),
                    child: Text(
                      'Call Desk',
                      style: AppTypography.feesLabelMedium.copyWith(
                        color: palette.feesPrimaryInk,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

@immutable
class _StaffTile extends StatelessWidget {
  const _StaffTile({
    required this.staff,
    required this.palette,
    required this.onCall,
  });

  final TransportStaff staff;
  final AppPalette palette;
  final VoidCallback onCall;

  String get _initials => staff.name
      .split(' ')
      .take(2)
      .map((part) => part.isEmpty ? '' : part[0])
      .join();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: palette.feesCard,
        borderRadius: BorderRadius.circular(AppRadii.md),
        boxShadow: AppShadows.feesCard,
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: palette.feesHigh,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                _initials,
                style: AppTypography.feesLabelLarge.copyWith(
                  color: palette.feesPrimaryInk,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  staff.name,
                  style: AppTypography.feesLabelLarge.copyWith(
                    color: palette.feesInk,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  staff.role,
                  style: AppTypography.feesBodySmall.copyWith(
                    color: palette.feesMuted,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(staff.icon, size: 14, color: palette.feesPrimaryInk),
                    const SizedBox(width: 4),
                    Text(
                      staff.credential,
                      style: AppTypography.feesLabelSmall.copyWith(
                        color: palette.feesPrimaryInk,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Material(
            color: Colors.transparent,
            child: IconButton(
              tooltip: 'Call ${staff.name}',
              onPressed: onCall,
              icon: const Icon(Icons.call, size: 20),
              color: palette.onPrimary,
              style: IconButton.styleFrom(
                backgroundColor: palette.feesPrimaryInk,
                minimumSize: const Size(44, 44),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

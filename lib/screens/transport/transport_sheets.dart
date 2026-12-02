import 'package:flutter/material.dart';

import '../../core/design_system.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/app_bottom_sheet.dart';
import '../../core/widgets/floating_toast.dart';
import '../../core/widgets/sheet_parts.dart';
import 'transport_data.dart';

/// Call confirmation sheet mirroring the Stitch `callModal` dialog.
Future<void> showTransportCallSheet(
  BuildContext context, {
  required TransportStaff staff,
}) async {
  final palette = AppColors.of(context);

  await showAppBottomSheet(
    context: context,
    title: 'Confirm Call',
    icon: Icons.call,
    iconColor: palette.onPrimary,
    iconBackground: palette.feesPrimaryInk,
    content: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SheetTintedBox(
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: palette.feesPrimaryInk,
                  shape: BoxShape.circle,
                ),
                child: Icon(staff.icon, size: 24, color: palette.onPrimary),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      staff.name,
                      style: AppTypography.feesLabelLarge.copyWith(
                        color: palette.feesInk,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      staff.role,
                      style: AppTypography.feesBodySmall.copyWith(
                        color: palette.feesMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SheetInfoRow(label: 'Direct Helpline', value: staff.phone),
        SheetInfoRow(label: 'Status', value: staff.credential),
        const SizedBox(height: AppSpacing.md),
        SheetPrimaryButton(
          label: 'Call Now',
          icon: Icons.phone_in_talk,
          onPressed: () {
            Navigator.of(context).pop();
            FloatingToast.show(
              context,
              'Dialing ${staff.phone}…',
              icon: '↗',
              bottom: true,
            );
          },
        ),
      ],
    ),
  );
}

/// Stop detail sheet mirroring the Stitch `stopDetailModal` dialog.
Future<void> showTransportStopSheet(
  BuildContext context, {
  required TransportStop stop,
}) async {
  final palette = AppColors.of(context);

  await showAppBottomSheet(
    context: context,
    title: 'Stop Details',
    icon: Icons.pin_drop,
    iconColor: palette.onPrimary,
    iconBackground: palette.feesPrimaryInk,
    content: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SheetTintedBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stop.name,
                style: AppTypography.feesLabelLarge.copyWith(
                  color: palette.feesInk,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                stop.detailTime,
                style: AppTypography.feesLabelMedium.copyWith(
                  color: palette.feesPrimaryInk,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          stop.detail,
          style: AppTypography.feesBodyMedium.copyWith(
            color: palette.feesInk,
            height: 1.6,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SheetPrimaryButton(
          label: 'Close Details',
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    ),
  );
}

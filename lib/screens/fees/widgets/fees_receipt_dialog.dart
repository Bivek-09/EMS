import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/floating_toast.dart';
import '../fees_data.dart';

/// Printable fee-clearance voucher from the reference. Opening a payment-history
/// row overrides the transaction number, title, date, channel and amount.
Future<void> showFeesReceiptDialog({
  required BuildContext context,
  ReceiptDetails details = const ReceiptDetails(),
}) {
  return showDialog<void>(
    context: context,
    barrierColor: StitchColors.scrimModal,
    builder: (dialogContext) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: AppColors.of(dialogContext).feesCard,
        child: _ReceiptContent(details: details),
      ),
    ),
  );
}

class _ReceiptContent extends StatelessWidget {
  const _ReceiptContent({required this.details});

  final ReceiptDetails details;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 448),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.9,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(Icons.verified, size: 20, color: palette.feesPrimaryInk),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'OFFICIAL CLEARANCE VOUCHER',
                      style: AppTypography.feesLabelMedium.copyWith(
                        color: palette.feesInk,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  _IconButton(
                    tooltip: 'Print or Save PDF',
                    icon: Icons.print,
                    onTap: () => FloatingToast.show(
                      context,
                      'Preparing official Fee Clearance PDF for print...',
                    ),
                  ),
                  const SizedBox(width: 4),
                  _IconButton(
                    tooltip: 'Close Receipt',
                    icon: Icons.close,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: palette.feesFaint, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Opacity(
                          opacity: 0.06,
                          child: IgnorePointer(
                            child: Center(
                              child: Transform.rotate(
                                angle: -45 * math.pi / 180,
                                child: Text(
                                  'CLEARED',
                                  style: AppTypography.feesReceiptWatermark
                                      .copyWith(color: palette.feesPrimaryInk),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Column(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: palette.feesHeaderBg,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.school,
                                size: 24,
                                color: palette.onPrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'GURAS ENGLISH SECONDARY SCHOOL',
                              textAlign: TextAlign.center,
                              style: AppTypography.feesTitle.copyWith(
                                color: palette.feesPrimaryInk,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.4,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Pokhara Valley, Kaski, Gandaki Province, Nepal',
                              textAlign: TextAlign.center,
                              style: AppTypography.feesBodySmall.copyWith(
                                fontSize: 11,
                                color: palette.feesMuted,
                              ),
                            ),
                            Text(
                              'Reg. No: 48291/072 • PAN: 602391823 • '
                              'Affiliated to NEB',
                              textAlign: TextAlign.center,
                              style: AppTypography.feesLabelSmall.copyWith(
                                fontSize: 10,
                                color: palette.feesFaint,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: palette.feesFixedTint,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                'ACADEMIC FEE CLEARANCE CERTIFICATE & RECEIPT',
                                textAlign: TextAlign.center,
                                style: AppTypography.feesLabelSmall.copyWith(
                                  color: palette.feesBadgeInk,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: palette.feesLow,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: _Meta(
                                  label: 'Receipt / Inv No:',
                                  value: details.number,
                                ),
                              ),
                              Expanded(
                                child: _Meta(
                                  label: 'Date of Issue:',
                                  value: details.date,
                                  alignEnd: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: palette.feesLow.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: _Particular(
                                      label: 'Student Name:',
                                      value: FeesData.studentName,
                                    ),
                                  ),
                                  Expanded(
                                    child: _Particular(
                                      label: 'Student ID:',
                                      value: FeesData.studentId,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Expanded(
                                    child: _Particular(
                                      label: 'Grade & Section:',
                                      value: 'Class 10 - Sec A',
                                    ),
                                  ),
                                  Expanded(
                                    child: _Particular(
                                      label: 'Roll Number:',
                                      value: FeesData.rollNo,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Container(
                                  padding: const EdgeInsets.only(top: 4),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      top: BorderSide(
                                        color: palette.feesDivider,
                                      ),
                                    ),
                                  ),
                                  child: _Particular(
                                    label: 'Guardian / Parent:',
                                    value: 'Mr. Surendra Don',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'FEE BREAKDOWN & STATUS',
                          style: AppTypography.feesLabelSmall.copyWith(
                            color: palette.feesFaint,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const _ClearanceRow(
                          title: '1st Term Tuition & Exam Dues',
                          subtitle: 'Baishakh–Ashoj (Full Session)',
                          amount: 'NPR 60,000',
                        ),
                        _ClearanceRow(
                          title: details.title,
                          subtitle: details.channel,
                          amount: 'NPR 25,500',
                        ),
                        const _ClearanceRow(
                          title: 'Annual Tech, Lab & Library Cess',
                          subtitle: 'Academic Session 2082–83',
                          amount: 'NPR 28,000',
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.only(top: 8),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: palette.feesDivider,
                                width: 2,
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _TotalRow(
                                label: 'Total Annual Assessment:',
                                value: FeesData.npr(FeesData.totalAnnual),
                              ),
                              _TotalRow(
                                label: 'Total Cleared / Paid to Date:',
                                value: details.amount,
                                strong: true,
                                valueColor: StitchColors.emerald800,
                              ),
                              _TotalRow(
                                label: 'Outstanding Dues (Payable Kartik 30):',
                                value: 'NPR 14,500',
                                valueColor: palette.feesSecondaryInk,
                              ),
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: palette.feesLow,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'In words: Nepalese Rupees One Lakh Thirteen '
                                  'Thousand Five Hundred Only',
                                  style: AppTypography.feesLabelSmall.copyWith(
                                    fontSize: 10,
                                    fontStyle: FontStyle.italic,
                                    color: palette.feesMuted,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: palette.feesLow,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: palette.feesCard,
                                  border: Border.all(
                                    color: palette.feesDivider,
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Icon(
                                  Icons.qr_code,
                                  size: 34,
                                  color: palette.feesHeaderBg,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.verified,
                                          size: 14,
                                          color: StitchColors.emerald700,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          'Digital Accounts Seal',
                                          style: AppTypography.feesLabelSmall
                                              .copyWith(
                                                color: StitchColors.emerald700,
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      'Scan to verify on gurasems.edu.np/verify',
                                      style: AppTypography.feesLabelSmall
                                          .copyWith(
                                            fontSize: 10,
                                            color: palette.feesFaint,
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
                                  color: StitchColors.feesEmerald100,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  'STATUS: CLEARED',
                                  style: AppTypography.feesLabelSmall.copyWith(
                                    fontSize: 10,
                                    color: StitchColors.emerald800,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: _Signature(
                                name: 'Sunil Shrestha',
                                role: 'Accounts / Bursar Officer',
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _Signature(
                                name: 'Dr. R. K. Thapa',
                                role: 'Chief Administrative Officer',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _FooterButton(
                      label: 'Print / Save PDF',
                      icon: Icons.download,
                      filled: true,
                      onTap: () => FloatingToast.show(
                        context,
                        'Preparing official Fee Clearance PDF for print...',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FooterButton(
                      label: 'Share Voucher',
                      icon: Icons.share,
                      filled: false,
                      onTap: () => FloatingToast.show(
                        context,
                        'Clearance Receipt link & voucher details copied!',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  const _IconButton({
    required this.tooltip,
    required this.icon,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Tooltip(
          message: tooltip,
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: palette.feesChip,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: palette.feesMuted),
          ),
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({
    required this.label,
    required this.value,
    this.alignEnd = false,
  });

  final String label;
  final String value;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.feesLabelSmall.copyWith(
            color: palette.feesFaint,
          ),
        ),
        Text(
          value,
          textAlign: alignEnd ? TextAlign.right : TextAlign.left,
          style: AppTypography.feesLabelMedium.copyWith(
            color: palette.feesInk,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _Particular extends StatelessWidget {
  const _Particular({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label ',
            style: AppTypography.feesBodySmall.copyWith(
              fontSize: 12,
              color: palette.feesFaint,
            ),
          ),
          TextSpan(
            text: value,
            style: AppTypography.feesBodySmall.copyWith(
              fontSize: 12,
              color: palette.feesInk,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _ClearanceRow extends StatelessWidget {
  const _ClearanceRow({
    required this.title,
    required this.subtitle,
    required this.amount,
  });

  final String title;
  final String subtitle;
  final String amount;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: palette.feesDivider)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.feesBodySmall.copyWith(
                    fontSize: 12,
                    color: palette.feesInk,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  subtitle,
                  style: AppTypography.feesLabelSmall.copyWith(
                    fontSize: 10,
                    color: palette.feesMuted,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: AppTypography.feesBodySmall.copyWith(
                  fontSize: 12,
                  color: palette.feesInk,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Cleared',
                style: AppTypography.feesLabelSmall.copyWith(
                  fontSize: 10,
                  color: StitchColors.emerald700,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({
    required this.label,
    required this.value,
    this.strong = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool strong;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final style = AppTypography.feesBodySmall.copyWith(
      fontSize: strong ? 14 : 12,
      color: strong ? StitchColors.emerald800 : palette.feesMuted,
      fontWeight: strong ? FontWeight.w700 : FontWeight.w400,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style.copyWith(color: valueColor ?? style.color)),
        ],
      ),
    );
  }
}

class _Signature extends StatelessWidget {
  const _Signature({required this.name, required this.role});

  final String name;
  final String role;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Column(
      children: [
        SizedBox(
          height: 24,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Text(
              name,
              style: AppTypography.feesLabelSmall.copyWith(
                fontSize: 11,
                color: palette.feesPrimaryInk,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(top: 2),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: palette.feesFaint.withValues(alpha: 0.4)),
            ),
          ),
          child: Text(
            role,
            textAlign: TextAlign.center,
            style: AppTypography.feesLabelSmall.copyWith(
              fontSize: 10,
              color: palette.feesFaint,
            ),
          ),
        ),
      ],
    );
  }
}

class _FooterButton extends StatelessWidget {
  const _FooterButton({
    required this.label,
    required this.icon,
    required this.filled,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: filled ? palette.primary : palette.feesChip,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: filled ? palette.onPrimary : palette.feesInk,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: AppTypography.feesLabelMedium.copyWith(
                    color: filled ? palette.onPrimary : palette.feesInk,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

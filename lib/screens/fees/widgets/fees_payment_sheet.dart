import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/floating_toast.dart';
import '../../../services/esewa_sandbox_checkout.dart';
import '../fees_data.dart';

/// Result of checkout: applied voucher discount, selected gateway, and
/// verified eSewa transaction metadata when applicable.
@immutable
class PaymentResult {
  const PaymentResult({
    required this.discount,
    required this.gateway,
    this.transactionUuid,
    this.esewaRefId,
    this.verified = false,
  });

  final int discount;
  final String gateway;
  final String? transactionUuid;
  final String? esewaRefId;
  final bool verified;
}

Future<PaymentResult?> showFeesPaymentSheet({
  required BuildContext context,
  required int selectedTotal,
  required List<FeeInvoice> items,
}) {
  return showModalBottomSheet<PaymentResult>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: StitchColors.scrimModal,
    builder: (sheetContext) => Stack(
      children: [
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: const SizedBox.expand(),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: _PaymentSheet(selectedTotal: selectedTotal, items: items),
        ),
      ],
    ),
  );
}

class _PaymentSheet extends StatefulWidget {
  const _PaymentSheet({required this.selectedTotal, required this.items});

  final int selectedTotal;
  final List<FeeInvoice> items;

  @override
  State<_PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends State<_PaymentSheet> {
  final TextEditingController _coupon = TextEditingController();

  int _discount = 0;
  String _gateway = FeesData.paymentChannels.first;
  String? _couponMessage;
  int _phase = 0;

  @override
  void dispose() {
    _coupon.dispose();
    super.dispose();
  }

  int get _payable => widget.selectedTotal - _discount;

  void _applyCoupon() {
    final code = _coupon.text.trim().toUpperCase();
    if (code == FeesData.earlyBirdCode) {
      setState(() {
        _discount = FeesData.earlyBirdDiscount;
        _couponMessage = 'Voucher EARLYBIRD applied: NPR 725 saved!';
      });
      FloatingToast.show(context, '5% Early Bird Discount applied!');
    } else {
      setState(() {
        _discount = 0;
        _couponMessage = null;
      });
      FloatingToast.show(
        context,
        'Invalid promo code. Try "EARLYBIRD"',
        icon: '!',
      );
    }
  }

  Future<void> _confirm() async {
    if (_phase != 0) return;

    final isEsewa = _gateway.toLowerCase().contains('esewa');
    if (isEsewa) {
      setState(() => _phase = 1);
      try {
        final result = await EsewaSandboxCheckout.pay(
          context: context,
          amount: _payable,
        );
        if (!mounted) return;
        if (result.verified) {
          setState(() => _phase = 2);
          Navigator.of(context).pop(
            PaymentResult(
              discount: _discount,
              gateway: 'eSewa',
              transactionUuid: result.transactionUuid,
              esewaRefId: result.refId,
              verified: true,
            ),
          );
          return;
        }
        FloatingToast.show(context, result.message, icon: '!');
      } catch (e) {
        if (mounted) {
          FloatingToast.show(
            context,
            'eSewa payment could not be started: $e',
            icon: '!',
          );
        }
      } finally {
        if (mounted) setState(() => _phase = 0);
      }
      return;
    }

    setState(() => _phase = 1);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _phase = 2);
    await Future<void>.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;
    Navigator.of(context)
        .pop(PaymentResult(discount: _discount, gateway: _gateway));
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final buttonLabel = switch (_phase) {
      1 => _gateway.toLowerCase().contains('esewa')
          ? 'Connecting to eSewa...'
          : 'Connecting Gateway...',
      2 => 'Authorizing Transaction...',
      _ => 'Confirm & Proceed to Pay',
    };

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: 448,
        maxHeight: MediaQuery.sizeOf(context).height * 0.85,
      ),
      child: Container(
        padding: EdgeInsets.only(
          top: 20,
          left: 20,
          right: 20,
          bottom: 20 + MediaQuery.paddingOf(context).bottom,
        ),
        decoration: BoxDecoration(
          color: palette.feesCard,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
          boxShadow: AppShadows.feesSheet,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: palette.feesHeaderBg,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.payments,
                      size: 18,
                      color: palette.onPrimary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Confirm School Payment',
                          style: AppTypography.feesTitle.copyWith(
                            color: palette.feesInk,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Guras English Medium School',
                          style: AppTypography.feesBodySmall.copyWith(
                            color: palette.feesMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      customBorder: const CircleBorder(),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: palette.feesChip,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close,
                          size: 18,
                          color: palette.feesMuted,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: palette.feesLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'SELECTED ITEMS',
                      style: AppTypography.feesLabelSmall.copyWith(
                        color: palette.feesFaint,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (final item in widget.items) ...[
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.sheetLabel,
                              style: AppTypography.feesBodySmall.copyWith(
                                color: palette.feesMuted,
                              ),
                            ),
                          ),
                          Text(
                            'NPR ${item.amountText}',
                            style: AppTypography.feesBodySmall.copyWith(
                              color: palette.feesInk,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                    Divider(height: 1, color: palette.feesDivider),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Net Payable:',
                            style: AppTypography.feesTitle.copyWith(
                              color: palette.feesPrimaryInk,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            _discount > 0
                                ? 'NPR ${FeesData.format(_payable)} '
                                      '(5% Early Discount applied)'
                                : 'NPR ${FeesData.format(_payable)}',
                            textAlign: TextAlign.right,
                            style: AppTypography.feesTitle.copyWith(
                              color: palette.feesPrimaryInk,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'SCHOLARSHIP / VOUCHER CODE',
                style: AppTypography.feesLabelSmall.copyWith(
                  color: palette.feesFaint,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _coupon,
                      textCapitalization: TextCapitalization.characters,
                      style: AppTypography.feesBodyMedium.copyWith(
                        color: palette.feesInk,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Try: EARLYBIRD',
                        hintStyle: AppTypography.feesBodyMedium.copyWith(
                          color: palette.feesFaint,
                        ),
                        filled: true,
                        fillColor: palette.feesLow,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _applyCoupon,
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: palette.feesSecondaryInk,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Apply',
                          style: AppTypography.feesLabelMedium.copyWith(
                            color: palette.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (_couponMessage != null) ...[
                const SizedBox(height: 4),
                Text(
                  _couponMessage!,
                  style: AppTypography.feesBodySmall.copyWith(
                    color: StitchColors.emerald700,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              Text(
                'SELECT DIGITAL WALLET / BANK',
                style: AppTypography.feesLabelSmall.copyWith(
                  color: palette.feesFaint,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 8),
              Column(
                children: [
                  for (var row = 0; row < 2; row++) ...[
                    if (row > 0) const SizedBox(height: 8),
                    Row(
                      children: [
                        for (var column = 0; column < 2; column++) ...[
                          if (column > 0) const SizedBox(width: 8),
                          Expanded(
                            child: _GatewayOption(
                              label: FeesData.paymentChannels[row * 2 + column],
                              selected:
                                  _gateway ==
                                  FeesData.paymentChannels[row * 2 + column],
                              onTap: () => setState(
                                () => _gateway =
                                    FeesData.paymentChannels[row * 2 + column],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: _confirm,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: palette.feesHeaderBg,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: AppShadows.feesHero,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle,
                          size: 20,
                          color: palette.onPrimary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          buttonLabel,
                          style: AppTypography.feesLabelLarge.copyWith(
                            color: palette.onPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Safe payment through authorized Nepal NRB payment gateways.',
                textAlign: TextAlign.center,
                style: AppTypography.feesLabelSmall.copyWith(
                  color: palette.feesMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GatewayOption extends StatelessWidget {
  const _GatewayOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: palette.feesLow,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: selected ? palette.feesHeaderBg : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: palette.feesHeaderBg, width: 1.5),
                ),
                child: selected
                    ? Center(
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: palette.feesHeaderBg,
                            shape: BoxShape.circle,
                          ),
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: AppTypography.feesLabelMedium.copyWith(
                    color: palette.feesInk,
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

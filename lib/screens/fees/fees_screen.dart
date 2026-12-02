import 'package:flutter/material.dart';


import '../../core/theme/theme_controller.dart';
import '../../core/widgets/floating_toast.dart';
import 'fees_data.dart';
import '../shell/app_bottom_nav.dart';
import 'widgets/fees_dues_view.dart';
import 'widgets/fees_header.dart';
import 'widgets/fees_hero.dart';
import 'widgets/fees_paid_view.dart';
import 'widgets/fees_payment_sheet.dart';
import 'widgets/fees_receipt_dialog.dart';
import 'widgets/fees_student_card.dart';
import 'widgets/fees_structure_view.dart';
import 'widgets/fees_tabs.dart';

/// Native Flutter re-engineering of the Fee And Accounts Stitch reference:
/// one fixed header, one scrollable body with three switchable views and one
/// translucent bottom bar. The payment simulation only mutates a paid total;
/// the theme controller may recolour the screen but never its geometry.
class FeesScreen extends StatefulWidget {
  const FeesScreen({
    super.key,
    this.onBack,
    required this.onHomeTap,
    required this.onCalendarTap,
    required this.onMoreTap,
  });

  final VoidCallback? onBack;
  final VoidCallback onHomeTap;
  final VoidCallback onCalendarTap;
  final VoidCallback onMoreTap;

  @override
  State<FeesScreen> createState() => _FeesScreenState();
}

class _FeesScreenState extends State<FeesScreen> {
  String _tab = FeesData.tabStructure;
  int _paid = FeesData.initialPaid;
  final Set<String> _selectedIds = {
    for (final invoice in FeesData.invoices) invoice.id,
  };

  @override
  void dispose() {
    FloatingToast.dismiss();
    super.dispose();
  }

  int get _remaining =>
      (FeesData.totalAnnual - _paid).clamp(0, FeesData.totalAnnual).toInt();

  double get _clearance => _paid / FeesData.totalAnnual * 100;

  List<FeeInvoice> get _selectedInvoices => FeesData.invoices
      .where((invoice) => _selectedIds.contains(invoice.id))
      .toList(growable: false);

  int get _selectedTotal =>
      _selectedInvoices.fold(0, (sum, invoice) => sum + invoice.amount);

  void _toggleInvoice(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _toggleAllInvoices() {
    setState(() {
      if (_selectedIds.length == FeesData.invoices.length) {
        _selectedIds.clear();
      } else {
        _selectedIds.addAll(FeesData.invoices.map((invoice) => invoice.id));
      }
    });
  }

  Future<void> _openPaymentSheet() async {
    if (_selectedTotal == 0) {
      FloatingToast.show(
        context,
        'Please select at least one fee invoice to pay.',
        icon: '!',
      );
      return;
    }

    final result = await showFeesPaymentSheet(
      context: context,
      selectedTotal: _selectedTotal,
      items: _selectedInvoices,
    );
    if (result == null || !mounted) return;

    setState(() {
      _paid = (_paid + _selectedTotal).clamp(0, FeesData.totalAnnual).toInt();
      _tab = FeesData.tabPaid;
    });
    final isEsewaVerified = result.gateway.toLowerCase().contains('esewa') && result.verified;
    final ref = result.esewaRefId ?? result.transactionUuid;
    FloatingToast.show(
      context,
      isEsewaVerified
          ? 'eSewa payment verified${ref != null ? ' (Ref: $ref)' : ''}. Receipt #GEM-TX-99014 generated.'
          : 'Payment successful! Receipt #GEM-TX-99014 generated.',
    );
  }

  void _openReceipt([ReceiptDetails? details]) {
    showFeesReceiptDialog(
      context: context,
      details: details ?? const ReceiptDetails(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);

    return Scaffold(
      backgroundColor: palette.feesCanvas,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FeesHeader(
            onBack: widget.onBack,
            onReceiptTap: () => _openReceipt(),
            onNotificationsTap: () => FloatingToast.show(
              context,
              'You have 2 unread school announcements',
              bottom: true,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 112),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const FeesStudentCard(),
                  const SizedBox(height: 16),
                  FeesHero(
                    paid: _paid,
                    remaining: _remaining,
                    clearance: _clearance,
                    selectedTotal: _selectedTotal,
                    onPay: _openPaymentSheet,
                    onDownloadStatement: () => _openReceipt(),
                  ),
                  const SizedBox(height: 16),
                  FeesTabs(
                    active: _tab,
                    onChanged: (tab) => setState(() => _tab = tab),
                  ),
                  const SizedBox(height: 16),
                  if (_tab == FeesData.tabDues)
                    FeesDuesView(
                      selectedIds: _selectedIds,
                      selectedTotal: _selectedTotal,
                      onToggle: _toggleInvoice,
                      onToggleAll: _toggleAllInvoices,
                    )
                  else if (_tab == FeesData.tabPaid)
                    FeesPaidView(
                      onViewReceipt: (receipt) => _openReceipt(
                        const ReceiptDetails().fromReceipt(receipt),
                      ),
                    )
                  else
                    FeesStructureView(
                      clearance: _clearance,
                      onContact: () => FloatingToast.show(
                        context,
                        'Calling School Accounts Desk (+977-1-4491023)...',
                        bottom: true,
                      ),
                    ),
                ],
              ),
            ),
          ),
          const AppBottomNav(),
        ],
      ),
    );
  }
}

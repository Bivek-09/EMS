import 'package:flutter/material.dart';

import '../../core/widgets/floating_toast.dart';
import '../fees/fees_data.dart';
import '../fees/widgets/fees_dues_view.dart';
import '../fees/widgets/fees_hero.dart';
import '../fees/widgets/fees_paid_view.dart';
import '../fees/widgets/fees_payment_sheet.dart';
import '../fees/widgets/fees_receipt_dialog.dart';
import '../fees/widgets/fees_student_card.dart';
import '../fees/widgets/fees_structure_view.dart';
import '../fees/widgets/fees_tabs.dart';

/// Accounts tab — shows Fee Invoices & Dues directly as the main content.
class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key, this.onFeeInvoices});

  /// Kept for backward compatibility; fee content is shown directly.
  final VoidCallback? onFeeInvoices;

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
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
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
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
    );
  }
}

import 'package:flutter/material.dart';

/// Static reference data behind the Fee And Accounts screen. Every figure in
/// the Stitch markup lives here so the widgets stay declarative and the payment
/// simulation only has to update a single [paid] total in the screen state.
@immutable
abstract final class FeesData {
  static const String tabDues = 'dues';
  static const String tabPaid = 'paid';
  static const String tabStructure = 'structure';

  static const String session = '2082–83 BS';
  static const String studentId = 'GEM-2079-094';
  static const String studentName = 'Bivek Don';
  static const String className = 'Class 10';
  static const String section = 'Section A';
  static const String rollNo = '14';

  static const int totalAnnual = 128000;
  static const int initialPaid = 113500;
  static const int initialOutstanding = 14500;
  static const double initialClearance = 88.7;
  static const int earlyBirdDiscount = 725;
  static const String earlyBirdCode = 'EARLYBIRD';

  static const List<FeeInvoice> invoices = [
    FeeInvoice(
      id: 'fee-1',
      title: '2nd Term Tuition & Exams',
      sheetLabel: 'Tuition & Examination',
      amount: 9500,
      amountText: '9,500',
      badge: 'Urgent',
      badgeTone: FeeBadgeTone.urgent,
      meta: 'Due Date: Nov 15, 2026 (Kartik 29, 2082)',
      breakdown: [
        ('Monthly Tuition (2 Mo.)', 'NPR 6,500'),
        ('Terminal Examination Fee', 'NPR 2,000'),
        ('Computer & Science Lab', 'NPR 1,000'),
      ],
    ),
    FeeInvoice(
      id: 'fee-2',
      title: 'Transportation • Route 1',
      sheetLabel: 'Transportation (Kartik)',
      amount: 3500,
      amountText: '3,500',
      badge: 'Regular',
      badgeTone: FeeBadgeTone.neutral,
      meta: 'Kartik Month (Lakeside - School Service)',
    ),
    FeeInvoice(
      id: 'fee-3',
      title: 'Annual Library & Club Fund',
      sheetLabel: 'Library & Club Fund',
      amount: 1500,
      amountText: '1,500',
      badge: 'Annual',
      badgeTone: FeeBadgeTone.neutral,
      meta: 'Quarterly reading subscription & Robotics lab',
    ),
  ];

  static const List<PaidReceipt> receipts = [
    PaidReceipt(
      transaction: 'GEM-TX-88219',
      title: '1st Term Tuition & Exams',
      amount: 'NPR 38,000',
      date: 'Ashwin 10, 2082',
      channel: 'eSewa Online Wallet',
      meta: 'Paid on Ashwin 10, 2082 • via eSewa',
    ),
    PaidReceipt(
      transaction: 'GEM-TX-79401',
      title: 'Transportation (Bhadra & Ashwin)',
      amount: 'NPR 7,000',
      date: 'Bhadra 28, 2082',
      channel: 'Khalti Wallet',
      meta: 'Paid on Bhadra 28, 2082 • via Khalti',
    ),
    PaidReceipt(
      transaction: 'GEM-TX-10294',
      title: 'Annual Admission & Facilities',
      amount: 'NPR 45,000',
      date: 'Baishakh 15, 2082',
      channel: 'ConnectIPS / Nabil Bank',
      meta: 'Paid on Baishakh 15, 2082 • Bank Transfer',
    ),
  ];

  static const List<TermProgress> terms = [
    TermProgress(
      name: '1st Term (Baishakh–Ashoj)',
      ratio: 'NPR 60k / 60k',
      percent: '100%',
      paidFraction: 1,
      dueFraction: 0,
      paidLabel: 'Paid:',
      paidValue: 'NPR 60,000',
      closingLabel: 'All Settled',
      status: FeeTermStatus.cleared,
    ),
    TermProgress(
      name: '2nd Term (Kartik–Poush)',
      ratio: 'NPR 25.5k / 40k',
      percent: '63.8%',
      paidFraction: 0.638,
      dueFraction: 0.362,
      paidLabel: 'Paid:',
      paidValue: 'NPR 25,500',
      closingLabel: 'Due: NPR 14,500',
      status: FeeTermStatus.current,
    ),
    TermProgress(
      name: '3rd Term & SEE (Magh–Chaitra)',
      ratio: 'NPR 0 / 28k',
      percent: '0%',
      paidFraction: 0,
      dueFraction: 0,
      paidLabel: 'Fee Total:',
      paidValue: 'NPR 28,000',
      closingLabel: 'Opens Magh 2082',
      status: FeeTermStatus.upcoming,
    ),
  ];

  static const List<TermSummary> termSummaries = [
    TermSummary(
      name: '1st Term (Baishakh – Ashoj)',
      detail: 'Tuition, Exams, Lab, Bus Fee',
      badge: 'Fully Paid',
      status: FeeTermStatus.cleared,
      clearingLabel: 'Paid Amount:',
      clearingValue: 'NPR 60,000',
      closingLabel: 'Remaining: NPR 0',
    ),
    TermSummary(
      name: '2nd Term (Kartik – Poush)',
      detail: 'Tuition, Exam & Routine Services',
      badge: 'Due Now',
      status: FeeTermStatus.current,
      clearingLabel: 'Cleared:',
      clearingValue: 'NPR 25,500',
      closingLabel: 'Remaining: NPR 14,500',
    ),
    TermSummary(
      name: '3rd Term & SEE Preparation',
      detail: 'Magh – Chaitra billing',
      badge: 'Upcoming',
      status: FeeTermStatus.upcoming,
      clearingLabel: 'Fee Scheduled:',
      clearingValue: 'NPR 28,000',
      closingLabel: 'Opens Magh 2082',
    ),
  ];

  static const List<(String label, String value)> matrix = [
    ('Monthly Tuition (General)', 'NPR 3,250 / mo'),
    ('Science & ICT Laboratory', 'NPR 500 / mo'),
    ('Term Examination (3 Terms)', 'NPR 2,000 / term'),
    ('School Bus Pass (Route 1)', 'NPR 3,500 / mo'),
    ('SEE Special Coaching Camp', 'NPR 4,000 (One-time)'),
  ];

  static const List<PaymentGateway> gateways = [
    PaymentGateway(initials: 'eS', label: 'eSewa', color: Color(0xFF059669)),
    PaymentGateway(initials: 'Kh', label: 'Khalti', color: Color(0xFF7E22CE)),
    PaymentGateway(
      initials: 'IPS',
      label: 'ConnectIPS',
      color: Color(0xFF1D4ED8),
    ),
    PaymentGateway(initials: 'FP', label: 'Fonepay', color: Color(0xFFDC2626)),
  ];

  static const List<String> paymentChannels = [
    'eSewa Wallet',
    'Khalti Pay',
    'ConnectIPS',
    'FonePay QR',
  ];

  /// Formats a rupee amount with Indian digit grouping, matching the reference
  /// `toLocaleString('en-IN')` output (e.g. 128000 -> "1,28,000").
  static String format(int value) {
    final digits = value.toString();
    if (digits.length <= 3) return digits;
    final lastThree = digits.substring(digits.length - 3);
    final leading = digits.substring(0, digits.length - 3);
    final buffer = StringBuffer();
    for (var i = 0; i < leading.length; i++) {
      if (i > 0 && (leading.length - i).isEven) buffer.write(',');
      buffer.write(leading[i]);
    }
    return '$buffer,$lastThree';
  }

  static String npr(int value) => 'NPR ${format(value)}';
}

enum FeeBadgeTone { urgent, neutral }

enum FeeTermStatus { cleared, current, upcoming }

@immutable
class FeeInvoice {
  const FeeInvoice({
    required this.id,
    required this.title,
    required this.sheetLabel,
    required this.amount,
    required this.amountText,
    required this.badge,
    required this.badgeTone,
    required this.meta,
    this.breakdown = const [],
  });

  final String id;
  final String title;
  final String sheetLabel;
  final int amount;
  final String amountText;
  final String badge;
  final FeeBadgeTone badgeTone;
  final String meta;
  final List<(String label, String value)> breakdown;
}

@immutable
class PaidReceipt {
  const PaidReceipt({
    required this.transaction,
    required this.title,
    required this.amount,
    required this.date,
    required this.channel,
    required this.meta,
  });

  final String transaction;
  final String title;
  final String amount;
  final String date;
  final String channel;
  final String meta;
}

@immutable
class TermProgress {
  const TermProgress({
    required this.name,
    required this.ratio,
    required this.percent,
    required this.paidFraction,
    required this.dueFraction,
    required this.paidLabel,
    required this.paidValue,
    required this.closingLabel,
    required this.status,
  });

  final String name;
  final String ratio;
  final String percent;
  final double paidFraction;
  final double dueFraction;
  final String paidLabel;
  final String paidValue;
  final String closingLabel;
  final FeeTermStatus status;
}

@immutable
class TermSummary {
  const TermSummary({
    required this.name,
    required this.detail,
    required this.badge,
    required this.status,
    required this.clearingLabel,
    required this.clearingValue,
    required this.closingLabel,
  });

  final String name;
  final String detail;
  final String badge;
  final FeeTermStatus status;
  final String clearingLabel;
  final String clearingValue;
  final String closingLabel;
}

@immutable
class PaymentGateway {
  const PaymentGateway({
    required this.initials,
    required this.label,
    required this.color,
  });

  final String initials;
  final String label;
  final Color color;
}

/// Values written into the printable receipt when a payment history row is
/// opened. The statement button uses the default clearance certificate.
@immutable
class ReceiptDetails {
  const ReceiptDetails({
    this.number = 'REC-2082-KRT-0982',
    this.date = '2082 Kartik 28 BS (Nov 14, 2026)',
    this.title = '2nd Term Tuition (Inst. 1)',
    this.channel = 'eSewa Pay • Ref: #ESW-992384',
    this.amount = 'NPR 1,13,500',
  });

  final String number;
  final String date;
  final String title;
  final String channel;
  final String amount;

  ReceiptDetails fromReceipt(PaidReceipt receipt) {
    return ReceiptDetails(
      number: receipt.transaction,
      date: receipt.date,
      title: receipt.title,
      channel: receipt.channel,
      amount: receipt.amount,
    );
  }
}

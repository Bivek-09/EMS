import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/design_system.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../services/esewa_payment_service.dart';

enum EsewaFlowStatus { verified, pending, failed, canceled }

class EsewaPaymentFlowResult {
  const EsewaPaymentFlowResult({
    required this.status,
    required this.transactionUuid,
    required this.amount,
    required this.message,
    this.refId,
  });

  final EsewaFlowStatus status;
  final String transactionUuid;
  final String amount;
  final String message;
  final String? refId;

  bool get isVerified => status == EsewaFlowStatus.verified;
}

class EsewaPaymentScreen extends StatefulWidget {
  const EsewaPaymentScreen({
    super.key,
    required this.initiation,
    required this.service,
  });

  final EsewaInitiation initiation;
  final EsewaPaymentService service;

  static Future<EsewaPaymentFlowResult?> open(
    BuildContext context, {
    required EsewaInitiation initiation,
    required EsewaPaymentService service,
  }) {
    return Navigator.of(context).push<EsewaPaymentFlowResult>(
      MaterialPageRoute(
        builder: (_) => EsewaPaymentScreen(initiation: initiation, service: service),
      ),
    );
  }

  @override
  State<EsewaPaymentScreen> createState() => _EsewaPaymentScreenState();
}

class _EsewaPaymentScreenState extends State<EsewaPaymentScreen> {
  late final WebViewController _controller;
  late final Uri? _successCallback;
  late final Uri? _failureCallback;
  bool _loadingPage = true;
  bool _verifying = false;
  String? _error;
  EsewaVerificationResult? _verification;

  @override
  void initState() {
    super.initState();
    // ePay V2 only accepts http(s) callback URLs. The backend sends these and
    // we intercept them here; the older custom-scheme form is still accepted.
    _successCallback = Uri.tryParse(widget.initiation.fields['success_url'] ?? '');
    _failureCallback = Uri.tryParse(widget.initiation.fields['failure_url'] ?? '');
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => _loadingPage = true),
          onPageFinished: (_) => setState(() => _loadingPage = false),
          onWebResourceError: (error) {
            if (_verifying || _verification != null) return;
            setState(() => _error = 'Unable to load eSewa checkout: ${error.description}');
          },
          onHttpError: (error) {
            if (_verifying || _verification != null) return;
            final status = error.response?.statusCode;
            if (status != null && status >= 400) {
              setState(() => _error = 'eSewa checkout returned HTTP $status. Please try again.');
            }
          },
          onNavigationRequest: (request) {
            final uri = Uri.tryParse(request.url);
            if (uri == null || !request.isMainFrame) {
              return NavigationDecision.navigate;
            }
            if (_isCallback(uri, _successCallback) ||
                _isCallback(uri, _failureCallback) ||
                (uri.scheme == 'gurasems' && uri.host == 'payment')) {
              _handleCallback(uri);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      );
    _loadCheckout();
  }

  bool _isCallback(Uri uri, Uri? expected) {
    if (expected == null || expected.scheme.isEmpty) return false;
    return uri.scheme == expected.scheme &&
        uri.host == expected.host &&
        uri.port == expected.port &&
        uri.path == expected.path;
  }

  Future<void> _loadCheckout() async {
    final fields = widget.initiation.fields;
    final html = _buildAutoPostHtml(widget.initiation.paymentUrl, fields);
    await _controller.loadHtmlString(html);
  }

  String _buildAutoPostHtml(String action, Map<String, String> fields) {
    final inputs = fields.entries.map((e) {
      final name = const HtmlEscape(HtmlEscapeMode.attribute).convert(e.key);
      final value = const HtmlEscape(HtmlEscapeMode.attribute).convert(e.value);
      return '<input type="hidden" name="$name" value="$value" />';
    }).join();
    final safeAction = const HtmlEscape(HtmlEscapeMode.attribute).convert(action);
    return '''<!doctype html><html><head><meta name="viewport" content="width=device-width,initial-scale=1"/>
<style>body{font-family:sans-serif;padding:24px;background:#f3f7f2;color:#1f2937} .card{max-width:420px;margin:40px auto;background:#fff;border:1px solid #dce8d8;border-radius:12px;padding:20px}</style>
</head><body><div class="card"><h3>Redirecting to eSewa...</h3><p>Please wait while Guras EMS opens the official eSewa sandbox checkout.</p></div>
<form id="esewaForm" method="POST" action="$safeAction">$inputs</form>
<script>document.getElementById('esewaForm').submit();</script></body></html>''';
  }

  Future<void> _handleCallback(Uri uri) async {
    if (_verifying) return;
    final isSuccessPath = uri.pathSegments.contains('success');
    final isFailurePath = uri.pathSegments.contains('failure');

    // ePay V2 returns a base64-encoded JSON "data" parameter on success.
    Map<String, dynamic>? responseData;
    final encoded = uri.queryParameters['data'];
    if (encoded != null && encoded.isNotEmpty) {
      try {
        final decoded = jsonDecode(utf8.decode(base64.decode(encoded)));
        if (decoded is Map<String, dynamic>) responseData = decoded;
      } catch (_) {
        // Fall back to the initiated transaction below.
      }
    }

    final txFromCallback = responseData?['transaction_uuid']?.toString() ??
        uri.queryParameters['transaction_uuid'];
    final totalFromCallback = responseData?['total_amount']?.toString() ??
        uri.queryParameters['total_amount'];

    final transactionUuid = (txFromCallback != null && txFromCallback.isNotEmpty)
        ? txFromCallback
        : widget.initiation.transactionUuid;
    final amount = (totalFromCallback != null && totalFromCallback.isNotEmpty)
        ? totalFromCallback
        : widget.initiation.amount;

    if (isFailurePath) {
      // Even on failure callback, verify with backend for authoritative status when possible.
      await _verify(transactionUuid: transactionUuid, amount: amount, fallbackCanceled: true);
      return;
    }
    if (isSuccessPath) {
      await _verify(transactionUuid: transactionUuid, amount: amount, fallbackCanceled: false);
      return;
    }
  }

  Future<void> _verify({
    required String transactionUuid,
    required String amount,
    required bool fallbackCanceled,
  }) async {
    setState(() {
      _verifying = true;
      _error = null;
    });
    try {
      final result = await widget.service.verify(transactionUuid: transactionUuid, totalAmount: amount);
      if (!mounted) return;
      setState(() => _verification = result);
    } catch (e) {
      if (!mounted) return;
      if (fallbackCanceled) {
        setState(() {
          _verification = EsewaVerificationResult(
            verified: false,
            status: 'CANCELED',
            transactionUuid: transactionUuid,
            amount: amount,
            message: 'Payment was canceled or could not be confirmed. $e',
          );
        });
      } else {
        setState(() => _error = e.toString());
      }
    } finally {
      if (mounted) setState(() => _verifying = false);
    }
  }

  EsewaPaymentFlowResult _toFlowResult(EsewaVerificationResult v) {
    final status = switch (v.status.toUpperCase()) {
      'COMPLETE' => EsewaFlowStatus.verified,
      'PENDING' => EsewaFlowStatus.pending,
      'CANCELED' || 'NOT_FOUND' || 'FAILED' => v.status.toUpperCase() == 'CANCELED' ? EsewaFlowStatus.canceled : EsewaFlowStatus.failed,
      _ => EsewaFlowStatus.failed,
    };
    return EsewaPaymentFlowResult(
      status: status,
      transactionUuid: v.transactionUuid,
      amount: v.amount,
      message: v.message,
      refId: v.refId,
    );
  }

  void _closeWithResult(EsewaVerificationResult v) {
    Navigator.of(context).pop(_toFlowResult(v));
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final v = _verification;
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF60BB46),
        foregroundColor: Colors.white,
        title: const Text('eSewa Secure Payment', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            if (v != null) {
              _closeWithResult(v);
              return;
            }
            Navigator.of(context).pop(EsewaPaymentFlowResult(
              status: EsewaFlowStatus.canceled,
              transactionUuid: widget.initiation.transactionUuid,
              amount: widget.initiation.amount,
              message: 'Payment was canceled before verification completed.',
            ));
          },
        ),
      ),
      body: SafeArea(
        child: v != null ? _ResultView(result: v, onDone: () => _closeWithResult(v), onRetryStatus: () => _verify(transactionUuid: v.transactionUuid, amount: v.amount, fallbackCanceled: false))
            : Column(
                children: [
                  if (_loadingPage || _verifying) const LinearProgressIndicator(minHeight: 2),
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: _MessageCard(
                        title: 'Verification / Connection Issue',
                        message: _error!,
                        color: const Color(0xFFB91C1C),
                        icon: Icons.error_outline,
                        actionLabel: 'Retry Verification',
                        onAction: () => _verify(transactionUuid: widget.initiation.transactionUuid, amount: widget.initiation.amount, fallbackCanceled: false),
                      ),
                    ),
                  Expanded(
                    child: _error != null
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Text(
                                'The official eSewa page could not be completed. You can retry verification if the payment may have gone through.',
                                textAlign: TextAlign.center,
                                style: AppTypography.bodyMedium.copyWith(color: palette.textMuted),
                              ),
                            ),
                          )
                        : WebViewWidget(controller: _controller),
                  ),
                ],
              ),
      ),
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({required this.result, required this.onDone, required this.onRetryStatus});
  final EsewaVerificationResult result;
  final VoidCallback onDone;
  final VoidCallback onRetryStatus;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final status = result.status.toUpperCase();
    final isSuccess = status == 'COMPLETE';
    final isPending = status == 'PENDING';
    final color = isSuccess ? const Color(0xFF15803D) : isPending ? const Color(0xFFB45309) : const Color(0xFFB91C1C);
    final icon = isSuccess ? Icons.verified_rounded : isPending ? Icons.hourglass_top_rounded : Icons.cancel_outlined;
    final title = isSuccess ? 'Payment Successful' : isPending ? 'Payment Pending' : (status == 'CANCELED' ? 'Payment Cancelled' : 'Payment Failed');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFDCE8D8)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(icon, color: color, size: 52),
                const SizedBox(height: 12),
                Text(title, textAlign: TextAlign.center, style: AppTypography.titleMedium.copyWith(color: palette.textStrong, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text('Guras EMS', textAlign: TextAlign.center, style: AppTypography.bodyMedium.copyWith(color: palette.textMuted, fontWeight: FontWeight.w600)),
                const SizedBox(height: 16),
                _row('Amount', 'NPR ${result.amount}', palette),
                _row('Transaction UUID', result.transactionUuid, palette),
                _row('eSewa Ref', result.refId ?? '—', palette),
                _row('Date', DateTime.now().toLocal().toString().split('.').first, palette),
                _row('Status', isSuccess ? 'Verified by eSewa' : status, palette, valueColor: color),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(10)),
                  child: Text(result.message, style: AppTypography.bodySmall.copyWith(color: palette.textStrong, height: 1.4)),
                ),
                const SizedBox(height: 16),
                if (isPending)
                  OutlinedButton(onPressed: onRetryStatus, child: const Text('Check Status Again')),
                if (isPending) const SizedBox(height: 8),
                FilledButton(
                  onPressed: onDone,
                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF60BB46), foregroundColor: Colors.white),
                  child: Text(isSuccess ? 'Done' : 'Back to Accounts'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value, AppPalette palette, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(width: 130, child: Text(label, style: AppTypography.bodySmall.copyWith(color: palette.textMuted, fontWeight: FontWeight.w600))),
        Expanded(child: Text(value, textAlign: TextAlign.right, style: AppTypography.bodySmall.copyWith(color: valueColor ?? palette.textStrong, fontWeight: FontWeight.w700))),
      ]),
    );
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({required this.title, required this.message, required this.color, required this.icon, this.actionLabel, this.onAction});
  final String title;
  final String message;
  final Color color;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12), border: Border.all(color: color.withValues(alpha: 0.2))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Icon(icon, color: color), const SizedBox(width: 8), Expanded(child: Text(title, style: AppTypography.bodyMedium.copyWith(color: palette.textStrong, fontWeight: FontWeight.w700)))]),
        const SizedBox(height: 8),
        Text(message, style: AppTypography.bodySmall.copyWith(color: palette.textStrong)),
        if (actionLabel != null && onAction != null) ...[
          const SizedBox(height: 8),
          OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
        ],
      ]),
    );
  }
}

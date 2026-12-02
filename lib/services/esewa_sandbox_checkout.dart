import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:esewa_flutter/esewa_flutter.dart';
import 'package:flutter/widgets.dart';

/// Frontend-only eSewa ePay V2 sandbox checkout.
///
/// This helper is intentionally sandbox-only. The key below is the public UAT
/// secret published in eSewa's developer documentation, not a production
/// merchant secret. The package signs the request in Dart, so this path must
/// never be used with live credentials.
class EsewaSandboxCheckout {
  const EsewaSandboxCheckout._();

  static const String productCode = 'EPAYTEST';
  static const String sandboxSecretKey = '8gBm/:&EnhH.1/q';

  // eSewa-hosted developer callback pages. No app-owned backend or redirect
  // endpoint is required; the package intercepts these navigations before
  // loading the page.
  static const String successUrl = 'https://developer.esewa.com.np/success';
  static const String failureUrl = 'https://developer.esewa.com.np/failure';

  /// Starts the sandbox checkout and returns only a verified result.
  ///
  /// Closing the WebView, navigating back, or receiving an empty callback is
  /// always treated as a failure/cancellation, never as a successful payment.
  static Future<EsewaSandboxResult> pay({
    required BuildContext context,
    required int amount,
  }) async {
    final transactionUuid = _uuidV4();

    late final EsewaPaymentResult result;
    try {
      result = await Esewa.i.init(
        context: context,
        eSewaConfig: ESewaConfig.dev(
          amount: amount.toDouble(),
          productCode: productCode,
          transactionUuid: transactionUuid,
          successUrl: successUrl,
          failureUrl: failureUrl,
          secretKey: sandboxSecretKey,
        ),
      );
    } catch (_) {
      // The package can complete with null when the user closes its page.
      return EsewaSandboxResult.failure(
        message: 'eSewa payment was canceled or could not be opened.',
        transactionUuid: transactionUuid,
        amount: amount,
      );
    }

    if (result.hasError) {
      return EsewaSandboxResult.failure(
        message: result.error ?? 'eSewa payment was canceled.',
        transactionUuid: transactionUuid,
        amount: amount,
      );
    }

    final encoded = result.data?.data;
    if (encoded == null || encoded.trim().isEmpty) {
      return EsewaSandboxResult.failure(
        message: 'eSewa did not return a payment response. The payment was '
            'not confirmed.',
        transactionUuid: transactionUuid,
        amount: amount,
      );
    }

    return verifyEncodedResponse(
      encoded: encoded,
      transactionUuid: transactionUuid,
      amount: amount,
    );
  }

  /// Decodes, verifies, and interprets the Base64 `data` callback payload.
  ///
  /// Kept separate from [pay] so callback validation can be unit-tested
  /// without launching a WebView or claiming a real transaction occurred.
  static EsewaSandboxResult verifyEncodedResponse({
    required String encoded,
    required String transactionUuid,
    required int amount,
  }) {
    try {
      final decoded = jsonDecode(utf8.decode(base64.decode(_normalize(encoded))));
      if (decoded is! Map<String, dynamic>) {
        return EsewaSandboxResult.failure(
          message: 'eSewa returned an invalid payment response.',
          transactionUuid: transactionUuid,
          amount: amount,
        );
      }

      final status = decoded['status']?.toString().toUpperCase() ?? '';
      final responseUuid = decoded['transaction_uuid']?.toString() ?? '';
      final responseAmount = decoded['total_amount']?.toString() ?? '';
      final responseProduct = decoded['product_code']?.toString() ?? '';
      final signature = decoded['signature']?.toString() ?? '';
      final signedFieldNames = decoded['signed_field_names']?.toString() ?? '';

      if (!_responseSignatureMatches(decoded, signedFieldNames, signature)) {
        return EsewaSandboxResult.failure(
          message: 'eSewa response signature did not verify. The payment was '
              'not confirmed.',
          status: status,
          transactionUuid:
              responseUuid.isEmpty ? transactionUuid : responseUuid,
          amount: amount,
        );
      }
      if (responseUuid != transactionUuid) {
        return EsewaSandboxResult.failure(
          message: 'eSewa transaction UUID did not match the initiated '
              'payment.',
          status: status,
          transactionUuid: responseUuid,
          amount: amount,
        );
      }
      if (!_amountMatches(responseAmount, amount)) {
        return EsewaSandboxResult.failure(
          message: 'eSewa amount did not match the selected invoices.',
          status: status,
          transactionUuid: responseUuid,
          amount: amount,
        );
      }
      if (responseProduct != productCode) {
        return EsewaSandboxResult.failure(
          message: 'eSewa product code did not match the sandbox merchant.',
          status: status,
          transactionUuid: responseUuid,
          amount: amount,
        );
      }
      if (status != 'COMPLETE') {
        return EsewaSandboxResult.failure(
          message: status.isEmpty
              ? 'eSewa did not report a payment status.'
              : 'eSewa reported status: $status. Payment was not confirmed.',
          status: status,
          transactionUuid: responseUuid,
          amount: amount,
        );
      }

      return EsewaSandboxResult(
        verified: true,
        status: status,
        transactionUuid: responseUuid,
        amount: amount,
        refId: decoded['transaction_code']?.toString(),
        message: 'eSewa sandbox payment verified.',
      );
    } catch (_) {
      return EsewaSandboxResult.failure(
        message: 'eSewa payment response could not be decoded.',
        transactionUuid: transactionUuid,
        amount: amount,
      );
    }
  }

  static String _normalize(String encoded) {
    var value = encoded.trim().replaceAll(' ', '+');
    final remainder = value.length % 4;
    if (remainder == 2) {
      value = '$value==';
    } else if (remainder == 3) {
      value = '$value=';
    }
    return value;
  }

  static bool _responseSignatureMatches(
    Map<String, dynamic> fields,
    String signedFieldNames,
    String signature,
  ) {
    if (signedFieldNames.isEmpty || signature.isEmpty) return false;
    final signedData = signedFieldNames.split(',').map((name) {
      return '$name=${fields[name]}';
    }).join(',');
    final expected = base64.encode(
      Hmac(sha256, utf8.encode(sandboxSecretKey))
          .convert(utf8.encode(signedData))
          .bytes,
    );
    return _constantTimeEquals(expected, signature);
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var difference = 0;
    for (var i = 0; i < a.length; i++) {
      difference |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return difference == 0;
  }

  static bool _amountMatches(String value, int expected) {
    final parsed = double.tryParse(value);
    if (parsed == null) return false;
    return (parsed - parsed.round()).abs() < 0.001 &&
        parsed.round() == expected;
  }

  static String _uuidV4() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
        '${hex.substring(12, 16)}-${hex.substring(16, 20)}-'
        '${hex.substring(20)}';
  }
}

@immutable
class EsewaSandboxResult {
  const EsewaSandboxResult({
    required this.verified,
    required this.status,
    required this.transactionUuid,
    required this.amount,
    required this.message,
    this.refId,
  });

  factory EsewaSandboxResult.failure({
    required String message,
    required String transactionUuid,
    required int amount,
    String status = 'FAILED',
  }) {
    return EsewaSandboxResult(
      verified: false,
      status: status,
      transactionUuid: transactionUuid,
      amount: amount,
      message: message,
    );
  }

  final bool verified;
  final String status;
  final String transactionUuid;
  final int amount;
  final String message;
  final String? refId;
}

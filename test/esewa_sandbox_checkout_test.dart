import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emsdonbosco/services/esewa_sandbox_checkout.dart';

const String _uuid = 'sandbox-uuid-0001';
const int _amount = 13775;
const String _signedFieldNames =
    'transaction_code,status,total_amount,transaction_uuid,product_code,signed_field_names';

String _callbackPayload({
  String status = 'COMPLETE',
  String totalAmount = '$_amount.0',
  String transactionUuid = _uuid,
  String productCode = EsewaSandboxCheckout.productCode,
  String transactionCode = '000TEST',
  bool includeSignature = true,
  String signature = '',
}) {
  final fields = <String, dynamic>{
    'transaction_code': transactionCode,
    'status': status,
    'total_amount': totalAmount,
    'transaction_uuid': transactionUuid,
    'product_code': productCode,
    'signed_field_names': _signedFieldNames,
  };

  if (includeSignature) {
    final signedData = _signedFieldNames.split(',').map((name) {
      return '$name=${fields[name]}';
    }).join(',');
    fields['signature'] = signature.isEmpty
        ? base64.encode(
            Hmac(
              sha256,
              utf8.encode(EsewaSandboxCheckout.sandboxSecretKey),
            )
                .convert(utf8.encode(signedData))
                .bytes,
          )
        : signature;
  }

  return base64.encode(utf8.encode(jsonEncode(fields)));
}

EsewaSandboxResult _verify(String payload) {
  return EsewaSandboxCheckout.verifyEncodedResponse(
    encoded: payload,
    transactionUuid: _uuid,
    amount: _amount,
  );
}

void main() {
  group('EsewaSandboxCheckout.verifyEncodedResponse', () {
    test('accepts a signed COMPLETE sandbox callback', () {
      final result = _verify(_callbackPayload());

      expect(result.verified, isTrue);
      expect(result.status, 'COMPLETE');
      expect(result.transactionUuid, _uuid);
      expect(result.amount, _amount);
      expect(result.refId, '000TEST');
    });

    test('rejects a signed but non-complete status', () {
      final result = _verify(_callbackPayload(status: 'PENDING'));

      expect(result.verified, isFalse);
      expect(result.status, 'PENDING');
      expect(result.message, contains('Payment was not confirmed'));
    });

    test('rejects a signed amount mismatch', () {
      final result = _verify(_callbackPayload(totalAmount: '100.0'));

      expect(result.verified, isFalse);
      expect(result.message, contains('amount did not match'));
    });

    test('rejects a signed transaction UUID mismatch', () {
      final result = _verify(_callbackPayload(transactionUuid: 'other-uuid'));

      expect(result.verified, isFalse);
      expect(result.message, contains('UUID did not match'));
    });

    test('rejects a signed product code mismatch', () {
      final result = _verify(_callbackPayload(productCode: 'WRONGCODE'));

      expect(result.verified, isFalse);
      expect(result.message, contains('product code did not match'));
    });

    test('rejects an invalid or missing signature', () {
      final invalid = _verify(_callbackPayload(signature: 'not-a-signature'));
      final missing = _verify(_callbackPayload(includeSignature: false));

      expect(invalid.verified, isFalse);
      expect(invalid.message, contains('signature did not verify'));
      expect(missing.verified, isFalse);
      expect(missing.message, contains('signature did not verify'));
    });

    test('rejects malformed callback data', () {
      final result = _verify('not-base64-json');

      expect(result.verified, isFalse);
      expect(result.message, contains('could not be decoded'));
    });
  });
}

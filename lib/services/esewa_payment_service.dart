import 'dart:async';

import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/config/app_config.dart';

class EsewaInitiation {
  const EsewaInitiation({
    required this.paymentUrl,
    required this.fields,
    required this.transactionUuid,
    required this.amount,
  });

  final String paymentUrl;
  final Map<String, String> fields;
  final String transactionUuid;
  final String amount;

  factory EsewaInitiation.fromJson(Map<String, dynamic> json) {
    final rawFields = (json['fields'] as Map?) ?? const {};
    return EsewaInitiation(
      paymentUrl: json['paymentUrl'] as String? ?? '',
      transactionUuid: json['transactionUuid'] as String? ?? '',
      amount: (json['amount'] ?? '').toString(),
      fields: rawFields.map((k, v) => MapEntry(k.toString(), v.toString())),
    );
  }
}

class EsewaVerificationResult {
  const EsewaVerificationResult({
    required this.verified,
    required this.status,
    required this.transactionUuid,
    required this.amount,
    required this.message,
    this.refId,
  });

  final bool verified;
  final String status;
  final String transactionUuid;
  final String amount;
  final String message;
  final String? refId;

  factory EsewaVerificationResult.fromJson(Map<String, dynamic> json) {
    return EsewaVerificationResult(
      verified: json['verified'] == true,
      status: (json['status'] ?? 'FAILED').toString(),
      transactionUuid: (json['transactionUuid'] ?? '').toString(),
      amount: (json['amount'] ?? '').toString(),
      message: (json['message'] ?? 'Payment verification completed.').toString(),
      refId: json['refId']?.toString(),
    );
  }
}

class EsewaPaymentException implements Exception {
  EsewaPaymentException(this.message);
  final String message;
  @override
  String toString() => message;
}

class EsewaPaymentService {
  EsewaPaymentService({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        _baseUrl = _normalizeBaseUrl(baseUrl ?? AppConfig.esewaBackendBaseUrl);

  static const Duration initiateTimeout = Duration(seconds: 20);
  static const Duration verifyTimeout = Duration(seconds: 25);

  final http.Client _client;
  final String _baseUrl;

  static String _normalizeBaseUrl(String value) {
    final uri = Uri.tryParse(value);
    if (uri == null ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.host.isEmpty) {
      throw EsewaPaymentException(
        'Payment backend URL is invalid ("$value"). Use '
        'http://host:port or https://host.',
      );
    }
    return value.replaceAll(RegExp(r'/+$'), '');
  }

  Uri _uri(String path) => Uri.parse('$_baseUrl$path');

  Future<Map<String, dynamic>> _postJson(
    String path,
    Map<String, dynamic> body,
    Duration timeout,
  ) async {
    late final http.Response response;
    try {
      response = await _client
          .post(
            _uri(path),
            headers: const {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(body),
          )
          .timeout(timeout);
    } on TimeoutException {
      throw EsewaPaymentException(
        'Payment server took too long to respond. ${AppConfig.connectionHint}',
      );
    } on http.ClientException {
      // package:http wraps socket-level failures (connection refused, DNS,
      // Network is unreachable, TLS errors) in ClientException.
      throw EsewaPaymentException(
        'Cannot reach the payment server. ${AppConfig.connectionHint}',
      );
    }

    if (response.statusCode >= 500) {
      throw EsewaPaymentException(
        'Payment server error (HTTP ${response.statusCode}). '
        'Please try again later.',
      );
    }

    final data = _decode(response);
    if (data == null) {
      throw EsewaPaymentException(
        'Payment server returned an invalid response.',
      );
    }
    if (response.statusCode >= 400 || data['ok'] != true) {
      final message = data['message']?.toString().trim();
      throw EsewaPaymentException(
        message != null && message.isNotEmpty
            ? message
            : 'Unable to complete the payment request.',
      );
    }
    return data;
  }

  Future<EsewaInitiation> initiate({
    required int amount,
    required String description,
  }) async {
    final data = await _postJson(
      '/api/payments/esewa/initiate',
      {'amount': amount, 'description': description},
      initiateTimeout,
    );
    return EsewaInitiation.fromJson(data);
  }

  Future<EsewaVerificationResult> verify({
    required String transactionUuid,
    required String totalAmount,
  }) async {
    final data = await _postJson(
      '/api/payments/esewa/verify',
      {
        'transaction_uuid': transactionUuid,
        'total_amount': totalAmount,
      },
      verifyTimeout,
    );
    return EsewaVerificationResult.fromJson(data);
  }

  Map<String, dynamic>? _decode(http.Response response) {
    try {
      final decoded = jsonDecode(response.body);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  void dispose() => _client.close();
}

import crypto from 'node:crypto';
import Database from 'better-sqlite3';
import { env } from '../config/environment.js';
import { signFields } from '../utils/signature.js';
import { ALLOWED_PAYABLE_AMOUNTS } from '../config/fees.js';

const SIGNED_FIELD_NAMES = 'total_amount,transaction_uuid,product_code';

export class PaymentError extends Error {
  constructor(status, message, details = undefined) {
    super(message);
    this.status = status;
    this.details = details;
  }
}

export class EsewaService {
  constructor({ dbPath = env.databasePath, fetchImpl = fetch } = {}) {
    this.db = new Database(dbPath);
    this.db.pragma('journal_mode = WAL');
    this.fetchImpl = fetchImpl;
    this.init();
  }

  init() {
    this.db.exec(`
      CREATE TABLE IF NOT EXISTS payments (
        transaction_uuid TEXT PRIMARY KEY,
        product_code TEXT NOT NULL,
        amount TEXT NOT NULL,
        description TEXT,
        status TEXT NOT NULL,
        ref_id TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        verified_at TEXT,
        raw_status_response TEXT
      );
      CREATE INDEX IF NOT EXISTS idx_payments_status ON payments(status);
    `);
  }

  close() {
    this.db.close();
  }

  normalizeAmount(amount) {
    const n = Number(amount);
    if (!Number.isFinite(n) || n <= 0) {
      throw new PaymentError(400, 'Invalid payment amount.');
    }
    const rounded = Math.round(n * 100) / 100;
    if (Math.abs(rounded - Math.round(rounded)) > 0.0001) {
      throw new PaymentError(400, 'Amount must be a whole rupee value for this integration.');
    }
    return String(Math.round(rounded));
  }

  validateInitiatePayload(payload) {
    const amount = this.normalizeAmount(payload?.amount);
    const numeric = Number(amount);
    if (!ALLOWED_PAYABLE_AMOUNTS.has(numeric)) {
      throw new PaymentError(400, 'Amount is not allowed for the configured fee options.');
    }
    const description = typeof payload?.description === 'string' && payload.description.trim()
      ? payload.description.trim().slice(0, 120)
      : 'Guras EMS Fee Payment';
    return { amount, description };
  }

  createPendingPayment({ amount, description }) {
    const transactionUuid = crypto.randomUUID();
    const now = new Date().toISOString();
    const stmt = this.db.prepare(`
      INSERT INTO payments (transaction_uuid, product_code, amount, description, status, created_at, updated_at)
      VALUES (?, ?, ?, ?, 'PENDING', ?, ?)
    `);
    stmt.run(transactionUuid, env.esewaProductCode, amount, description, now, now);
    return this.getPayment(transactionUuid);
  }

  getPayment(transactionUuid) {
    return this.db.prepare('SELECT * FROM payments WHERE transaction_uuid = ?').get(transactionUuid);
  }

  buildSignedPaymentFields(payment, callbackBaseUrl) {
    // eSewa ePay V2 requires success_url/failure_url to start with http or
    // https; custom app schemes are rejected before the checkout can open.
    // The Flutter WebView intercepts these callback URLs and verifies the
    // payment through this backend, which then deep-links back into the app.
    const base = (callbackBaseUrl || env.esewaCallbackBaseUrl || 'http://localhost:3000').replace(/\/+$/, '');
    const fields = {
      amount: payment.amount,
      tax_amount: '0',
      total_amount: payment.amount,
      transaction_uuid: payment.transaction_uuid,
      product_code: payment.product_code,
      product_service_charge: '0',
      product_delivery_charge: '0',
      success_url: `${base}/api/payments/esewa/callback/success`,
      failure_url: `${base}/api/payments/esewa/callback/failure`,
      signed_field_names: SIGNED_FIELD_NAMES,
    };
    fields.signature = signFields(fields, SIGNED_FIELD_NAMES, env.esewaSecretKey);
    return fields;
  }

  initiate(payload, { callbackBaseUrl } = {}) {
    const { amount, description } = this.validateInitiatePayload(payload);
    const payment = this.createPendingPayment({ amount, description });
    const fields = this.buildSignedPaymentFields(payment, callbackBaseUrl);
    return {
      paymentUrl: env.esewaPaymentUrl,
      fields,
      transactionUuid: payment.transaction_uuid,
      amount: payment.amount,
      status: payment.status,
    };
  }

  mapEsewaStatus(status) {
    const normalized = String(status || '').toUpperCase();
    switch (normalized) {
      case 'COMPLETE':
        return 'COMPLETE';
      case 'PENDING':
        return 'PENDING';
      case 'FULL_REFUND':
        return 'FULL_REFUND';
      case 'PARTIAL_REFUND':
        return 'PARTIAL_REFUND';
      case 'AMBIGUOUS':
        return 'PENDING';
      case 'CANCELED':
      case 'CANCELLED':
        return 'CANCELED';
      case 'NOT_FOUND':
        return 'NOT_FOUND';
      default:
        return 'FAILED';
    }
  }

  updatePaymentStatus(transactionUuid, status, { refId = null, raw = null, verified = false } = {}) {
    const now = new Date().toISOString();
    this.db.prepare(`
      UPDATE payments
      SET status = ?, ref_id = COALESCE(?, ref_id), updated_at = ?, verified_at = CASE WHEN ? THEN ? ELSE verified_at END, raw_status_response = COALESCE(?, raw_status_response)
      WHERE transaction_uuid = ?
    `).run(status, refId, now, verified ? 1 : 0, now, raw ? JSON.stringify(raw) : null, transactionUuid);
    return this.getPayment(transactionUuid);
  }

  async verify({ transactionUuid, totalAmount }) {
    if (!transactionUuid || typeof transactionUuid !== 'string') {
      throw new PaymentError(400, 'transaction_uuid is required.');
    }
    const payment = this.getPayment(transactionUuid);
    if (!payment) {
      throw new PaymentError(404, 'Transaction not found.', { status: 'NOT_FOUND' });
    }

    const amount = this.normalizeAmount(totalAmount ?? payment.amount);
    if (amount !== String(payment.amount)) {
      throw new PaymentError(400, 'Amount does not match the initiated transaction.');
    }

    // Idempotent: if already terminal-success, return stored result.
    if (['COMPLETE', 'FULL_REFUND', 'PARTIAL_REFUND'].includes(payment.status)) {
      return {
        verified: payment.status === 'COMPLETE',
        status: payment.status,
        transactionUuid: payment.transaction_uuid,
        amount: payment.amount,
        refId: payment.ref_id,
        message: 'Transaction already verified.',
      };
    }

    const statusUrl = new URL(env.esewaStatusUrl);
    statusUrl.searchParams.set('product_code', env.esewaProductCode);
    statusUrl.searchParams.set('total_amount', amount);
    statusUrl.searchParams.set('transaction_uuid', transactionUuid);

    let response;
    try {
      response = await this.fetchImpl(statusUrl, { method: 'GET', headers: { Accept: 'application/json' } });
    } catch (error) {
      throw new PaymentError(502, 'Unable to reach eSewa status service.', { cause: String(error) });
    }

    if (!response.ok) {
      throw new PaymentError(502, `eSewa status check failed with HTTP ${response.status}.`);
    }

    const data = await response.json();
    const remoteStatus = this.mapEsewaStatus(data?.status);
    const remoteRefId = data?.ref_id ? String(data.ref_id) : null;
    const remoteAmount = data?.total_amount !== undefined ? this.normalizeAmount(data.total_amount) : amount;
    const remoteUuid = data?.transaction_uuid ? String(data.transaction_uuid) : transactionUuid;
    const remoteProduct = data?.product_code ? String(data.product_code) : env.esewaProductCode;

    if (remoteUuid !== transactionUuid || remoteProduct !== env.esewaProductCode) {
      this.updatePaymentStatus(transactionUuid, 'FAILED', { raw: data, verified: false });
      throw new PaymentError(400, 'eSewa verification response did not match the transaction.');
    }
    if (remoteAmount !== String(payment.amount)) {
      this.updatePaymentStatus(transactionUuid, 'FAILED', { raw: data, verified: false });
      throw new PaymentError(400, 'Verified amount does not match the initiated amount.');
    }

    const verified = remoteStatus === 'COMPLETE';
    const updated = this.updatePaymentStatus(transactionUuid, remoteStatus, {
      refId: remoteRefId,
      raw: data,
      verified,
    });

    return {
      verified,
      status: updated.status,
      transactionUuid: updated.transaction_uuid,
      amount: updated.amount,
      refId: updated.ref_id,
      message: this.statusMessage(updated.status),
    };
  }

  statusMessage(status) {
    switch (status) {
      case 'COMPLETE':
        return 'Payment verified successfully with eSewa.';
      case 'PENDING':
        return 'Payment is pending at eSewa. Please check status again.';
      case 'NOT_FOUND':
        return 'eSewa could not find this transaction.';
      case 'CANCELED':
        return 'Payment was canceled.';
      case 'FULL_REFUND':
        return 'Payment has been fully refunded.';
      case 'PARTIAL_REFUND':
        return 'Payment has been partially refunded.';
      default:
        return 'Payment could not be verified as successful.';
    }
  }
}

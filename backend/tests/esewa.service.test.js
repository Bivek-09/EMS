import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { EsewaService, PaymentError } from '../src/services/esewa.service.js';

function makeService(fetchImpl) {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'guras-esewa-'));
  const dbPath = path.join(dir, 'test.sqlite');
  const service = new EsewaService({ dbPath, fetchImpl });
  return { service, dir };
}

test('initiate creates pending payment and signed fields', () => {
  const { service } = makeService();
  const result = service.initiate({ amount: 9500, description: 'Fees' });
  assert.equal(result.status, 'PENDING');
  assert.equal(result.amount, '9500');
  assert.equal(result.fields.total_amount, '9500');
  assert.equal(result.fields.product_code, 'EPAYTEST');
  assert.equal(result.fields.signed_field_names, 'total_amount,transaction_uuid,product_code');
  assert.ok(result.fields.signature);
  service.close();
});

test('initiate rejects invalid amount', () => {
  const { service } = makeService();
  assert.throws(() => service.initiate({ amount: -1 }), PaymentError);
  assert.throws(() => service.initiate({ amount: 'abc' }), PaymentError);
  service.close();
});

test('verify marks COMPLETE only when eSewa status is COMPLETE', async () => {
  const { service } = makeService(async () => ({
    ok: true,
    json: async () => ({ status: 'COMPLETE', ref_id: '0000ABC', total_amount: '9500', transaction_uuid: service.getPayment(tx).transaction_uuid, product_code: 'EPAYTEST' }),
  }));
  const init = service.initiate({ amount: 9500 });
  const tx = init.transactionUuid;
  service.fetchImpl = async () => ({ ok: true, json: async () => ({ status: 'COMPLETE', ref_id: '0000ABC', total_amount: '9500', transaction_uuid: tx, product_code: 'EPAYTEST' }) });
  const result = await service.verify({ transactionUuid: tx, totalAmount: '9500' });
  assert.equal(result.verified, true);
  assert.equal(result.status, 'COMPLETE');
  assert.equal(result.refId, '0000ABC');
  service.close();
});

test('verify handles pending/canceled/not found', async () => {
  const statuses = ['PENDING', 'CANCELED', 'NOT_FOUND'];
  for (const status of statuses) {
    const { service } = makeService();
    const init = service.initiate({ amount: 1500 });
    service.fetchImpl = async () => ({ ok: true, json: async () => ({ status, total_amount: '1500', transaction_uuid: init.transactionUuid, product_code: 'EPAYTEST' }) });
    const result = await service.verify({ transactionUuid: init.transactionUuid, totalAmount: '1500' });
    assert.equal(result.status, status === 'CANCELED' ? 'CANCELED' : status);
    assert.equal(result.verified, false);
    service.close();
  }
});

test('verify rejects amount mismatch and invalid uuid', async () => {
  const { service } = makeService(async () => ({ ok: true, json: async () => ({}) }));
  await assert.rejects(() => service.verify({ transactionUuid: 'missing', totalAmount: '1500' }), PaymentError);
  const init = service.initiate({ amount: 1500 });
  service.fetchImpl = async () => ({ ok: true, json: async () => ({ status: 'COMPLETE', total_amount: '500', transaction_uuid: init.transactionUuid, product_code: 'EPAYTEST' }) });
  await assert.rejects(() => service.verify({ transactionUuid: init.transactionUuid, totalAmount: '1500' }), PaymentError);
  service.close();
});

test('verification is idempotent for completed transactions', async () => {
  let calls = 0;
  const { service } = makeService(async () => {
    calls += 1;
    return { ok: true, json: async () => ({ status: 'COMPLETE', ref_id: 'R1', total_amount: '1500', transaction_uuid: init.transactionUuid, product_code: 'EPAYTEST' }) };
  });
  const init = service.initiate({ amount: 1500 });
  await service.verify({ transactionUuid: init.transactionUuid, totalAmount: '1500' });
  const again = await service.verify({ transactionUuid: init.transactionUuid, totalAmount: '1500' });
  assert.equal(again.status, 'COMPLETE');
  assert.equal(calls, 1);
  service.close();
});

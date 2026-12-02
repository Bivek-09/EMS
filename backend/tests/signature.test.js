import test from 'node:test';
import assert from 'node:assert/strict';
import { buildSignedFieldString, signFields, verifySignature } from '../src/utils/signature.js';

test('builds signed field string in eSewa order', () => {
  const fields = {
    total_amount: '110',
    transaction_uuid: '241028',
    product_code: 'EPAYTEST',
  };
  const msg = buildSignedFieldString(fields, 'total_amount,transaction_uuid,product_code');
  assert.equal(msg, 'total_amount=110,transaction_uuid=241028,product_code=EPAYTEST');
});

test('generates expected HMAC-SHA256 base64 signature for ePay v2 example', () => {
  const fields = {
    total_amount: '110',
    transaction_uuid: '241028',
    product_code: 'EPAYTEST',
  };
  const signature = signFields(fields, 'total_amount,transaction_uuid,product_code', '8gBm/:&EnhH.1/q');
  assert.equal(signature, 'i94zsd3oXF6ZsSr/kGqT4sSzYQzjj1W/waxjWyRwaME=');
  assert.equal(verifySignature(fields, 'total_amount,transaction_uuid,product_code', '8gBm/:&EnhH.1/q', signature), true);
});

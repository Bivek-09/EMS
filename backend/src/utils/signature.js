import crypto from 'node:crypto';

export function buildSignedFieldString(fields, signedFieldNames) {
  return signedFieldNames
    .split(',')
    .map((name) => `${name}=${fields[name]}`)
    .join(',');
}

export function signFields(fields, signedFieldNames, secretKey) {
  const message = buildSignedFieldString(fields, signedFieldNames);
  return crypto.createHmac('sha256', secretKey).update(message).digest('base64');
}

export function verifySignature(fields, signedFieldNames, secretKey, signature) {
  if (!signature || typeof signature !== 'string') return false;
  const expected = signFields(fields, signedFieldNames, secretKey);
  const a = Buffer.from(expected);
  const b = Buffer.from(signature);
  if (a.length !== b.length) return false;
  return crypto.timingSafeEqual(a, b);
}

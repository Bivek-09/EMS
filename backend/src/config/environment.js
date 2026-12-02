import fs from 'node:fs';
import path from 'node:path';
import dotenv from 'dotenv';

dotenv.config();

function required(name, fallback = undefined) {
  const value = process.env[name] ?? fallback;
  if (value === undefined || value === '') {
    throw new Error(`Missing required environment variable: ${name}`);
  }
  return value;
}

const root = process.cwd();
const databasePath = path.resolve(root, required('DATABASE_PATH', './data/payments.sqlite'));
fs.mkdirSync(path.dirname(databasePath), { recursive: true });

export const env = {
  nodeEnv: process.env.NODE_ENV ?? 'development',
  port: Number(required('PORT', '3000')),
  esewaEnv: required('ESEWA_ENV', 'test'),
  esewaProductCode: required('ESEWA_PRODUCT_CODE', 'EPAYTEST'),
  esewaSecretKey: required('ESEWA_SECRET_KEY'),
  esewaPaymentUrl: required('ESEWA_PAYMENT_URL', 'https://rc-epay.esewa.com.np/api/epay/main/v2/form'),
  esewaStatusUrl: required('ESEWA_STATUS_URL', 'https://rc.esewa.com.np/api/epay/transaction/status/'),
  // Optional public base URL used for eSewa success/failure callbacks. When
  // unset it is derived from the request that initiated the payment, which
  // keeps local emulator/device testing and deployed HTTPS hosts working
  // without a hardcoded IP address.
  esewaCallbackBaseUrl: process.env.ESEWA_CALLBACK_BASE_URL?.replace(/\/+$/, '') || null,
  databasePath,
  allowedOrigins: (process.env.ALLOWED_ORIGINS ?? '*')
    .split(',')
    .map((v) => v.trim())
    .filter(Boolean),
};

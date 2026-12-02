import { PaymentError } from '../services/esewa.service.js';

export function notFound(_req, res) {
  res.status(404).json({ ok: false, message: 'Route not found.' });
}

export function errorHandler(err, _req, res, _next) {
  const isPaymentError = err instanceof PaymentError;
  const clientError = !isPaymentError && err.status >= 400 && err.status < 500;
  const status = isPaymentError || clientError ? err.status : 500;
  const message = isPaymentError
    ? err.message
    : clientError
      ? 'Invalid request payload.'
      : 'Internal server error.';
  if (status >= 500) {
    console.error('[payment-error]', err.message);
  }
  res.status(status).json({
    ok: false,
    message,
    ...(isPaymentError && err.details ? { details: err.details } : {}),
  });
}

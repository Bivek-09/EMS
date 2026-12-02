import { env } from '../config/environment.js';
import { EsewaService, PaymentError } from '../services/esewa.service.js';

const esewaService = new EsewaService();

function callbackBaseUrl(req) {
  return env.esewaCallbackBaseUrl || `${req.protocol}://${req.get('host')}`;
}

export async function initiateEsewaPayment(req, res, next) {
  try {
    const result = esewaService.initiate(req.body ?? {}, {
      callbackBaseUrl: callbackBaseUrl(req),
    });
    res.status(201).json({ ok: true, ...result });
  } catch (error) {
    next(error);
  }
}

// Static hand-off pages for the http(s) callback URLs sent to eSewa. The
// in-app WebView intercepts these URLs and verifies with the backend itself;
// this page is the fallback when the callback opens in another browser.
function serveCallbackPage(res, outcome) {
  const target = `gurasems://payment/esewa/${outcome}`;
  res.type('html').send(`<!doctype html><html><head><meta name="viewport" content="width=device-width,initial-scale=1"><title>Guras EMS Payment</title></head>
<body style="font-family:sans-serif;text-align:center;padding:40px">
<h2>${outcome === 'success' ? 'Payment completed' : 'Payment not completed'}</h2>
<p>Return to Guras EMS to see the verified payment status.</p>
<p><a href="${target}">Open Guras EMS</a></p>
<script>window.location.href = '${target}';</script>
</body></html>`);
}

export function esewaCallbackSuccess(_req, res) {
  serveCallbackPage(res, 'success');
}

export function esewaCallbackFailure(_req, res) {
  serveCallbackPage(res, 'failure');
}

export async function verifyEsewaPayment(req, res, next) {
  try {
    const { transaction_uuid: transactionUuid, total_amount: totalAmount } = req.body ?? {};
    const result = await esewaService.verify({ transactionUuid, totalAmount });
    res.status(200).json({ ok: true, ...result });
  } catch (error) {
    next(error);
  }
}

export async function getEsewaPaymentStatus(req, res, next) {
  try {
    const transactionUuid = req.params.transactionUuid;
    if (!transactionUuid) throw new PaymentError(400, 'transaction_uuid is required.');
    const payment = esewaService.getPayment(transactionUuid);
    if (!payment) throw new PaymentError(404, 'Transaction not found.', { status: 'NOT_FOUND' });
    res.status(200).json({
      ok: true,
      transactionUuid: payment.transaction_uuid,
      amount: payment.amount,
      status: payment.status,
      refId: payment.ref_id,
      verifiedAt: payment.verified_at,
    });
  } catch (error) {
    next(error);
  }
}

export { esewaService };

import { Router } from 'express';
import {
  esewaCallbackFailure,
  esewaCallbackSuccess,
  getEsewaPaymentStatus,
  initiateEsewaPayment,
  verifyEsewaPayment,
} from '../controllers/payment.controller.js';

export const paymentRouter = Router();

paymentRouter.post('/esewa/initiate', initiateEsewaPayment);
paymentRouter.post('/esewa/verify', verifyEsewaPayment);
// Registered before the transaction-status route so "callback" is not read
// as a transaction UUID.
paymentRouter.get('/esewa/callback/success', esewaCallbackSuccess);
paymentRouter.get('/esewa/callback/failure', esewaCallbackFailure);
paymentRouter.get('/esewa/:transactionUuid', getEsewaPaymentStatus);

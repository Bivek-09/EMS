import cors from 'cors';
import express from 'express';
import helmet from 'helmet';
import { env } from './config/environment.js';
import { errorHandler, notFound } from './middleware/error.middleware.js';
import { paymentRouter } from './routes/payment.routes.js';

export const app = express();

// Allows callback URLs to use the public scheme/host when deployed behind a
// TLS-terminating proxy. ESEWA_CALLBACK_BASE_URL can override this entirely.
app.set('trust proxy', true);

app.use(helmet());
app.use(express.json({ limit: '16kb' }));
app.use(cors({
  origin(origin, callback) {
    if (!origin || env.allowedOrigins.includes('*') || env.allowedOrigins.includes(origin)) {
      callback(null, true);
      return;
    }
    callback(new Error('Origin not allowed by CORS'));
  },
}));

app.get('/health', (_req, res) => {
  res.json({ ok: true, service: 'guras-ems-esewa-backend', env: env.esewaEnv });
});

app.use('/api/payments', paymentRouter);
app.use(notFound);
app.use(errorHandler);

if (process.env.NODE_ENV !== 'test') {
  app.listen(env.port, '0.0.0.0', () => {
    console.log(`eSewa backend listening on http://0.0.0.0:${env.port}`);
  });
}

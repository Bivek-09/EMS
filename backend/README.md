# Guras EMS eSewa Backend

Secure Node.js/Express backend for eSewa ePay V2 sandbox integration.

## Endpoints

- `POST /api/payments/esewa/initiate` — validates amount, creates pending transaction, returns signed eSewa form fields.
- `POST /api/payments/esewa/verify` — verifies transaction against official eSewa status API before reporting success.
- `GET /api/payments/esewa/:transactionUuid` — returns stored transaction status.
- `GET /health` — health check.

## Setup

```bash
cd backend
cp .env.example .env   # fill ESEWA_SECRET_KEY locally; do not commit .env
npm install
npm test
npm start
```

Backend listens on `http://0.0.0.0:3000` by default.

## Security

- Merchant secret stays on backend only.
- HMAC-SHA256/Base64 signatures are generated server-side.
- Payment status is marked successful only after official eSewa status verification.
- Transaction records are stored in SQLite (`DATABASE_PATH`).
- No eSewa user password/MPIN/token is stored.

## Flutter local testing

Set `ESEWA_BACKEND_URL` via `--dart-define` or use defaults in `lib/core/config/app_config.dart`.

- Android emulator: `http://10.0.2.2:3000`
- Physical device (same Wi-Fi/LAN): `http://<your-computer-ip>:3000`
- Deployed backend: `https://your-domain`

# Guras EMS

A school management app for **Guras English Secondary School**, built with Flutter. It gives students and parents a single place to check attendance, class routines, homework, events, results, transport, fees, and school notices.

The Flutter app is a complete, polished front end. Most academic data is currently sample data so the UI can be explored without a school database. The **fee payment flow is real** and talks to a small Node.js backend that integrates with **eSewa ePay V2** (sandbox/test mode by default).

---

## Features

- **Dashboard / Home** — quick shortcuts to every module, plus notices and highlights.
- **Profile** — student details, guardian info, documents, and app settings.
- **Attendance** — subject-wise attendance summary and history.
- **Routine** — daily and monthly class schedule.
- **Homework** — assignments with due dates.
- **Classes / Subjects** — subjects, teachers, and syllabus progress.
- **Calendar & Events** — academic calendar, events, and holidays.
- **Fees & Accounts** — dues, receipts, fee structure, and **eSewa online payment**.
- **Transport** — bus route, stops, live-style status, and staff details.
- **Activities** — sports, clubs, and cultural programs.
- **Portal** — school notices and announcements.
- **Alerts** — notifications and reminders.
- **Themes** — light/dark/system mode and curated color presets.
- **App lock** — optional biometric unlock (fingerprint/face).

---

## Tech stack

| Layer | Tools |
|---|---|
| Mobile app | Flutter 3.47+, Dart 3.13+ |
| State & storage | `ChangeNotifier`, `shared_preferences` |
| Payments UI | `webview_flutter` (eSewa checkout) |
| Backend | Node.js 18+, Express 5, better-sqlite3 |
| Payment gateway | eSewa ePay V2 (sandbox by default) |
| Tests | `flutter test` + Node's built-in test runner |

---

## Project structure

```
.
├── lib/                          Flutter application
│   ├── main.dart                 App entry point
│   ├── core/                     Design system, theme, auth, navigation, shared widgets
│   ├── screens/                  One folder per feature (home, fees, profile, …)
│   └── services/                 eSewa payment client
├── assets/                       Images, fonts, logos, splash artwork
├── test/                         Widget, golden, and navigation tests
└── backend/                      eSewa payment API (Node.js + Express + SQLite)
    ├── src/
    │   ├── config/               Environment and fee configuration
    │   ├── controllers/          Payment handlers
    │   ├── routes/               API routes
    │   ├── services/             eSewa signing/verification
    │   └── utils/                HMAC signature helpers
    └── tests/                    Backend unit tests
```

---

## Prerequisites

Install these before starting:

1. **Flutter SDK** (stable channel) — https://docs.flutter.dev/get-started/install
   - Verify with `flutter --version`
   - Run `flutter doctor` and fix any reported platform issues.
2. **Android Studio** (for Android) or **Xcode** on macOS (for iOS), including an emulator/simulator or a physical device.
3. **Node.js 18 or newer** and npm — https://nodejs.org
   - Only needed if you want to use the eSewa payment feature.

---

## Getting started (Flutter app)

```bash
# 1. Clone the repository
git clone https://github.com/Bivek-09/EMS.git
cd EMS

# 2. Download Flutter dependencies
flutter pub get

# 3. Check that a device/emulator is available
flutter devices

# 4. Run the app
flutter run
```

To run on a specific device:

```bash
flutter run -d <device-id>
```

> **Note:** The main app works on Android, iOS, web, desktop. The eSewa checkout uses a WebView, so payment testing is intended for **Android/iOS**.

### Build a release APK

```bash
flutter build apk --release
```

The APK is written to `build/app/outputs/flutter-apk/app-release.apk`.

---

## Backend setup (eSewa payments)

The backend keeps the eSewa merchant secret off the device, signs payment requests, and verifies transactions with eSewa before reporting success.

```bash
cd backend

# 1. Create your local config from the template
cp .env.example .env

# 2. Edit .env and set your eSewa test secret
#    ESEWA_SECRET_KEY=your_esewa_epay_v2_test_secret

# 3. Install dependencies
npm install

# 4. Run the test suite (optional)
npm test

# 5. Start the server
npm start
```

The API starts at **http://0.0.0.0:3000**. Check it with:

```bash
curl http://localhost:3000/health
```

### Backend environment variables

| Variable | Purpose | Default |
|---|---|---|
| `ESEWA_ENV` | Environment label (`test` / `production`) | `test` |
| `ESEWA_PRODUCT_CODE` | eSewa product code | `EPAYTEST` |
| `ESEWA_SECRET_KEY` | Merchant secret used for HMAC signing | *required* |
| `ESEWA_PAYMENT_URL` | eSewa form endpoint | sandbox URL |
| `ESEWA_STATUS_URL` | eSewa status check endpoint | sandbox URL |
| `ESEWA_CALLBACK_BASE_URL` | Public backend URL for callbacks (optional) | derived from request |
| `PORT` | Server port | `3000` |
| `DATABASE_PATH` | SQLite database file | `./data/payments.sqlite` |
| `ALLOWED_ORIGINS` | Comma-separated CORS allowlist (`*` = all) | `*` |

Never commit `backend/.env` — it is already listed in `.gitignore`.

### API endpoints

| Method | Path | Purpose |
|---|---|---|
| `POST` | `/api/payments/esewa/initiate` | Validate amount and return signed eSewa form fields |
| `POST` | `/api/payments/esewa/verify` | Verify a transaction with eSewa's status API |
| `GET` | `/api/payments/esewa/:transactionUuid` | Read stored transaction status |
| `GET` | `/health` | Health check |

---

## Connecting the app to the backend

The app reads the backend URL from the `ESEWA_BACKEND_URL` compile-time variable.

**Android emulator** (default, no flag needed):

```bash
flutter run
# uses http://10.0.2.2:3000
```

**Physical device on the same Wi-Fi as your computer:**

```bash
flutter run --dart-define=ESEWA_BACKEND_URL=http://<your-computer-ip>:3000
```

Find your computer's IP with `ipconfig` (Windows) or `ifconfig` / `ip addr` (macOS/Linux).

**Deployed backend:**

```bash
flutter run --dart-define=ESEWA_BACKEND_URL=https://your-backend.example.com
```

If the backend cannot be reached, the app shows a clear error with the URL it tried, so you can correct the address.

---

## Running tests

**Flutter:**

```bash
flutter analyze
flutter test
```

The golden reference image lives at `test/goldens/home_390x1211.png`.

**Backend:**

```bash
cd backend
npm test
```

---

## How eSewa payment works

1. User taps **Pay** in the Fees screen.
2. The app asks the backend to `initiate` a payment with the amount.
3. The backend validates the amount, creates a pending transaction, and returns HMAC-signed eSewa form fields.
4. The app opens the eSewa checkout in a WebView.
5. When eSewa redirects back, the app calls `verify`.
6. The backend asks eSewa's official status API whether the transaction really succeeded. Only then is the payment marked successful.

The merchant secret never leaves the backend, and no eSewa password/MPIN/token is stored.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `flutter: command not found` | Add Flutter's `bin` directory to your `PATH`, then reopen the terminal. |
| Dependencies fail to resolve | Run `flutter pub get` and make sure your Flutter SDK matches the `environment` in `pubspec.yaml`. |
| No devices found | Start an emulator/simulator or connect a phone with USB debugging enabled. Run `flutter doctor`. |
| Android build fails | Open the `android/` folder once in Android Studio to generate `local.properties`, then retry. |
| Payment screen says "cannot reach server" | Start the backend (`npm start`) and pass the correct `ESEWA_BACKEND_URL` for your emulator/device. |
| Physical device can't reach `localhost` | Use your computer's LAN IP, not `localhost`, and ensure both devices are on the same network. |
| eSewa verification fails | Confirm `ESEWA_SECRET_KEY`, product code, and sandbox URLs in `backend/.env`. |

---

## Notes

- Sample academic data lives in files named `*_data.dart` under `lib/screens/`. Replace these with real API calls when a school database is available.
- UI behavior, navigation, and theme are covered by widget/golden tests in `test/`.
- `backend/.env`, `backend/data/`, and `backend/node_modules/` are intentionally ignored by Git.

---

## Repository

- GitHub: https://github.com/Bivek-09/EMS

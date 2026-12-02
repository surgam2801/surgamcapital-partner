# Surgam Capital – MFD Partner App

Phase 1 Flutter foundation for the Surgam Capital Mutual Fund Distributor partner application.

## Stack

- Flutter / Dart
- Material Design 3
- Feature-based architecture
- Mock repositories and sample data
- No external financial-service integrations

## Run

```powershell
flutter pub get
flutter run -d windows
flutter test
flutter analyze
```

## Project structure

- `lib/core` – theme and reusable widgets
- `lib/data` – domain models and mock repositories
- `lib/features/auth` – partner login
- `lib/features/shell` – primary bottom navigation
- `lib/features/dashboard` – partner home dashboard
- `lib/features/leads` – lead management
- `lib/features/fact_find` – three-step fact-find
- `lib/features/proposals` – sample model portfolios
- `lib/features/clients` – investor listing and detail views
- `lib/features/onboarding` – onboarding journey
- `lib/features/alerts` – alert and market-fall views
- `lib/features/learn` – training, partner kit and creatives
- `lib/features/earnings` – earnings and brokerage
- `lib/features/notifications` – notification centre

## API readiness

Repository abstractions can replace `MockRepository` with REST-backed implementations without redesigning the UI. All investment and onboarding data is illustrative; no external transaction or financial-service behavior is performed.

Planned partner API prefixes:

- `POST /api/v1/auth/partner/otp`
- `GET /api/v1/partner/dashboard`
- `GET|POST /api/v1/leads`
- `GET|POST /api/v1/fact-finds`
- `GET /api/v1/model-portfolios`
- `POST /api/v1/proposals`
- `GET /api/v1/investors`
- `GET /api/v1/investors/{investorId}/onboarding`
- `GET /api/v1/alerts`
- `GET /api/v1/training`
- `GET /api/v1/creatives`
- `GET /api/v1/earnings`
- `GET|PATCH /api/v1/notifications/{notificationId}`
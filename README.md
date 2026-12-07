# Diabetes Companion

A calm, offline-first log for people who manage diabetes with insulin, including a dedicated gestational diabetes mode.

The app records glucose, insulin, meals, ketones, reminders, and trends. It does not diagnose, prescribe, or tell anyone to change a dose. Clinical targets are entered by the user from their care team. They are never invented by the app.

The product baseline is [Diabetes_Companion_Project_Bible.pdf](Diabetes_Companion_Project_Bible.pdf) (working draft 0.1).

## Repository layout

```
mobile/     Flutter app (iOS and Android)
backend/    Java Spring Boot modular monolith
docs/       Architecture, data model, safety and privacy notes
```

## Product rules that the code follows

- Core logging works without an account and without a network connection.
- Local writes are saved first. A sync queue sends them later if the user has signed in.
- Every health record uses a stable UUID. Conflicts are kept for the user to resolve. The app does not silently drop a reading or a dose.
- Business rules live outside widgets and are covered by tests.
- Colour is never the only way to show a high, low, or in-range value.
- Launch languages: English, Russian, Spanish, and Ukrainian.
- Light and dark themes are both first-class.

## Mobile app

Requirements: Flutter 3.50 or newer (stable channel used in development).

```bash
cd mobile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
flutter test
flutter run
```

The first launch is a short setup: language, glucose unit, diabetes context, and an optional gestational schedule. Setup does not require an account. An account is only needed for cloud sync.

## Backend

Requirements: Java 21 and Maven 3.9. PostgreSQL 16 is the server database. Tests use an in-memory database so they do not need Docker.

```bash
cd backend
mvn test
mvn spring-boot:run
```

The local server listens on `http://localhost:8080`. OpenAPI is at `http://localhost:8080/swagger-ui.html`.

To run PostgreSQL:

```bash
docker compose up -d postgres
```

Copy `backend/.env.example` if you change the local database password. The default in `application.yml` matches `docker-compose.yml` and is for a developer machine only.

## Git workflow

`main` stays releasable. Day-to-day work lands on `dev`.

1. Branch from `dev` for one task.
2. Commit on that branch.
3. Push the task branch.
4. Merge it into `dev` and push `dev`.

Do not commit `.toolchain/`, secrets, or local databases.

## What this repository does not claim

This is an engineering implementation of the draft product scope. It is not a certified medical device, not a clinical protocol, and not a completed GDPR DPIA. See [docs/safety-and-privacy.md](docs/safety-and-privacy.md) before any store release.

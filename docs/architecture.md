# Architecture

Diabetes Companion is two deployable parts:

- A Flutter client for iOS and Android.
- A Java Spring Boot modular monolith with PostgreSQL, used only when a person chooses an account.

The phone is the system of record for someone who never signs in. The server is the system of record for that person's synced copy after they sign in.

## Client

Feature-first Flutter layout. Riverpod holds app state. GoRouter owns the five primary tabs: Home, Glucose, Insulin, Insights, and Profile. Meals, ketones, gestational setup, targets, account, and privacy open from those areas. They are not extra tabs.

| Concern | Choice |
| --- | --- |
| UI | Flutter |
| State | Riverpod |
| Navigation | GoRouter |
| Local database | SQLite through Drift |
| Charts | fl_chart |
| Files | PDF, XLSX, and CSV generated on device |

Clinical and validation rules live in `mobile/lib/domain`. Widgets call them. They do not reimplement them.

## Local write path

1. Validate the input in the domain layer.
2. Write the row in SQLite inside a transaction.
3. Append an outbox entry with the same entity id and operation.
4. Return success to the screen. The network is not on this path.

If the person is signed in and the device is online, a later sync uploads the outbox. A failed upload leaves the local row in place and retries.

## Identity

Guest mode creates a local profile id and no server account.

Optional email and password registration issues a short-lived access token and a refresh token. The phone stores tokens in platform secure storage. Google and Apple sign-in are named candidates in the product bible and are not wired in this build, because they need provider credentials and a privacy review.

Signing out keeps the local log. Deleting local data and deleting an account are separate actions.

## Server

Packages under `com.diabetescompanion` group the monolith by resource: auth, profile, glucose, insulin, meals, ketones, reminders, targets, and sync. There is one database and one versioned API, `/api/v1`.

The server checks ownership on every health record. It validates inputs again. It treats the client UUID as the primary key so a retry does not create a second row.

Account routes are `POST /api/v1/auth/register`, `POST /api/v1/auth/login`, `POST /api/v1/auth/refresh`, and `DELETE /api/v1/account`. Health routes use the same names the phone queues: `glucose`, `insulin_type`, `insulin_event`, `meal`, `ketone`, `reminder`, `target`, `slot`, `pregnancy`, `user_profile`, and `diabetes_profile`. `POST /api/v1/sync/upload` accepts a batch of `{entityType, entityId, operation, baseVersion, record}`. `GET /api/v1/sync/changes?since=` returns that account's rows, including soft deletes. A repeated upload with the same clinical content does not create a second row and does not bump the version. A version mismatch returns the stored row and leaves it unchanged. Logs record the entity id and the outcome, not the reading or the dose.

## Sync and conflicts

Each record has `version`, `createdAt`, `updatedAt`, and a sync state.

Upload sends the last synced version as `baseVersion`.

- If the server has no row, it inserts version 1.
- If `baseVersion` equals the server version, it applies the change and increments the version.
- If the versions differ, it returns a conflict and does not change the stored row.

The client keeps the local row and stores the server copy beside it. The person chooses which copy to keep. That choice is written to the local audit trail. Nothing is discarded quietly.

Deletes are soft. A deleted row stays in the database with `deleted = true` so other devices can learn about the deletion.

## Time

Readings, doses, meals, and ketones are absolute instants stored in UTC and shown in the device zone.

Reminders are local wall-clock times (`hour` and `minute` plus selected weekdays). A daylight-saving change does not move a 07:00 reminder to 06:00 or 08:00. The operating system may still delay or drop a notification. The in-app reminder list remains the reliable view.

## Reports

Charts and exports are produced on the phone from the local database, so they work offline. A report includes the unit, the date range, the profile context, the generation time, and a written caveat when data is missing or no target range is configured. Time in range is shown only when a target set applies and the count is large enough to be described honestly.

## Out of scope

Continuous glucose monitors, Apple Health, Health Connect, caregiver sharing, dose calculators, and any wording that tells a person to start, stop, or change insulin.

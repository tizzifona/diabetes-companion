# Safety and privacy

Health data is the product. These notes are an engineering checklist for this repository. They are not a legal opinion, a DPIA, or a medical-device classification.

## Clinical boundary

The app stores what the person entered and describes those records.

It must not:

- diagnose diabetes or gestational diabetes
- tell a person to start, stop, or change insulin or any other medicine
- calculate a dose
- decide that a reading is medically safe or an emergency
- present one gestational protocol as the correct schedule

Allowed wording describes counts, averages, and time in range, and it says when a target was not configured or when there is little data. Target colours are paired with the words below range, in range, above range, or no target.

Reminders are prompts the person wrote. Confirming a reminder is not the same as recording a dose. The insulin log is the only place a dose is stored.

Any preset target, alert threshold, or educational paragraph needs clinician review and a regulatory check before it is added.

## Data map (engineering draft)

| Data | Where it lives | Why |
| --- | --- | --- |
| Profile, language, theme, units | Phone database. Server copy only after sign-in | Show the app in the person's setup |
| Glucose, insulin, meals, ketones, reminders, targets, pregnancy notes | Phone database. Server copy only after sign-in | The log itself |
| Email and password hash | Server, only if an account is created | Optional sync |
| Access and refresh tokens | Platform secure storage on the phone. Refresh token hash on the server | Keep the session |
| Audit of edits and conflict choices | Phone database, and server audit rows for synced changes | Explain how a record changed |
| Product analytics | Not collected in this build | Avoid secondary use of health data |

The app does not send the log to advertising services. There is no third-party tracker in the client.

Guest mode never contacts the API.

## User controls

- Export a date range as PDF, XLSX, or CSV from the phone, including units and a caveat.
- Delete all local data from Profile, after a confirmation.
- Delete the server account from Profile when signed in. That does not wipe the phone until the person also deletes local data.
- Sync can stay unused. The log still works.

## Security controls in this build

- HTTPS is required for any deployed API. Local development uses HTTP on localhost only.
- Passwords are stored as BCrypt hashes.
- Access tokens are short-lived. Refresh tokens are stored hashed and can be revoked on sign-out.
- Every health query is filtered by the account id from the token.
- Server logs must not include reading values, doses, or notes. The exception handler returns a generic message and logs an error id.
- Secrets are not committed. Local database credentials in `docker-compose.yml` are development defaults.

## Still required before a public release

- Counsel review of lawful basis, privacy notice, and a DPIA.
- Medical-device classification for the stores and for the EU.
- Clinician review of every gestational label, reminder example, and insight sentence.
- Encryption at rest decision for the phone database (platform secure storage already covers tokens).
- Backup, residency, incident, and breach process for the hosted database.
- Native-language clinical review of the Russian, Spanish, and Ukrainian strings.

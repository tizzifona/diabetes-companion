# Data model

This is the implemented model. Field names match the client tables and the server tables. Identifiers are UUID strings generated on the device.

## Profile

`user_profiles` holds the local person: optional account id, locale (`en`, `ru`, `es`, `uk`), glucose unit, insulin dose unit label, and theme.

`diabetes_profiles` holds the context: `type1`, `type2`, `gestational`, or `other`, plus an optional start date the person chose to enter.

`pregnancy_profiles` exists for gestational mode. Due date and notes are optional. `post_meal_interval_minutes` is a number the person sets so the schedule can label slots. It is not a clinical protocol.

`measurement_slots` are the day's checklist in gestational mode. Each slot has a label, a glucose context, a sort order, and an enabled flag. The person writes the labels. A starter list can be copied only after they tap it, and the screen says it is not medical advice.

## Logs

| Entity | Fields that matter |
| --- | --- |
| Glucose reading | value, unit (`mmol_l` or `mg_dl`), timestamp, context, optional custom label, notes, optional meal id, optional slot id |
| Insulin type | display name, optional category, notes |
| Insulin event | insulin type, dose, unit label, timestamp, optional site, notes |
| Meal | timestamp, label, optional foods, optional carbohydrate grams, notes |
| Ketone reading | value, unit (`mmol_l`), timestamp, notes |
| Reminder | event type, title, local time, weekday mask, enabled, paused, acknowledgement date |
| Target set | optional context, low, high, unit, effective from/to, source note |

The source note on a target set records where the range came from, in the person's own words (for example a clinic and a date). The app does not ship a built-in clinical target.

Changing the preferred glucose unit changes how values are displayed. Stored values keep the unit they were entered with. Conversion for display is explicit and labelled.

## Sync metadata

Every health row includes:

- `id`
- `version`
- `created_at`
- `updated_at`
- `sync_state` (`pending`, `synced`, `conflict`)
- `deleted`

`outbox_entries` queues `upsert` or `delete` payloads until upload succeeds.

`audit_events` record edits, deletions, sync conflicts, and the person's conflict choice.

`sync_conflicts` holds the server payload next to the local row until the person resolves it.

## Units and entry bounds

Entry bounds catch typing mistakes. They are not target ranges and they are not shown as "safe" or "unsafe".

| Measurement | Accepted entry |
| --- | --- |
| Glucose mmol/L | 0.1 to 40 |
| Glucose mg/dL | 2 to 720 |
| Insulin dose | greater than 0 and at most 300, in the unit label the person uses (default IU) |
| Ketones mmol/L | 0 to 10 |
| Carbohydrate grams | 0 to 1000 when provided |

Timestamps may be in the past. They may not be more than five minutes in the future.

## Retention

Local data stays until the person deletes it. Server data stays until the person deletes the account. This build does not run a background purge. A production launch still needs a written retention schedule and a backup plan.

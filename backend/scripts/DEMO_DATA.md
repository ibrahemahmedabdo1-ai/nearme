# Near Me demo dataset

This is a synthetic showcase dataset for development / preview environments only.

## Contents

- 12 clearly marked synthetic profiles (6 women and 6 men), using reserved `.invalid` email addresses.
- 12 bilingual interest records / mappings (Arabic + English labels).
- 6 demo matches and conversations.
- 14 sample messages in Arabic and English.
- 5 sample notifications.
- Demo portrait URLs are stored separately in `users.demo_avatar_url`; real account avatar storage is not overwritten.
- `users.is_demo` is false for all existing accounts and true only for the synthetic records.

## Safety

The seed command requires `NEARME_ENABLE_DEMO_SEED=true`, rejects `NODE_ENV=production`, rejects a Vercel production deployment, and refuses database hostnames containing production/live markers. Never point it at the live production database. Existing non-demo users are not updated or deleted.

## Run in an isolated local / preview database

```sh
cd backend
NEARME_ENABLE_DEMO_SEED=true DATABASE_URL='postgresql://...' npm run seed:demo
```

Run migrations first with `npm run migrate`. This script uses `psql` and is intentionally not part of the normal build or deploy command.

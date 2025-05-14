# GroupScholar Insight Digest

A Racket CLI that logs cohort insights, tracks severity, and generates quick digest summaries for Group Scholar operations.

## Features
- Capture cohort insights with severity, tags, and recommended actions
- List recent insights for rapid triage
- Generate rolling digest summaries and store runs
- Postgres-backed storage under a dedicated schema

## Tech
- Racket (db, racket/cmdline, rackunit)
- PostgreSQL

## Setup

Set production database environment variables:

```bash
export GS_DB_HOST=db-acupinir.groupscholar.com
export GS_DB_PORT=23947
export GS_DB_USER=ralph
export GS_DB_PASSWORD='YOUR_PASSWORD'
export GS_DB_NAME=ralph
```

## Usage

Apply the schema and seed data in production:

```bash
racket main.rkt init-db
racket main.rkt seed
```

Add a new insight:

```bash
racket main.rkt add \
  --cohort 2026-Spring \
  --type engagement \
  --severity high \
  --summary "Workshop attendance dipped for week 5" \
  --action "Send mentor reminders and offer a makeup session" \
  --tags "engagement,attendance" \
  --reported-by ops@groupscholar.com
```

List recent insights:

```bash
racket main.rkt list --limit 10
```

Generate a digest for the last 14 days:

```bash
racket main.rkt digest --days 14
```

## Testing

```bash
raco test tests/insight-digest-test.rkt
```

## Project notes
- Tables live under the `groupscholar_insight_digest` schema.
- Severity must be one of: `low`, `medium`, `high`, `critical`.

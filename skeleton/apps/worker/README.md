# apps/worker

The background job process (pg-boss by default). Same modules as the API, separate entrypoint.

**Jobs** (`src/jobs/`):
- `documents.process (convert to PDF, page images)`
- `emails.send (invite, your turn, completed)`
- `reminders.tick`
- `documents.expire`
- `documents.seal (flatten + certificate + sign)`
- `webhooks.deliver`

**Rules** (`guides/async-work.md`):
- Jobs are idempotent and receive ids, not whole objects.
- Retries with backoff, then a dead-letter state.
- No personal data in payloads or logs.

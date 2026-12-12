# audit module

**Owns:** `audit_events`. See `decisions/002-audit-trail.md`.

- `append(tx, documentId, event)`:
  1. Lock the last event (`ORDER BY sequence DESC LIMIT 1 FOR UPDATE`).
  2. `appendEvent` (`examples/audit-trail.ts`).
  3. Insert.
- `verify(documentId)` → `verifyChain`; shown on the document's audit tab and before sealing.
- **The database role** has no UPDATE/DELETE on this table; the trigger is a second guard.

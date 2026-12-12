# 002: A hash-chained, append-only audit trail

**Status:** accepted

- `audit_events(document_id, sequence, type, actor, at, details, previous_hash, hash)` with a
  unique `(document_id, sequence)` (`examples/audit-trail.ts`).
- **Append-only in the database:** the app role has INSERT + SELECT only; a trigger rejects
  UPDATE/DELETE (`data/schema.sql`).
- **Writes:**
  - inside the same transaction as the action;
  - the last event row locked (`SELECT … FOR UPDATE`) to get the `previous_hash`.
- **`details`:** the document SHA-256 at that moment, the IP country, the user agent family,
  the field ids filled, the decline reason. Never secrets or raw IPs.
- **Verification:**
  - `verifyChain` runs before sealing;
  - the final chain head hash is printed on the certificate page and stored in the document
    row.
- **Optional:** anchor the chain head daily with a trusted timestamp (RFC 3161 TSA) for extra
  evidence.

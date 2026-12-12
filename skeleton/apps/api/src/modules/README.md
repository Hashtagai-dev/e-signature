# modules/

`documents`, `signing`, `audit`, `sealing`, `templates`, `webhooks`, `api-keys` (+ `auth`,
`teams`). Each one is described in the Blueprint's `backend/modules/<name>/README.md`.

**Rules:**
- Every state change appends an audit event in the same transaction.
- Only `sealing` writes the completed file.

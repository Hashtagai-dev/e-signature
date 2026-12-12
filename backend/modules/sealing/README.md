# sealing module

**Owns:** the `documents.seal` job. See `decisions/003-sealing.md`.

1. Verify the original hash and `verifyChain`.
2. Flatten the values (`toPdfRect`).
3. Add the certificate page.
4. Sign (P12/KMS).
5. Upload `completed.pdf` (object lock).
6. Set `final_sha256`, `audit_head_hash`, `completed_at`, `status = completed`.
7. Audit `completed`.
8. Email everyone; webhooks.

Idempotent: a re-run with a completed document exits.

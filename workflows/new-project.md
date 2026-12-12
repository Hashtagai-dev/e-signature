# Workflow: new project from this Blueprint

1. **Questionnaire** (`start/questionnaire.md`). Record the answers in
   `specs/000-foundation/spec.md`.
2. **Foundation:**
   - Pick the stack (`start/stack.md`).
   - Scaffold with the official generators.
   - Copy the skeleton READMEs (skill `folder-readmes`).
   - Set up lint, format, tests, CI and docker compose.
3. **Data:** migrations from `data/schema.sql`, plus a seed with realistic sample data.
4. **Slices, in order.** Each one is a spec, then tasks, then verification (`start/spec-driven.md`):
   1. Upload PDF + one signer + signature field + sign by link + completed PDF.
   2. Several recipients, roles, order (sequential/parallel), decline.
   3. All field types + required fields + signature draw/type/upload.
   4. Audit trail (hash chain) + certificate of completion.
   5. Sealing with a certificate (PAdES) + verification page.
   6. Reminders, expiry, void, resend.
   7. Templates + bulk send.
   8. API keys, webhooks, embedded signing, team branding.
5. **Verify each slice:**
   - lint, test, build;
   - open every screen in its four states;
   - test permissions with a second user.
6. Then `launch-checklist.md`.

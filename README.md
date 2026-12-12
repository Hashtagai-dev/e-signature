# Blueprint: e-signature

An app to send documents for signature and sign them online:
- **upload a PDF** (or Word, converted), **place fields**: signature, initials, date, name, text,
  checkbox, per recipient;
- **recipients:** signers, approvers and viewers (copies), **in order or in parallel**;
- signers open a **secure link** (optionally with an email code), fill their fields, **draw,
  type or upload** a signature, and finish; or decline with a reason;
- **reminders** and **expiry**;
- a **tamper-evident audit trail** (who, what, when, from where);
- the **final PDF is sealed** (digital signature) with a **certificate of completion**;
- **templates** for repeated documents, bulk send, **an API and webhooks**.

Legal note: simple electronic signatures (SES) like these are valid for most contracts in the
EU (eIDAS) and the US (ESIGN/UETA); some documents need advanced or qualified signatures (a
QES provider). Check with a lawyer for your use case.

> **You are the agent.** Read `start/how-to-work.md` once. It says how to read this Blueprint
> without wasting tokens, what you may decide alone and how to verify.

## Start here

| The request is… | Read, in this order |
|---|---|
| **A new e-signature product** | `start/questionnaire.md` (ask) → `start/spec-driven.md` → `start/stack.md` → `architecture/` → `skeleton/README.md` → `data/` → `api/` → `backend/` → `frontend/` |
| Recipients, order, who signs now | `architecture/decisions/001-signing-flow.md` → `backend/modules/signing/examples/signing-order.ts` |
| Placing fields on the PDF | `backend/modules/documents/examples/fields.ts` → `frontend/field-editor.md` |
| Audit trail, tamper evidence | `architecture/decisions/002-audit-trail.md` → `backend/modules/audit/examples/audit-trail.ts` |
| Sealing the final PDF | `architecture/decisions/003-sealing.md` |
| Legal validity, identity checks | `architecture/security.md` |
| Templates, bulk send, API | `backend/modules/templates/` |

Always read `architecture/overview.md` and `architecture/anti-patterns.md` first.

## Map

```
e-signature/
├── start/          how to work · questionnaire · stack choices · spec-driven process
├── architecture/   overview · anti-patterns · security · references · decisions/
├── data/           data model + PostgreSQL schema
├── api/            endpoints
├── backend/        module structure · one README per module · examples of the hard parts
├── frontend/       screens with their components and states · design
├── infra/          processes, environments, deploy
├── skeleton/       the folder tree of the project you will create, with a README per folder
├── guides/         shared engineering guides (UI states, queues, data fetching, components…)
├── skills/         tasks the agent can run (installed into .claude/skills)
└── workflows/      new project · launch checklist
```

## Non-negotiable rules

1. **A sent document is frozen.** The PDF and its fields can't change after sending; corrections mean voiding and sending a new one.
2. **Every action is an audit event** in a hash-chained, append-only log, with server time, actor, and coarse context (country, user agent).
3. **Signing links are secret, single-recipient and expiring;** the token is stored hashed. Optional email code (OTP) before signing.
4. **The server enforces the signing order and required fields.** The UI only reflects it.
5. **The completed PDF is generated once, sealed with a digital signature, and its SHA-256 recorded.** Anyone can verify it later.
6. **Documents are private:** encrypted storage, short signed URLs, access only for the sender's team and the document's recipients.
7. **Every screen has loading, empty, error and content states** (`guides/ui-states.md`).
8. **Componentize every screen and write human-readable code** (`guides/components.md`):
   - a page composes;
   - repeated items and named UI concepts are components;
   - full names, small functions, no clever one-liners.
9. **If no stack is requested**, use the defaults in `start/stack.md`.

# Endpoints

## Sender API (`/api/v1`, session or API key)

| Method & path | Notes |
|---|---|
| `GET /documents?status=&q=&cursor=` | |
| `POST /documents` | Signed upload → `POST /documents/:id/uploaded` → processing (convert, pages) |
| `GET /documents/:id` | With recipients, fields, statuses, page sizes and page image URLs |
| `PUT /documents/:id/recipients` | The full list (draft only) |
| `PUT /documents/:id/fields` | The full list (draft only); `fieldProblems` → `422` |
| `POST /documents/:id/send` | `{ message?, expiresInDays? }`: validate → freeze → tokens → emails |
| `POST /documents/:id/void` | `{ reason }`; tokens revoked; everyone notified |
| `POST /documents/:id/remind` | Active recipients (max once a day) |
| `PATCH /documents/:id/recipients/:rid` | Change the email of a recipient who hasn't opened |
| `GET /documents/:id/audit` | Events + `verifyChain` result |
| `GET /documents/:id/download?file=original\|completed` | 302 to a 5-min signed URL |
| `POST /templates` · `POST /templates/:id/use` (`{ recipients: { roleKey: { name, email } } }`) · `POST /templates/:id/bulk` (CSV) | |
| API keys and webhooks | `document.sent`, `recipient.signed`, `document.completed`, `document.declined` |

## Signing API (public, by token)

| Method & path | Notes |
|---|---|
| `GET /sign/:token` | The recipient's view: the document info, page image URLs, **only their fields** (+ the others' filled values as read-only), `canAct`, `otpRequired` |
| `POST /sign/:token/otp` · `POST /sign/:token/otp/verify` | |
| `POST /sign/:token/consent` | Records the e-sign consent (audit) |
| `PUT /sign/:token/fields/:fieldId` | `{ value }`: own field, valid for the type; autosaves |
| `POST /sign/:token/signature` | Upload the drawn/typed/uploaded signature image (PNG ≤ 200 KB) |
| `POST /sign/:token/finish` | `canAct` + `missingRequired` → `signed`/`approved`; next recipients notified; seal when complete |
| `POST /sign/:token/decline` | `{ reason }` |
| `POST /verify` | Upload a PDF → `{ found, title?, completedAt?, recipients? }` |

## Error codes the UI must handle

`NOT_DRAFT`, `FIELDS_INVALID`, `NOT_YOUR_TURN`, `REQUIRED_FIELDS_MISSING`, `DOCUMENT_VOIDED`,
`DOCUMENT_EXPIRED`, `DOCUMENT_COMPLETED`, `OTP_REQUIRED`, `OTP_INVALID`, `TOKEN_INVALID`.

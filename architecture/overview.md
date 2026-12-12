# Overview

```
 sender ──► upload PDF ──► worker: convert/normalize, page images, SHA-256 ──► draft document
        ──► recipients (roles, order) + fields (per page, % coords) ──► send ──► FROZEN
                                                                         │
 recipient ◄── email with secret link ◄──────────────────────────────────┘
     │ open (OTP?) → fill fields → sign / decline
     └──► signing API (order + required checks) ──► audit event (hash chain)
                                                     │ all done
                                         worker: flatten fields → certificate page → seal (PAdES) → SHA-256
                                                     └──► email the sealed PDF to everyone · webhooks
```

## Concepts

| Concept | Meaning |
|---|---|
| **Document** | An uploaded PDF + status: `draft`, `sent`, `completed`, `declined`, `voided`, `expired` |
| **Recipient** | A person with a role (`signer`, `approver`, `viewer`), an `order`, a status, a secret token |
| **Field** | A box on a page for one recipient: type, position (%), required, value |
| **Signature** | The image (drawn, typed or uploaded) + the moment it was applied |
| **Audit event** | One hash-chained entry per action (`examples/audit-trail.ts`) |
| **Sealed PDF** | The final file: original pages + flattened values + certificate page, digitally signed |
| **Template** | A document + placeholder recipients ("Employee", "Manager") + fields, reused to create documents |

## The signing flow (`decisions/001`)

1. **Send:**
   - validate (`fieldProblems`);
   - freeze (store `original_sha256`, status `sent`);
   - create tokens;
   - email the active recipients (`activeRecipients`).
2. **Open:** the token → the recipient; optional OTP; audit `opened`.
3. **Finish:**
   - `canAct` (order);
   - `missingRequired` = none;
   - store the values;
   - audit `signed`/`approved`;
   - email the next active recipients.
4. **When `documentState` = `completed`:** enqueue `documents.seal`.
5. **Decline:** audit `declined` with the reason → the document `declined`, everyone notified.

# backend/

**Read when:** building the API, the signing flow or the PDF pipeline.

```
apps/api/src/modules/
├── documents/   upload, processing status, recipients, fields (draft), send (freeze), void, remind
├── signing/     public token flow: view, OTP, consent, field values, signature, finish, decline
├── audit/       append events (chain), verify
├── sealing/     job: flatten → certificate → seal → hash
├── templates/   templates, use, bulk send
└── webhooks/  api-keys/
packages/pdf/    render pages (PDF.js in Node), flatten (pdf-lib), certificate page, sign (@signpdf)
```

## Examples (the hard parts; type-checked and tested)

| File | Shows |
|---|---|
| `modules/signing/examples/signing-order.ts` | Who acts now: parallel within an order number, sequential across; declines end the document |
| `modules/documents/examples/fields.ts` | % coordinates → PDF points, placement checks, required fields per recipient |
| `modules/audit/examples/audit-trail.ts` | The hash chain: append and verify (detects edits and deletions) |
| `../data/schema.sql` | Freeze triggers for sent documents; append-only audit |

# documents module

**Owns:** `documents`, `recipients`, `fields` (draft editing), send, void, remind.

- **Processing job:**
  - DOCX → PDF (Gotenberg);
  - normalise the PDF (remove forms/JS: flatten existing AcroForm fields, strip scripts);
  - read the page sizes;
  - render page images (PNG at 2× for the viewer);
  - the SHA-256.
- **Send** (one transaction):
  1. `fieldProblems` (`examples/fields.ts`) with the signer ids.
  2. `status = sent`, `sent_at`, `expires_at`.
  3. Generate the tokens.
  4. Audit `sent`.
  5. Enqueue the emails for `activeRecipients`.
- **Void:** revoke the tokens, audit `voided`, notify.

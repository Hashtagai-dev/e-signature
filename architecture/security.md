# Security and legal model

The baseline is in `guides/security.md`.

## What makes a signature valid (evidence)

For simple and advanced electronic signatures, courts look at **intent, consent to sign
electronically, attribution (who) and integrity (unchanged)**. This product records:
- **consent:** a checkbox "I agree to sign electronically" with the disclosure text version
  (audit `consented`);
- **intent:** an explicit "Sign" action per signature field + "Finish";
- **attribution:**
  - the email link (and the OTP if enabled);
  - the IP **country** and the user agent in the audit;
  - optional identity verification (Q3 = c);
- **integrity:** the original SHA-256, the hash-chained audit trail, the sealed final PDF.

Qualified signatures (QES, eIDAS) need a qualified trust service provider. Integrate one
instead of building it.

## Access

| Who | Can |
|---|---|
| The sender and their team (role-based) | See the documents, statuses, audit; void; resend; download |
| A recipient (via a token) | See the document; fill only their own fields; download the final PDF after completion |
| Anyone | Use the public verification page (upload a PDF → match by SHA-256; no document content shown) |

## Tokens

- 256-bit random, stored as SHA-256;
- one per recipient;
- expires with the document (default 30 days);
- revoked on void;
- **OTP (optional):** 6 digits, 10 min, 5 attempts.

## Data

- **Storage:**
  - the PDFs and signature images with server-side encryption;
  - signed URLs (5 min) for viewing;
  - the original and final files immutable (object lock / versioning).
- **IP addresses:** store only the country (or a truncated IP if the law requires more
  evidence; document it).
- **Retention:** keep completed documents for the configured period (Q8); deletion removes the
  files but keeps a minimal audit stub (hash, dates) if required.

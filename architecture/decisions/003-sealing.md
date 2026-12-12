# 003: Sealing the completed PDF

**Status:** accepted

**`documents.seal` job:**
1. Load the original PDF and verify its SHA-256 = `original_sha256`.
2. **Flatten:** draw each field value onto its page with pdf-lib at `toPdfRect(field, pageSize)`
   (`examples/fields.ts`): signature images, text, dates (in the signer's time zone, with the
   offset), checkboxes.
3. **Append the certificate of completion page(s):**
   - the document title and id;
   - the original hash;
   - per recipient: name, email, role, signature image, the events with UTC times and IP
     country;
   - the audit chain head hash.
4. **Seal:**
   - a PAdES-B (CAdES-detached) signature over the whole file with the platform's certificate
     (`@signpdf/signpdf` + a P12 from the secret manager, or a KMS/HSM signer);
   - optionally include an RFC 3161 timestamp.
5. Store as `completed.pdf` (immutable); record `final_sha256`; email everyone; webhooks.

**Certificates:**
- a self-signed certificate shows "validity unknown" in Adobe;
- a certificate from an **AATL**-listed CA shows as trusted (costly);
- document which one is used.

**Verification page:** upload a PDF → SHA-256 → found / not found + the summary.

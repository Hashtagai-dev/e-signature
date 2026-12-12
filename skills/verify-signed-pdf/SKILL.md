---
name: verify-signed-pdf
description: Check a completed document end to end - original hash, audit chain, flattened fields at the right positions, certificate page content, PAdES signature validity (pyHanko or Adobe), and the public verification page.
---

# Verify a signed PDF

1. **Hashes:**
   - SHA-256 of the stored original = `original_sha256`;
   - SHA-256 of `completed.pdf` = `final_sha256`.
2. **Audit:** `verifyChain(events)` is valid; the head hash = `audit_head_hash` = the hash
   printed on the certificate page.
3. **Fields:** render each page of `completed.pdf` (pdftoppm) and check that every field value
   sits inside its box (compare with a page render with the boxes drawn; tolerance 1 pt).
4. **Certificate page:** lists every recipient with role, email, signature image, and the
   events with UTC times.
5. **Signature:**
   - `pyhanko sign validate --pretty-print completed.pdf` → intact, covers the whole file;
   - note the trust status (self-signed vs trusted CA);
   - open in Adobe Reader and check the signature panel.
6. **Tamper test:** change one byte in a copy → the verification page says "not found" and
   pyHanko reports the signature as broken.
7. Write the results into the release notes of the sealing change.

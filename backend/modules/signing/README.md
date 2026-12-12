# signing module

**Owns:** the public token flow. Every request:
1. Hash the token → recipient + document (404 if unknown).
2. Check the document status (`sent`) and the expiry.
3. Check the OTP session if required.

**Finish** (transaction, rows locked):
1. `canAct(recipients, id)` (`examples/signing-order.ts`).
2. `missingRequired` = none.
3. Fill the `date_signed` fields with the server date.
4. Status `signed`/`approved`, `acted_at`.
5. Audit event.
6. If `documentState = completed`: status `completed` is set by the seal job; enqueue it. Otherwise email the newly active recipients.

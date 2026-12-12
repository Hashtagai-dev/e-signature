# 001: Recipients, order and states

**Status:** accepted

- **Roles:**
  - `signer`: fills fields and signs;
  - `approver`: reviews and approves, no signature field required;
  - `viewer`: receives a copy, never blocks.
- **Order:** an integer per recipient. **The same number = parallel**; a higher number waits
  (`examples/signing-order.ts`). "Sequential" and "parallel" in the UI are presets of these
  numbers.
- **States:**
  - **document:** `draft → sent → completed | declined | voided | expired`;
  - **recipient:** `pending → opened → signed | approved | declined`.
- **Server checks for every action:**
  - the document is `sent`;
  - the token is valid;
  - `canAct`;
  - the field belongs to the recipient;
  - `missingRequired` is empty at Finish.
- **Emails:**
  - invite (active recipients);
  - "your turn" (next order);
  - reminders (every N days, max 3);
  - completed (everyone, with the sealed PDF);
  - declined/voided (everyone who was notified).
- **Changing a recipient's email after sending:** allowed only for recipients who have not
  opened; audit `recipient_changed`; a new token.

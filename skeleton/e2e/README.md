# e2e/

Playwright against a seeded stack.

**Journeys:**
- upload a PDF → add two signers in order → place fields → send → signer 1 signs → signer 2 gets "your turn" → signs → both get the sealed PDF;
- signer declines with a reason → sender notified → document state "declined";
- open the completed PDF → signature panel valid; certificate page lists events;
- verification page: upload the PDF → "This document is unchanged since completion".
- create template → send it to 20 people (bulk) → each gets their own document.

# Anti-patterns

| Don't | Why it breaks | Do instead |
|---|---|---|
| Letting the sender edit a sent document | Signers agreed to different text | Freeze on send; void + new document |
| Trusting the client to enforce order | A later signer signs first via the API | `canAct` on the server for every action |
| Field positions in pixels of the editor's screen | Fields move on other zoom levels and devices | Percentages of the page; convert to PDF points only when writing (`toPdfRect`) |
| Audit rows that can be updated | Worthless as evidence | Append-only table, hash chain, no UPDATE/DELETE grants |
| Using the client's clock for timestamps | Easy to fake | Server time (UTC); optional RFC 3161 timestamp authority on the seal |
| Reusable or guessable signing links | Someone else signs | 256-bit random tokens, stored hashed, one per recipient, expiring |
| Sending the signed PDF as an unprotected public link | Leaks | Attachment or a signed, expiring URL |
| One giant `SigningPage` | Unreadable | `SigningPage` composes `SigningHeader`, `DocumentViewer` → `PdfPage` → `FieldOverlay` → `FieldInput` (per type), `FieldNavigator` ("Next field"), `SignatureDialog`, `FinishBar` |
| A full-page spinner while pages render | Slow-feeling | Page skeletons at the right aspect ratio; render pages lazily as they scroll in |

# Screens

Every screen lists its components (`guides/components.md`) and its states. The field editor is in
`field-editor.md`.

| Route | Components | Loading | Empty | Error |
|---|---|---|---|---|
| `/documents` | `DocumentTabs` (Inbox: waiting for me · Sent · Drafts · Completed), `DocumentTable` → `DocumentRow` (title, `StatusBadge`, `RecipientAvatars` with per-person status, updated, actions) , `UploadButton` | Skeleton rows | `EmptyState` "Upload a PDF to send it for signature" + dropzone | Region error |
| Upload (dialog) | `FileDropzone` (PDF, DOCX; size limit), `ProcessingProgress` ("Preparing pages…") | Progress steps | — | Unsupported/corrupt file message |
| `/documents/:id/edit` | `EditorTopBar` (title, Send), `RecipientsPanel` → `RecipientRow` (name, email, role select, order, colour), `SigningOrderToggle`, field editor (`field-editor.md`), `SendDialog` (message, expiry, reminders, review summary) | Page skeletons at the PDF's aspect ratio | — | `FIELDS_INVALID` problems listed; fields outlined |
| `/documents/:id` | `DocumentHeader` (status, actions: remind, void, download), `RecipientTimeline` (per person: sent → opened → signed), `DocumentPreview` (read-only pages), `AuditTab` (`AuditEventList` + `ChainStatus` ✓) | Skeleton | — | Region error |
| `/sign/:token` | `SigningHeader` (sender, title, Decline), `ConsentBanner`, `OtpGate`, `DocumentViewer` → `PdfPage` → `FieldOverlay` → `FieldInput` (by type), `FieldNavigator` ("Start" / "Next field" with count), `SignatureDialog` (Draw · Type · Upload tabs, "Use for all my signature fields"), `FinishBar` | Page skeletons; pages render lazily | — | Full-page states: expired, voided, completed (download), not your turn ("Waiting for Ana to sign first"), invalid link |
| `/sign/:token/done` | `DoneMessage`, `DownloadCopyButton` (after completion) | — | — | — |
| `/verify` | `VerifyDropzone`, `VerifyResult` | Spinner in the dropzone | — | "Not found: this file was not completed here, or it was changed" |
| `/templates` | `TemplateGrid`, `UseTemplateDialog` (fill names/emails per role), `BulkSendDialog` (CSV upload + preview) | Skeleton | "Save time with templates" | Row errors in the bulk preview |

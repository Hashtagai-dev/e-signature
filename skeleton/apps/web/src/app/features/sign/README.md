# features/sign

The public signing experience (no account). Screens and states: the Blueprint's
`frontend/pages.md` (`/sign/:token`).

```
sign/
├── sign.routes.ts
├── signing.store.ts         recipient view, field values (autosave), progress, OTP/consent state
├── pages/signing-page/  pages/done-page/  pages/link-state-page/ (expired, voided, not your turn…)
└── components/
    ├── signing-header/  consent-banner/  otp-gate/
    ├── document-viewer/  pdf-page/  field-overlay/  field-input/ (one per type)
    └── field-navigator/  signature-dialog/  finish-bar/
```

**Rules:**
- The server decides what this recipient may do (`canAct`, own fields). The UI never assumes.

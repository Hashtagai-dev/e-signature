# Launch checklist

- [ ] A sent document cannot be edited (API and UI tested); void + resend works.
- [ ] Audit chain verifies for every completed document; tampering a row is detected (tested).
- [ ] Completed PDF opens in Adobe Reader with a valid signature panel (sealing certificate trusted or explained).
- [ ] Signing link: expired, reused by another person, wrong OTP — each blocked with a clear page.
- [ ] Sequential order enforced by the API (a later signer can't sign early).
- [ ] Documents and signatures stored encrypted; URLs signed and short-lived; deletion and retention work.
- [ ] Every screen has loading, empty, error and content states. Keyboard and contrast are
      checked.
- [ ] Backups with a tested restore. Error tracking, uptime checks and alerts on failed jobs.
- [ ] `guides/security.md` release checklist is done.

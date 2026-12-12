# Data model

```
teams 1─* documents 1─* recipients 1─* fields
documents 1─* audit_events (hash chain)
documents ─► files (original, completed)
templates 1─* template_roles · template_fields   (copied into documents on use)
```

| Entity | Key fields | Rules |
|---|---|---|
| **documents** | `team_id`, `title`, `status`, `original_file_key`, `original_sha256`, `page_count`, `page_sizes` jsonb, `completed_file_key`, `final_sha256`, `audit_head_hash`, `message`, `expires_at`, `sent_at`, `completed_at`, `created_by` | Frozen after `sent` (trigger) |
| **recipients** | `document_id`, `name`, `email`, `role`, `order`, `status`, `token_hash`, `otp_required`, `opened_at`, `acted_at`, `decline_reason`, `time_zone` | |
| **fields** | `document_id`, `recipient_id`, `type`, `page`, `x`, `y`, `width`, `height` (0–100), `required`, `value`, `filled_at` | Position frozen after send; only `value`/`filled_at` change |
| **audit_events** | `document_id`, `sequence`, `type`, `actor`, `at`, `details`, `previous_hash`, `hash` | Append-only |
| **signatures** | `recipient_id`, `kind` drawn/typed/uploaded, `image_key` | |
| **templates** | `team_id`, `title`, `file_key`, roles, fields | |

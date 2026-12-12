# features/

| Folder | Routes | Owns |
|---|---|---|
| `documents/` | `/documents` | Inbox / sent / drafts / completed |
| `editor/` | `/documents/:id/edit` | Recipients and field placement |
| `sign/` | `/sign/:token` | Public signing experience |
| `templates/` | `/templates` | Reusable documents |
| `settings/` | `/settings/*` | Branding, signature, API keys, webhooks, team |

Each feature has:
- `<feature>.routes.ts`;
- `pages/` (routed screens: data + four states);
- `components/` (presentational);
- `<feature>.service.ts`.

A feature never imports another feature.

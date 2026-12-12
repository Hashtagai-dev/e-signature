# <Product name>

<One sentence: who sends documents for signature and who signs them.>

## Run locally

```bash
pnpm install
docker compose -f infra/docker-compose.yml up -d
pnpm db:migrate && pnpm db:seed
pnpm dev
```

## Map

| Folder | What it is |
|---|---|
| `apps/web` | Sender app and the public signing pages |
| `apps/api` | Documents, signing, audit, API |
| `apps/worker` | PDF processing, emails, reminders, sealing |
| `packages/pdf` | PDF rendering, flattening, sealing |
| `specs/` | What we build and why |

Each folder has its own README. Read it before changing that folder.

## Rules

- A sent document is frozen.
- Every action is a hash-chained audit event.
- Signing order and required fields enforced by the server.
- Completed PDF sealed and hashed once.
- Pages compose components. Every screen has loading, empty, error and content states.

# skeleton/

The folder tree of the **project you will create**, with the README of each folder at the same
path (`skeleton/apps/api/README.md` → `apps/api/README.md`). `PROJECT_README.md` becomes the
root `README.md`. Skill: `folder-readmes`.

The default stack is shown. For other stacks, keep the same folders and rules
(`start/stack.md` maps them).

```
<project>/
├── README.md                    ← PROJECT_README.md
├── apps/
│   ├── web/                     Angular 20+
│   │   └── src/app/
│   │       ├── core/  layout/  shared/ui/
│   │       └── features/        auth, documents (list), editor (fields), sign (public), templates, settings
│   ├── api/                     NestJS: documents, recipients, signing, audit, templates, API keys, webhooks
│   └── worker/                  PDF processing (convert, render pages), emails, reminders, sealing, webhooks
├── packages/
│   ├── pdf/                     render pages, flatten fields, certificate page, sealing (pdf-lib + signer)
│   ├── shared/
│   └── db/
├── e2e/
├── infra/
└── specs/
```

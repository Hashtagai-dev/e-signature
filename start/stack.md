# Stack: what can be used, and when

## Default: Angular + NestJS + PostgreSQL + pdf-lib

| Part | Choice | Notes |
|---|---|---|
| Web | **Angular 20+**: standalone, zoneless, signals | Page rendering: **PDF.js** (`pdfjs-dist`) in the editor and signing view |
| Signature pad | `signature_pad` (canvas → PNG/SVG) | Draw, type (with a script font) or upload |
| API | **NestJS** | |
| PDF writing | **pdf-lib** (fill/flatten fields, add pages) | In `packages/pdf` |
| Sealing | **`@signpdf/signpdf`** + a P12 certificate (or a cloud HSM / KMS signer) | PAdES-B baseline; `decisions/003` |
| Conversion | **Gotenberg** (LibreOffice in a container) for DOCX → PDF | |
| DB | **PostgreSQL 16** | |
| Storage | S3 / R2 / MinIO with server-side encryption | |
| Jobs | **pg-boss** | |
| Email | Transactional provider (Postmark, SES, Resend) with tracking off for privacy | |

## Track B: Next.js

Next.js 15+ (Documenso's stack: Next.js + Prisma + pdf-lib + `@signpdf`). Keep the rules: frozen
documents, the audit chain, server-enforced order.

## Other languages

| Language | PDF libraries |
|---|---|
| Java | Apache PDFBox, DSS (EU Digital Signature Service) for PAdES/QES |
| .NET | iText (AGPL/commercial), PdfSharp |
| Python | pyHanko (PAdES signing, validation), pypdf |
| Go | pdfcpu |

## Not recommended

| Option | Why |
|---|---|
| Storing only the signature image on the PDF without sealing | Anyone can edit the file later; no tamper evidence |
| Editable audit logs (UPDATE/DELETE allowed) | Not evidence |
| Rendering PDFs from HTML for the final file | The signed document must be the exact uploaded one |
| Long-lived public PDF URLs | Leaked contracts |

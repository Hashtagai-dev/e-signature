# packages/pdf

PDF processing, separate from the HTTP code so it can be tested with sample files.

| File | Does |
|---|---|
| `normalize.ts` | Flatten existing form fields, remove JavaScript/actions, read the page sizes |
| `render-pages.ts` | Page images for the viewer (PDF.js in Node or `pdftoppm`) |
| `flatten.ts` | Draw the field values at `toPdfRect` (pdf-lib) |
| `certificate.ts` | The certificate of completion pages |
| `seal.ts` | The PAdES signature (`@signpdf`) with the P12 or a KMS signer |

**Tests:** golden files in `fixtures/` (input PDFs of different page sizes and rotations;
expected page renders).

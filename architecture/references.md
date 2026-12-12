# References

What was studied to write this Blueprint, and what was taken. No code was copied.

| Source | Taken |
|---|---|
| [documenso/documenso](https://github.com/documenso/documenso) | Recipients with roles and signing order, fields placed as page percentages, pdf-lib flattening, sealing with `@signpdf`, certificate page, audit log, templates, API + webhooks, embedded signing |
| [OpenSign](https://github.com/OpenSignLabs/OpenSign) | OTP verification, reminders, completion certificate |
| [DocuSeal](https://github.com/docusealco/docuseal) | Field types, templates with roles, bulk send from CSV |
| [eIDAS regulation](https://digital-strategy.ec.europa.eu/en/policies/eidas-regulation) | SES / AdES / QES levels |
| [ESIGN Act](https://www.fdic.gov/regulations/compliance/manual/10/x-3.1.pdf) / UETA | Consent, attribution, record retention |
| [pdf-lib](https://github.com/Hopding/pdf-lib), [@signpdf](https://github.com/vbuch/node-signpdf), [pyHanko](https://github.com/MatthiasValvekens/pyHanko) | PDF editing, PAdES signing, validation |

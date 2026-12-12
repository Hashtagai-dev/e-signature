# Questionnaire: ask before building

**How to use it:**
- Ask in **one message**, in the person's language. The questions are written for people who
  have never programmed.
- Skip what the request already answers.
- ★ marks the default.
- Record the answers in `specs/000-foundation/spec.md`.

---

**1. Who sends documents for signature?**
- a) ★ Our team (internal use: contracts, HR, sales)
- b) Our customers (a product we sell)

→ b: teams, plans by documents per month (`#saas-starter`).

**2. What documents, mostly?** (employment contracts, sales agreements, NDAs, rental, consent
forms…) and **in which countries** are the signers?

→ Legal level needed (`architecture/security.md`): simple signatures cover most; some
documents need advanced or qualified signatures.

**3. How should signers prove who they are?**
- a) ★ The link sent to their email is enough
- b) Also a code sent by email or SMS
- c) An ID check (document + selfie) or a national digital ID

→ b: OTP. c: an identity provider integration (e.g. Onfido, Veriff, eIDAS QES providers).

**4. Do several people sign the same document?**
- a) ★ Yes, sometimes in a set order
- b) Usually just one

**5. Will you send the same document often** (same text, different names)?
- a) ★ Yes → templates
- b) No

**6. Do other systems need to create or track documents?** (CRM, HR system)
- a) Yes → API + webhooks
- b) ★ No

**7. Should signing happen inside your own website or app?**
- a) Yes → embedded signing
- b) ★ No, our signing page is fine

**8. How long must signed documents be kept?**
- a) ★ 10 years
- b) Other: ___

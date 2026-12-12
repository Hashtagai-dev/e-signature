# Design

The tokens and general rules are in `guides/frontend.md`. This product's specifics:

- **Trust first:** a clean, neutral interface; the sender's logo and name prominent on the
  signing pages; plain-language status text everywhere ("Waiting for Bob", "Completed on 12 Dec
  2026").
- **Recipient colours:** a fixed palette of 8 distinguishable colours (checked for colour
  blindness) for fields and avatars, always paired with the person's initials.
- **Documents:**
  - pages on a light grey canvas with a soft shadow;
  - fields as semi-transparent boxes in the recipient colour with a dashed border while empty,
    solid when filled;
  - required fields marked with an asterisk.
- **Signing page:**
  - a sticky top bar (sender, title, Decline);
  - a sticky bottom `FinishBar` ("3 of 5 fields completed" + Finish);
  - a large "Next field" button that scrolls and focuses.
- **Signature dialog:**
  - a drawing area with a baseline;
  - typed signatures in 3 script fonts;
  - "Clear" and "Apply".
- **Status badges:** Draft (grey), Waiting (amber), Completed (green, check), Declined (red),
  Voided (grey with strike), Expired (grey with clock).

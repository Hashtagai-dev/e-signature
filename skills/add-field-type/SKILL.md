---
name: add-field-type
description: Add a new field type to the e-signature editor and signing flow (e.g. dropdown, radio group, number, phone, attachment request, stamp) - data and validation, editor placement and properties, signer input, flattening onto the final PDF, audit details, tests.
---

# Add a signature field type

1. **Type:** add it to `FieldType` and the `fields.type` CHECK. Define the value format (string)
   and its validation (e.g. a dropdown value must be one of the options stored in the field
   properties).
2. **Editor:**
   - a toolbox chip;
   - a default size;
   - a `FieldProperties` section for its settings;
   - `fieldProblems` rules if any.
3. **Signer input:**
   - a `FieldInput` variant (accessible, mobile-friendly);
   - validation messages;
   - autosave through `PUT /sign/:token/fields/:id`;
   - the server validates by type.
4. **Flattening:** how `packages/pdf` draws it at `toPdfRect` (font size fitting, multi-line
   text, images for attachments as a link on the certificate page instead).
5. **Audit:** `field_filled` details (field id + type; never the full value for sensitive
   types).
6. **Tests:**
   - validation;
   - the order/permission checks still apply;
   - flattening (render the output PDF page to PNG and compare with a reference image).

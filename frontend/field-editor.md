# Field editor

```
FieldEditor                 owns the fields store (signals): fields, selection, current recipient, undo
├── FieldToolbox            field types as draggable chips, coloured by the selected recipient
├── RecipientSelect         which recipient new fields belong to (colour legend)
├── DocumentCanvas          scrollable pages (zoom 50–200 %)
│   └── EditorPage          page image + FieldLayer
│       └── PlacedField     positioned by % (left/top/width/height); drag to move, handles to resize; type icon + recipient colour
├── FieldProperties         side panel: recipient, required, label/placeholder, date format, font size
└── PageThumbnails          jump to page; badge with the number of fields per page
```

**Rules:**
- **Positions are stored in % of the page** (`examples/fields.ts`). Dragging converts pixels →
  % using the rendered page size; snapping to a 0.5 % grid; keyboard arrows move by 0.5 % (Shift
  = 2 %).
- **Default sizes per type** (signature 30 × 5 %, initials 10 × 4 %, date 18 × 3 %, checkbox 3 ×
  2 %).
- **Copy/paste** fields; **"Copy to all pages"** for initials.
- **Problems** (`fieldProblems`) shown live: a signer without a signature field, fields outside
  the page.
- **Accessibility:** every placed field is a focusable element with a label ("Signature for Ana
  Silva, page 2"); a list view of the fields as an alternative to dragging.

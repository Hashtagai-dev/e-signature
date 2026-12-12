// Reference: fields are placed in the editor as percentages of the page, so they stay right at any zoom
// and on any screen. Only when the final PDF is written are they converted to PDF points
// (PDF origin is bottom-left; the screen's is top-left).
export type FieldType = 'signature' | 'initials' | 'date_signed' | 'name' | 'email' | 'text' | 'checkbox';

export interface Field {
  id: string;
  recipientId: string;
  type: FieldType;
  page: number;                         // 1-based
  x: number; y: number;                 // top-left corner, 0..100 (% of page width / height)
  width: number; height: number;        // 0..100
  required: boolean;
}

export interface PageSize { width: number; height: number }     // PDF points (1/72 inch)

export function toPdfRect(field: Field, page: PageSize) {
  const width = (field.width / 100) * page.width;
  const height = (field.height / 100) * page.height;
  return {
    x: (field.x / 100) * page.width,
    y: page.height - (field.y / 100) * page.height - height,  // flip the vertical axis
    width,
    height,
  };
}

/** `recipientIds`: everyone who may own fields; `signerIds`: those who must sign (approvers and viewers don't). */
export function fieldProblems(fields: Field[], pageCount: number, recipientIds: Set<string>, signerIds: Set<string>): string[] {
  const problems: string[] = [];
  for (const field of fields) {
    if (field.page < 1 || field.page > pageCount) problems.push(`${field.id}: page ${field.page} does not exist`);
    if (field.x < 0 || field.y < 0 || field.x + field.width > 100 || field.y + field.height > 100) problems.push(`${field.id}: outside the page`);
    if (!recipientIds.has(field.recipientId)) problems.push(`${field.id}: assigned to nobody`);
  }
  for (const recipientId of signerIds) {
    // every signer needs at least one signature field, or "signing" would mean nothing
    if (!fields.some((field) => field.recipientId === recipientId && field.type === 'signature')) problems.push(`${recipientId}: has no signature field`);
  }
  return problems;
}

/** Before "Finish": every required field of this recipient has a value. */
export function missingRequired(fields: Field[], recipientId: string, values: Record<string, string | boolean | undefined>): string[] {
  return fields
    .filter((field) => field.recipientId === recipientId && field.required && field.type !== 'date_signed')
    .filter((field) => values[field.id] === undefined || values[field.id] === '' || values[field.id] === false)
    .map((field) => field.id);
}

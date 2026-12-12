// Reference: who may act now? Recipients with the same order number sign in parallel; a higher number waits
// until everyone before has finished. Viewers ("CC") never block; a decline stops the whole document.
export type Role = 'signer' | 'approver' | 'viewer';
export type RecipientStatus = 'pending' | 'opened' | 'signed' | 'approved' | 'declined';

export interface Recipient { id: string; role: Role; order: number; status: RecipientStatus }

export type DocumentState = 'in_progress' | 'completed' | 'declined';

const isDone = (recipient: Recipient) => recipient.role === 'viewer' || recipient.status === 'signed' || recipient.status === 'approved';

export function documentState(recipients: Recipient[]): DocumentState {
  if (recipients.some((recipient) => recipient.status === 'declined')) return 'declined';
  return recipients.every(isDone) ? 'completed' : 'in_progress';
}

/** Recipients who can open and complete their part right now (and should get the "your turn" email). */
export function activeRecipients(recipients: Recipient[]): Recipient[] {
  if (documentState(recipients) !== 'in_progress') return [];
  const waiting = recipients.filter((recipient) => !isDone(recipient));
  const currentOrder = Math.min(...waiting.map((recipient) => recipient.order));
  return waiting.filter((recipient) => recipient.order === currentOrder);
}

export function canAct(recipients: Recipient[], recipientId: string): boolean {
  return activeRecipients(recipients).some((recipient) => recipient.id === recipientId);
}

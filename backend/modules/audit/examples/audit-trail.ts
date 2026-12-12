// Reference: an append-only audit trail where each event includes the hash of the previous one.
// Changing or deleting any past event breaks every hash after it, which verifyChain detects.
import { createHash } from 'node:crypto';

export interface AuditEvent {
  documentId: string;
  sequence: number;                   // 1, 2, 3… per document
  type: 'created' | 'sent' | 'opened' | 'field_filled' | 'signed' | 'declined' | 'completed' | 'reminder_sent' | 'voided';
  actor: string;                      // "user:<id>" | "recipient:<id>" | "system"
  at: string;                         // ISO timestamp from the server clock
  details: Record<string, string>;    // e.g. { ipCountry: 'PT', userAgent: '…', documentSha256: '…' }
  previousHash: string;
  hash: string;
}

const GENESIS = '0'.repeat(64);

export function hashEvent(event: Omit<AuditEvent, 'hash'>): string {
  // Stable key order, so the same event always produces the same hash.
  const canonical = JSON.stringify([event.documentId, event.sequence, event.type, event.actor, event.at, sortKeys(event.details), event.previousHash]);
  return createHash('sha256').update(canonical).digest('hex');
}

export function appendEvent(chain: AuditEvent[], next: Omit<AuditEvent, 'sequence' | 'previousHash' | 'hash'>): AuditEvent {
  const previous = chain.at(-1);
  const draft = { ...next, sequence: (previous?.sequence ?? 0) + 1, previousHash: previous?.hash ?? GENESIS };
  return { ...draft, hash: hashEvent(draft) };
}

export function verifyChain(chain: AuditEvent[]): { valid: true } | { valid: false; brokenAt: number } {
  let previousHash = GENESIS;
  for (const [index, event] of chain.entries()) {
    const { hash, ...rest } = event;
    if (event.sequence !== index + 1 || event.previousHash !== previousHash || hashEvent(rest) !== hash) {
      return { valid: false, brokenAt: event.sequence };
    }
    previousHash = hash;
  }
  return { valid: true };
}

function sortKeys(record: Record<string, string>): Array<[string, string]> {
  return Object.entries(record).sort(([a], [b]) => a.localeCompare(b));
}

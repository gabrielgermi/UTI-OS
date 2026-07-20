import { onDocumentCreated } from 'firebase-functions/v2/firestore';
import type { DomainEvent } from '@uti-os/shared';

/**
 * Handler genérico para eventos de domínio.
 * Etapa 2+: rotear para consumers (dashboard sync, alertas, IA).
 */
export const onDomainEventCreated = onDocumentCreated(
  'tenants/{tenantId}/events/{eventId}',
  async (event) => {
    const data = event.data?.data() as DomainEvent | undefined;
    if (!data) return;

    console.log(JSON.stringify({
      severity: 'INFO',
      type: 'domain_event',
      eventType: data.type,
      tenantId: data.tenantId,
      resourceId: data.resourceId,
    }));

    // Future: route to consumers based on data.type
  }
);

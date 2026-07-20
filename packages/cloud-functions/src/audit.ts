import type { AuditAction } from '@uti-os/shared';

export interface AuditEntry {
  tenantId: string;
  userId?: string;
  unitId?: string;
  action: AuditAction;
  resourceType: string;
  resourceId?: string;
  metadata?: Record<string, unknown>;
  ipAddress?: string;
  userAgent?: string;
}

/**
 * Registra evento de auditoria.
 * Etapa 2: persistir em PostgreSQL via connection pool.
 * Por ora: log estruturado para Cloud Logging.
 */
export async function logAudit(entry: AuditEntry): Promise<void> {
  const record = {
    ...entry,
    timestamp: new Date().toISOString(),
    service: 'uti-os',
  };

  console.log(JSON.stringify({ severity: 'INFO', type: 'audit', ...record }));
}

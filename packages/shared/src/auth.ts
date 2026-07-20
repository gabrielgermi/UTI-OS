/** Auth types — Etapa 2 */

export type AuthLevel = 'anonymous' | 'authenticated' | 'verified';

export interface AuthUser {
  id: string;
  tenantId: string;
  email: string;
  fullName: string;
  roleSlug: string;
  roleName: string;
  permissions: string[];
  unitIds: string[];
}

export interface UnitPublic {
  id: string;
  tenantId: string;
  name: string;
  slug: string;
  type: string;
  floor?: string;
  bedCapacity: number;
  displayOrder: number;
  occupiedBeds?: number;
}

export interface AuthSession {
  user: AuthUser;
  unitId?: string;
  unitSlug?: string;
  authLevel: AuthLevel;
  verifiedUntil?: string;
  expiresAt: string;
}

/** Ações que exigem PIN/re-auth mesmo com sessão ativa */
export const SENSITIVE_PERMISSIONS = [
  'patients:transfer',
  'medications:prescribe',
  'shift_handoff:sign',
  'admin:users',
  'admin:settings',
  'audit:view',
] as const;

export type SensitivePermission = (typeof SENSITIVE_PERMISSIONS)[number];

export interface PinLoginRequest {
  email: string;
  pin: string;
  unitId?: string;
  unitSlug?: string;
}

export interface PinVerifyRequest {
  pin: string;
}

export interface AuditRequest {
  action: string;
  resourceType: string;
  resourceId?: string;
  unitId?: string;
  metadata?: Record<string, unknown>;
}

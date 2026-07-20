// ============================================================
// Core entity types — UTI OS
// ============================================================

export type TenantStatus = 'active' | 'suspended' | 'trial';
export type UnitType = 'uti' | 'uco' | 'enfermaria' | 'other';
export type UserStatus = 'active' | 'inactive' | 'pending';
export type BedStatus = 'available' | 'occupied' | 'blocked' | 'maintenance';
export type PatientStatus = 'admitted' | 'transfer_pending' | 'discharged' | 'deceased';
export type AuditAction = 'create' | 'read' | 'update' | 'delete' | 'login' | 'logout' | 'export' | 'transfer';

export interface Tenant {
  id: string;
  name: string;
  slug: string;
  status: TenantStatus;
  settings: Record<string, unknown>;
}

export interface Unit {
  id: string;
  tenantId: string;
  name: string;
  slug: string;
  type: UnitType;
  floor?: string;
  bedCapacity: number;
  isActive: boolean;
  displayOrder: number;
}

export interface User {
  id: string;
  tenantId: string;
  firebaseUid?: string;
  email: string;
  fullName: string;
  roleId: string;
  status: UserStatus;
}

export interface Bed {
  id: string;
  unitId: string;
  code: string;
  status: BedStatus;
  room?: string;
}

export interface Patient {
  id: string;
  tenantId: string;
  currentUnitId?: string;
  currentBedId?: string;
  medicalRecord?: string;
  fullName: string;
  status: PatientStatus;
  allergies: string[];
}

export interface AuditLog {
  id: string;
  tenantId: string;
  userId?: string;
  unitId?: string;
  action: AuditAction;
  resourceType: string;
  resourceId?: string;
  metadata: Record<string, unknown>;
  createdAt: string;
}

// Session context — unidade ativa na sessão
export interface SessionContext {
  tenantId: string;
  unitId: string;
  unitName: string;
  userId?: string;
  role?: string;
}

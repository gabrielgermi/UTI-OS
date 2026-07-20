import type { Unit } from './types';

/** Unidades padrão do sistema — seed inicial */
export const DEFAULT_UNITS: Pick<Unit, 'name' | 'slug' | 'type' | 'displayOrder'>[] = [
  { name: 'UTI Cardio', slug: 'uti-cardio', type: 'uti', displayOrder: 1 },
  { name: 'UTI Neuro', slug: 'uti-neuro', type: 'uti', displayOrder: 2 },
  { name: 'UCO Térreo', slug: 'uco-terreo', type: 'uco', displayOrder: 3 },
  { name: 'UCO Primeiro Andar', slug: 'uco-1-andar', type: 'uco', displayOrder: 4 },
  { name: 'Clínica de Enfermaria', slug: 'clinica-enfermaria', type: 'enfermaria', displayOrder: 5 },
];

export const APP_NAME = 'UTI OS';

export const SESSION_TIMEOUT_MS = 5 * 60 * 1000; // 5 min inatividade → re-verificação
export const SESSION_DURATION_MS = 8 * 60 * 60 * 1000; // 8 horas turno
export const PIN_VERIFICATION_MS = 15 * 60 * 1000; // 15 min PIN válido
export const MAX_PIN_ATTEMPTS = 5;
export const PIN_LOCK_DURATION_MS = 15 * 60 * 1000; // 15 min bloqueio

export const DEMO_TENANT_SLUG = 'hospital-demo';

export const SESSION_COOKIE = 'uti-os-session';

export const UNIT_COLORS: Record<string, string> = {
  'uti-cardio': '#EF4444',
  'uti-neuro': '#8B5CF6',
  'uco-terreo': '#0EA5E9',
  'uco-1-andar': '#06B6D4',
  'clinica-enfermaria': '#10B981',
};

export const ROLES = {
  ADMIN: 'admin',
  MEDICO: 'medico',
  ENFERMEIRO: 'enfermeiro',
  TECNICO: 'tecnico',
  GESTOR: 'gestor',
} as const;

export const PERMISSIONS = {
  DASHBOARD_VIEW: 'dashboard:view',
  PATIENTS_VIEW: 'patients:view',
  PATIENTS_CREATE: 'patients:create',
  PATIENTS_UPDATE: 'patients:update',
  PATIENTS_TRANSFER: 'patients:transfer',
  SHIFT_VIEW: 'shift_handoff:view',
  SHIFT_CREATE: 'shift_handoff:create',
  SHIFT_SIGN: 'shift_handoff:sign',
  MEDICATIONS_VIEW: 'medications:view',
  MEDICATIONS_PRESCRIBE: 'medications:prescribe',
  EXAMS_VIEW: 'exams:view',
  EXAMS_UPLOAD: 'exams:upload',
  ADMIN_USERS: 'admin:users',
  ADMIN_SETTINGS: 'admin:settings',
  AUDIT_VIEW: 'audit:view',
} as const;

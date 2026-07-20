/** Event types — arquitetura orientada a eventos (ADR-004) */

export const EVENT_TYPES = {
  PATIENT_ADMITTED: 'patient.admitted',
  PATIENT_DISCHARGED: 'patient.discharged',
  PATIENT_TRANSFERRED: 'patient.transferred',
  PATIENT_TRANSFER_REQUESTED: 'patient.transfer_requested',
  PATIENT_TRANSFER_ACCEPTED: 'patient.transfer_accepted',
  PATIENT_TRANSFER_REJECTED: 'patient.transfer_rejected',
  SHIFT_CREATED: 'shift.created',
  SHIFT_SIGNED: 'shift.signed',
  EXAM_UPLOADED: 'exam.uploaded',
  EXAM_INTERPRETED: 'exam.interpreted',
  ALERT_TRIGGERED: 'alert.triggered',
  ALERT_ACKNOWLEDGED: 'alert.acknowledged',
  DEVICE_INSTALLED: 'device.installed',
  DEVICE_REMOVED: 'device.removed',
  USER_LOGIN: 'user.login',
  USER_LOGOUT: 'user.logout',
} as const;

export type EventType = (typeof EVENT_TYPES)[keyof typeof EVENT_TYPES];

export interface DomainEvent<T = Record<string, unknown>> {
  id: string;
  type: EventType;
  tenantId: string;
  unitId?: string;
  resourceType: string;
  resourceId: string;
  payload: T;
  timestamp: string;
  userId?: string;
  correlationId?: string;
}

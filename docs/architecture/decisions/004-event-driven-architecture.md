# ADR 004: Arquitetura orientada a eventos

## Status
Aceito

## Contexto
Módulos (dashboard, alertas, IA, transferência, NAS) precisam reagir a mudanças clínicas sem acoplamento direto.

## Decisão
- Cloud Functions como event handlers
- Firestore triggers para eventos realtime
- PostgreSQL NOTIFY ou polling para sync
- Eventos nomeados: `patient.admitted`, `patient.transferred`, `shift.created`, `exam.uploaded`, `alert.triggered`

## Estrutura de evento

```json
{
  "id": "uuid",
  "type": "patient.transferred",
  "tenantId": "uuid",
  "unitId": "uuid",
  "resourceType": "patient",
  "resourceId": "uuid",
  "payload": {},
  "timestamp": "ISO8601",
  "userId": "uuid"
}
```

## Consequências
- (+) Módulos desacoplados e testáveis
- (+) Fácil adicionar novos consumers (IA, alertas, dashboard)
- (-) Debugging distribuído — mitigar com correlation IDs e structured logging

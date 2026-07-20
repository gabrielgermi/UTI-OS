# Schema do Banco de Dados — UTI OS

PostgreSQL 16 — source of truth para dados críticos.

## Diagrama ER (Etapa 1)

```mermaid
erDiagram
    tenants ||--o{ units : has
    tenants ||--o{ users : has
    tenants ||--o{ roles : has
    tenants ||--o{ patients : has
    tenants ||--o{ audit_logs : has

    units ||--o{ beds : has
    units ||--o{ user_unit_assignments : assigned

    users ||--o{ user_unit_assignments : works_in
    users }o--|| roles : has

    roles ||--o{ role_permissions : has
    permissions ||--o{ role_permissions : granted

    patients }o--o| units : current_unit
    patients }o--o| beds : current_bed
    patients ||--o{ patient_unit_history : history

    users ||--o{ patient_unit_history : transferred
```

## Tabelas

| Tabela | Descrição | Etapa |
|--------|-----------|-------|
| `tenants` | Hospitais (multi-tenant) | 1 |
| `units` | Unidades (UTI, UCO, Enfermaria) | 1 |
| `roles` | Papéis RBAC | 1 |
| `permissions` | Permissões granulares | 1 |
| `role_permissions` | N:N roles ↔ permissions | 1 |
| `users` | Profissionais de saúde | 1 |
| `user_unit_assignments` | Profissional ↔ unidade | 1 |
| `beds` | Leitos por unidade | 1 |
| `patients` | Pacientes (core) | 1 |
| `patient_unit_history` | Histórico de transferências | 1 (prep Etapa 7) |
| `audit_logs` | Auditoria LGPD (imutável) | 1 |

## Índices principais

- `tenants(slug)` — lookup por hospital
- `units(tenant_id, is_active)` — listagem de unidades
- `patients(current_unit_id, status)` — pacientes da unidade
- `audit_logs(tenant_id, created_at DESC)` — trilha de auditoria
- `beds(unit_id, status)` — leitos disponíveis

## Convenções

- **PK**: UUID v4 (`uuid_generate_v4()`)
- **Soft delete**: `deleted_at TIMESTAMPTZ` onde aplicável
- **Timestamps**: `created_at`, `updated_at` com trigger automático
- **Multi-tenant**: `tenant_id` NOT NULL em todas tabelas de negócio
- **JSONB**: campos flexíveis (`settings`, `metadata`, `allergies`)

## Migrations

```bash
database/migrations/001_initial_schema.sql  # Schema base
database/seeds/001_demo_tenant.sql        # Hospital demo + unidades
```

## Próximas tabelas (Etapas 2–14)

| Etapa | Tabelas |
|-------|---------|
| 5 | `diagnoses`, `patient_timeline_events`, `patient_scales` |
| 6 | `shift_handoffs`, `shift_handoff_items` |
| 7 | `transfer_requests`, `transfer_packages` |
| 8 | `team_assignments`, `nas_scores` |
| 9 | `devices`, `ventilation_settings`, `hemodialysis_sessions` |
| 10 | `medications`, `medication_administrations`, `cultures` |
| 11 | `wound_dressings` |
| 12 | `exams`, `exam_results`, `exam_interpretations` |
| 13 | `checklists`, `checklist_items`, `electrolyte_orders` |

## Segurança

- Row Level Security habilitado (policies na Etapa 2)
- CPF armazenado como hash (`cpf_hash`)
- `audit_logs` append-only (sem UPDATE/DELETE)

## Comandos

```bash
docker compose up -d          # Sobe PostgreSQL
npm run db:migrate            # Aplica migrations
npm run db:seed               # Insere dados demo
```

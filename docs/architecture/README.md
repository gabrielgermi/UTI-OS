# Arquitetura — UTI OS

## Visão geral

Plataforma SaaS multi-tenant para gestão inteligente de UTIs, com arquitetura híbrida:

- **FlutterFlow** — app assistencial (tablet/mobile, campo)
- **Next.js** — administração, dashboards web, módulos complexos (NAS drag-and-drop)
- **PostgreSQL** — dados relacionais, auditoria, RBAC, relatórios
- **Firestore** — realtime (dashboard, alertas, presença)
- **Cloud Functions** — lógica de negócio, IA, eventos
- **Vertex AI / Gemini** — passagem de plantão, exames, chat clínico

## Diagramas C4

- [Nível 1 — Contexto](./c4-context.md)
- [Nível 2 — Containers](./c4-containers.md)

## Decisões arquiteturais (ADRs)

| ADR | Título | Status |
|-----|--------|--------|
| [001](./decisions/001-multi-tenant-postgresql.md) | Multi-tenant com PostgreSQL + RLS | Aceito |
| [002](./decisions/002-hybrid-firestore-postgresql.md) | Firestore para realtime, PostgreSQL para dados críticos | Aceito |
| [003](./decisions/003-unit-first-flow.md) | Fluxo unit-first sem login inicial | Aceito |
| [004](./decisions/004-event-driven-architecture.md) | Arquitetura orientada a eventos | Aceito |

## Princípios

1. **Multi-tenant desde o dia 1** — `tenant_id` em toda entidade
2. **Auditoria imutável** — append-only em `audit_logs`
3. **Versionamento clínico** — nunca sobrescrever dados clínicos
4. **Human-in-the-loop para IA** — toda saída de IA exige revisão
5. **Offline-first no tablet** — Firestore persistence + sync
6. **LGPD by design** — criptografia, mínimo privilégio, retention policies

## Ambientes

| Ambiente | Propósito |
|----------|-----------|
| `development` | Local (Docker + emulators) |
| `staging` | Homologação hospital |
| `production` | Produção multi-hospital |

## Segurança

- Firebase Auth + custom claims (`tenant_id`, `role`, `units[]`)
- Row Level Security no PostgreSQL
- Criptografia em trânsito (TLS) e em repouso
- Logs de auditoria para todo acesso a dados sensíveis
- Backup diário PostgreSQL + Firestore export

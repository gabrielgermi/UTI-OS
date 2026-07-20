# Etapa 1 — Arquitetura, Infraestrutura e DevOps

**Status:** ✅ Concluída (fundação)  
**Projeto:** `C:\Users\Godoy\Projects\uti-os`

---

## 1. Objetivo

Estabelecer a base técnica enterprise do UTI OS: monorepo, arquitetura híbrida, schema PostgreSQL multi-tenant, design system, Firebase config, CI/CD e protótipo do fluxo unit-first — tudo pronto para as 13 etapas seguintes sem retrabalho.

## 2. Benefício para o hospital

- Infraestrutura preparada para **centenas de hospitais** (multi-tenant)
- Auditoria LGPD desde o dia 1
- Ambientes separados (dev/staging/prod)
- Decisões arquiteturais documentadas (ADRs) — reduz dívida técnica
- Deploy automatizado via CI

## 3. Benefício para enfermagem

- Protótipo funcional do fluxo **seleção de unidade → dashboard** (2 toques)
- Dark mode padrão — conforto visual em plantões noturnos
- Design tokens otimizados para tablet (modo plantão)

## 4. Benefício para gestores

- Base para dashboards em tempo real (Firestore + PostgreSQL)
- Schema preparado para indicadores e relatórios SQL
- Trilha de auditoria para compliance

## 5. Fluxo do usuário (protótipo Etapa 1)

```
1. Abrir app/web → Tela de seleção de unidade
2. Clicar em unidade (ex: UTI Cardio)
3. Redirecionado ao dashboard da unidade (placeholder)
4. Botão "Trocar unidade" retorna à seleção
```

## 6. Regras de negócio

- Unidades padrão fixas no seed (5 unidades)
- Cada hospital (tenant) pode customizar unidades futuramente
- Sessão de unidade persistida em `sessionStorage` (web) / `FFAppState` (FlutterFlow)
- Auth não exigida na Etapa 1 (implementação Etapa 2)

## 7. Banco de dados

Ver [schema.md](../database/schema.md).

**Tabelas criadas:** tenants, units, roles, permissions, role_permissions, users, user_unit_assignments, beds, patients, patient_unit_history, audit_logs.

**Seed:** Hospital Demo + 5 unidades + 12 leitos UTI Cardio + roles + permissões.

## 8. APIs necessárias

| Endpoint | Status | Descrição |
|----------|--------|-----------|
| `GET /health` | ✅ | Health check Cloud Functions |
| `GET /api/units` | Etapa 2 | Listar unidades |
| `POST /api/audit` | Etapa 2 | Auditoria |
| Firestore listeners | Etapa 4 | Dashboard realtime |

## 9. Arquitetura

Ver [architecture/README.md](../architecture/README.md).

**Stack:** FlutterFlow + Next.js + PostgreSQL + Firestore + Cloud Functions + Vertex AI.

**ADRs:** 001 (multi-tenant), 002 (híbrido), 003 (unit-first), 004 (event-driven).

## 10. Componentes criados

| Componente | Path |
|------------|------|
| Monorepo root | `package.json`, workspaces |
| Shared types | `packages/shared/` |
| Web admin | `packages/web-admin/` |
| Cloud Functions | `packages/cloud-functions/` |
| UnitSelector | `packages/web-admin/src/components/UnitSelector.tsx` |
| ThemeProvider | `packages/web-admin/src/components/ThemeProvider.tsx` |
| Dashboard placeholder | `packages/web-admin/src/app/dashboard/[unitSlug]/` |

## 11. Interface

- Tela de seleção: grid de cards por unidade com cor identificadora
- Dashboard: header + placeholder de widgets + toggle dark/light
- Design minimalista, profissional, hospital-grade

## 12. Responsividade

- Grid adaptativo: 1 coluna (mobile) → 2-3 colunas (tablet/desktop)
- Cards com área de toque ampla (48px+ icons)
- Breakpoints definidos em `design-system/tokens/spacing.json`

## 13. Casos de uso

| ID | Caso | Resultado esperado |
|----|------|-------------------|
| UC-01 | Profissional abre app | Vê seleção de unidades |
| UC-02 | Seleciona UTI Cardio | Dashboard da UTI Cardio |
| UC-03 | Clica "Trocar unidade" | Volta à seleção |
| UC-04 | Alterna dark/light | Tema persiste no localStorage |
| UC-05 | Dev roda migrations | Schema criado no PostgreSQL |

## 14. Permissões

RBAC modelado no banco (roles + permissions + role_permissions). Enforcement na Etapa 2 via Firebase custom claims + middleware.

## 15. Integração com IA

Preparação: event types definidos em `packages/shared/src/events.ts`. Pipeline de IA será implementado nas Etapas 6, 12 e 14.

## 16. Melhorias futuras

- [ ] Supabase como managed PostgreSQL + RLS nativo
- [ ] Sentry para observability
- [ ] Terraform/Pulumi para infra as code
- [ ] Feature flags (LaunchDarkly ou Firebase Remote Config)
- [ ] E2E tests (Playwright)

## 17. Possíveis riscos

| Risco | Mitigação |
|-------|-----------|
| Git não instalado no ambiente | Instalar Git for Windows |
| Sync Firestore ↔ PostgreSQL | ADR-002 + event handlers |
| FlutterFlow limitações UX | Next.js para módulos complexos |

## 18. Escalabilidade

- PostgreSQL: RLS + índices + particionamento audit_logs por mês
- Firestore: agregações pré-calculadas (não raw listeners em escala)
- Redis: cache de dashboard widgets
- Cloud Run: auto-scaling para APIs pesadas (IA, OCR)
- Multi-region: Firebase + Cloud SQL replica (futuro)

## 19. Como implementar em FlutterFlow

Ver [flutterflow/README.md](../../flutterflow/README.md).

1. Criar projeto FlutterFlow
2. Conectar Firebase deste repo
3. Replicar UnitSelectionPage com tokens do design system
4. Custom Action `selectUnit()` → persistir unidade → navegar

## 20. Como implementar em Firebase

1. `firebase init` no diretório `firebase/`
2. Deploy rules: `firebase deploy --only firestore:rules,storage:rules`
3. Deploy functions: `npm run build --workspace=@uti-os/cloud-functions && firebase deploy --only functions`
4. Emulators locais: `firebase emulators:start`
5. Custom claims (Etapa 2): Cloud Function onUserCreate → set `tenant_id`, `role`, `units[]`

---

## Entregáveis desta etapa

- [x] Monorepo com workspaces
- [x] Docker Compose (PostgreSQL + Redis)
- [x] Schema PostgreSQL v1 + seeds
- [x] 4 ADRs documentados
- [x] Diagramas C4 (contexto + containers)
- [x] Design System tokens (Dark/Light)
- [x] Firebase rules (Firestore + Storage)
- [x] Cloud Functions skeleton (health, audit, events)
- [x] Next.js web-admin com fluxo unit-first
- [x] Package shared (types, constants, events)
- [x] CI GitHub Actions
- [x] Documentação completa

## Próxima etapa

**Etapa 2 — Multi-unidade, fluxo inicial e autenticação:**
- Firebase Auth com custom claims
- Auth contextual (PIN/biometria)
- API `/api/units`
- Sincronização PostgreSQL → Firestore (public_config)
- Proteção de rotas sensíveis

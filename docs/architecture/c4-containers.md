# C4 — Nível 2: Diagrama de Containers

```mermaid
C4Container
    title UTI OS — Containers

    Person(user, "Profissional de Saúde")

    Container(flutterflow, "App Assistencial", "FlutterFlow", "Tablet/mobile — campo, passagem, curativos")
    Container(webadmin, "Web Admin", "Next.js + React", "Dashboards, admin, NAS, relatórios")
    Container(functions, "Cloud Functions", "Node.js / TypeScript", "API, eventos, IA, transferências")
    Container(firestore, "Firestore", "NoSQL", "Realtime: alertas, dashboard, presença")
    Container(postgres, "PostgreSQL", "SQL", "Dados críticos, RBAC, auditoria, pacientes")
    Container(storage, "Firebase Storage", "Object Storage", "PDFs, fotos de curativos")
    Container(auth, "Firebase Auth", "Identity", "Autenticação e custom claims")
    Container(vertex, "Vertex AI", "ML/AI", "Gemini — passagem, exames, chat")
    Container(redis, "Redis", "Cache", "Agregações dashboard, sessões")

    Rel(user, flutterflow, "Usa", "HTTPS")
    Rel(user, webadmin, "Usa", "HTTPS")
    Rel(flutterflow, auth, "Autentica", "SDK")
    Rel(flutterflow, firestore, "Realtime", "SDK")
    Rel(flutterflow, functions, "API calls", "HTTPS")
    Rel(webadmin, functions, "API calls", "HTTPS")
    Rel(webadmin, postgres, "Queries", "SQL via API")
    Rel(functions, postgres, "Read/Write", "SQL")
    Rel(functions, firestore, "Sync events", "Admin SDK")
    Rel(functions, storage, "Upload/Download", "Admin SDK")
    Rel(functions, vertex, "IA requests", "HTTPS")
    Rel(functions, redis, "Cache", "TCP")
    Rel(firestore, functions, "Triggers", "Events")
```

## Responsabilidades por container

### FlutterFlow App
- Seleção de unidade (tela inicial)
- Dashboard da unidade (mobile)
- Pacientes, passagem, curativos, checklist
- Offline-first com Firestore persistence

### Next.js Web Admin
- Administração (usuários, permissões, config)
- Dashboard war room (TV)
- Distribuição NAS (drag-and-drop)
- Relatórios e indicadores gerenciais

### Cloud Functions
- API REST/GraphQL para operações críticas
- Triggers Firestore → PostgreSQL sync
- Pipeline de IA (passagem, exames)
- Transferência inter-unidades
- Auditoria centralizada

### PostgreSQL
- Source of truth para dados clínicos
- RBAC, multi-tenant, auditoria
- Relatórios e indicadores

### Firestore
- Dashboard em tempo real (listeners)
- Alertas push
- Presença de profissionais no plantão
- Cache de agregações recentes

## Fluxo de dados — exemplo: Transferência

```
1. Médico inicia transferência (FlutterFlow)
2. Cloud Function valida permissão + cria transfer_request (PostgreSQL)
3. Function empacota snapshot clínico (PostgreSQL + Storage)
4. Firestore notifica unidade destino (listener realtime)
5. Médico receptor aceita (FlutterFlow)
6. Function atualiza patient.current_unit_id + bed (PostgreSQL)
7. Firestore atualiza dashboard de ambas unidades
8. audit_logs registra operação completa
```

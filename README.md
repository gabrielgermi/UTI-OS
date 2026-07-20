# UTI OS

**Sistema Operacional Inteligente para Gestão de UTI** — plataforma SaaS Enterprise para hospitais.

## Visão

Centralizar a rotina da UTI, reduzir burocracia, melhorar segurança do paciente e apoiar decisões clínicas com IA.

## Stack

| Camada | Tecnologia |
|--------|------------|
| App assistencial (tablet/mobile) | FlutterFlow |
| Web admin / dashboards | Next.js 14 + TypeScript |
| Auth & realtime | Firebase Authentication + Firestore |
| Dados relacionais | PostgreSQL (Supabase) |
| Backend | Cloud Functions + Cloud Run |
| IA | Vertex AI / Gemini API |
| Infra local | Docker Compose |

## Estrutura do monorepo

```
uti-os/
├── packages/
│   ├── shared/           # Tipos, constantes, design tokens
│   ├── web-admin/        # Next.js — administração e dashboards web
│   └── cloud-functions/  # Firebase Cloud Functions
├── database/
│   ├── migrations/       # Schema PostgreSQL versionado
│   └── seeds/            # Dados iniciais (unidades, roles)
├── firebase/             # Rules, indexes, emulators
├── design-system/        # Tokens de design (Dark/Light)
├── docs/                 # Arquitetura, ADRs, especificações
└── flutterflow/          # Referência e integração FlutterFlow
```

## Unidades padrão

- UTI Cardio
- UTI Neuro
- UCO Térreo
- UCO Primeiro Andar
- Clínica de Enfermaria

## Fluxo inicial

1. Seleção da unidade (sem login como primeira tela)
2. Dashboard da unidade selecionada
3. Autenticação contextual para ações sensíveis

## Desenvolvimento local

### Pré-requisitos

- Node.js 20+
- Docker Desktop
- Firebase CLI (`npm i -g firebase-tools`)

### Subir infraestrutura

```bash
docker compose up -d
```

### Instalar dependências

```bash
npm install
```

### Variáveis de ambiente

```bash
cp .env.example .env
```

### Migrations

```bash
npm run db:migrate
npm run db:seed
```

### Web admin

```bash
npm run dev:web
```

Acesse: http://localhost:3000

## Roadmap

| Etapa | Módulo | Status |
|-------|--------|--------|
| 1 | Arquitetura, Infraestrutura e DevOps | 🟡 Em andamento |
| 2 | Multi-unidade, fluxo inicial e auth | ⚪ Pendente |
| 3 | Administração, usuários e permissões | ⚪ Pendente |
| ... | ... | ... |

## Documentação

- [Arquitetura](./docs/architecture/README.md)
- [Schema do banco](./docs/database/schema.md)
- [Etapa 1 — Fundação](./docs/etapas/etapa-01-fundacao.md)
- [ADRs](./docs/architecture/decisions/)

## Licença

Proprietário — todos os direitos reservados.

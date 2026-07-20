# ADR 002: Firestore para realtime, PostgreSQL para dados críticos

## Status
Aceito

## Contexto
Dashboard precisa de atualização em tempo real (< 1s). Dados clínicos precisam de integridade relacional, auditoria e relatórios SQL.

## Decisão
Arquitetura híbrida:
- **PostgreSQL**: pacientes, usuários, permissões, auditoria, transferências, prescrições
- **Firestore**: agregações de dashboard, alertas ativos, presença, cache de widgets
- **Cloud Functions**: sincronizam PostgreSQL → Firestore em eventos

## Consequências
- (+) Dashboard ultra-rápido com listeners nativos
- (+) Integridade relacional preservada
- (-) Complexidade de sync e eventual consistency
- (-) Custo Firestore em escala — mitigar com agregações pré-calculadas

## Regra
PostgreSQL é sempre a fonte da verdade. Firestore é projeção read-optimized.

# ADR 001: Multi-tenant com PostgreSQL + Row Level Security

## Status
Aceito

## Contexto
O UTI OS será vendido para centenas de hospitais. Cada hospital (tenant) possui múltiplas unidades. Dados clínicos exigem isolamento rigoroso.

## Decisão
- Usar PostgreSQL como source of truth relacional
- `tenant_id` em todas as tabelas de negócio
- Row Level Security (RLS) via Supabase ou application layer
- Soft delete (`deleted_at`) em entidades principais

## Consequências
- (+) Isolamento forte entre hospitais
- (+) Queries complexas para relatórios e NAS
- (+) Auditoria e compliance facilitados
- (-) Requer sync cuidadoso com Firestore
- (-) Migrations versionadas obrigatórias

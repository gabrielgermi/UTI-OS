# ADR 003: Fluxo unit-first sem login inicial

## Status
Aceito

## Contexto
Equipe assistencial precisa acessar o dashboard em 2 toques. Login como primeira tela adiciona fricção em plantões com alta rotatividade e tablets compartilhados.

## Decisão
1. Primeira tela: seleção de unidade (UTI Cardio, UTI Neuro, etc.)
2. Segunda tela: dashboard da unidade
3. Auth contextual: exigida para ações sensíveis (prescrição, transferência, admin)
4. Timeout de sessão configurável por hospital
5. Re-auth com PIN/biometria para ações críticas

## Consequências
- (+) UX otimizada para plantão
- (+) Redução de tempo de acesso
- (-) Risco de acesso não autenticado a dados — mitigar com:
  - Dados sensíveis mascarados até auth
  - Bloqueio por inatividade (5 min default)
  - Audit log de acesso anônimo à unidade

## Unidades padrão
Definidas em seed: UTI Cardio, UTI Neuro, UCO Térreo, UCO Primeiro Andar, Clínica de Enfermaria.

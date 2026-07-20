# Design System — UTI OS

Design minimalista, profissional, otimizado para ambientes hospitalares.

## Princípios UX

1. **Poucos cliques** — máximo 3 toques para qualquer ação frequente
2. **Dark Mode padrão** — reduz fadiga visual em plantões noturnos
3. **Alto contraste** — legibilidade em tablets e TVs (war room)
4. **Feedback imediato** — toda ação tem confirmação visual
5. **Cores semânticas** — crítico (vermelho), alerta (amarelo), normal (verde/azul)

## Tokens

- [Cores](./tokens/colors.json) — brand, semantic, backgrounds, cores por unidade
- [Tipografia](./tokens/typography.json) — Inter, modo plantão
- [Espaçamento](./tokens/spacing.json) — spacing, radius, shadows, breakpoints

## Componentes base (Etapa 2+)

- UnitSelectorCard
- PatientCard
- AlertBadge
- StatWidget
- TimelineEvent
- ShiftHandoffPanel
- BedStatusIndicator

## Cores por unidade

| Unidade | Cor |
|---------|-----|
| UTI Cardio | Vermelho `#EF4444` |
| UTI Neuro | Roxo `#8B5CF6` |
| UCO Térreo | Azul `#0EA5E9` |
| UCO 1º Andar | Ciano `#06B6D4` |
| Clínica Enfermaria | Verde `#10B981` |

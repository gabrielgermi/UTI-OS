# C4 — Nível 1: Diagrama de Contexto

```mermaid
C4Context
    title UTI OS — Diagrama de Contexto

    Person(enfermeiro, "Enfermeiro", "Equipe assistencial de UTI")
    Person(medico, "Médico", "Médico intensivista")
    Person(gestor, "Gestor", "Coordenação e direção clínica")
    Person(admin, "Administrador", "TI hospitalar")

    System(utios, "UTI OS", "Sistema Operacional Inteligente para Gestão de UTI")

    System_Ext(pep, "PEP Hospitalar", "Prontuário Eletrônico existente")
    System_Ext(lis, "LIS/Laboratório", "Sistema de laboratório")
    System_Ext(pacs, "PACS", "Imagens diagnósticas")
    System_Ext(vertex, "Vertex AI / Gemini", "Inteligência Artificial")

    Rel(enfermeiro, utios, "Registra evoluções, curativos, passagem")
    Rel(medico, utios, "Prescreve, evolui, transfere pacientes")
    Rel(gestor, utios, "Monitora indicadores e ocupação")
    Rel(admin, utios, "Gerencia usuários e configurações")

    Rel(utios, pep, "Integração FHIR", "Futuro")
    Rel(utios, lis, "Importa resultados", "Futuro")
    Rel(utios, vertex, "IA clínica", "HTTPS")
```

## Atores

| Ator | Interação principal |
|------|---------------------|
| Enfermeiro | Dashboard, pacientes, passagem, curativos, checklist |
| Médico | Prescrição, evolução, transferência, exames |
| Técnico | Visualização, administração de medicamentos |
| Gestor | Indicadores, NAS, ocupação, relatórios |
| Administrador | Usuários, permissões, configurações |

## Sistemas externos (futuro)

- **PEP via FHIR** — sincronização bidirecional de pacientes
- **LIS** — importação automática de resultados laboratoriais
- **PACS** — visualização de imagens
- **Vertex AI** — processamento de IA clínica

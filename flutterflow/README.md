# FlutterFlow — Integração UTI OS

O app assistencial (tablet/mobile) será desenvolvido no **FlutterFlow** e integrado a este monorepo.

## Projeto FlutterFlow

1. Criar projeto FlutterFlow: `UTI OS`
2. Configurar Firebase do mesmo projeto (`firebase/` deste repo)
3. Importar design tokens de `design-system/tokens/`

## Fluxo inicial (Etapa 2)

```
App Launch → UnitSelectionPage → DashboardPage(unitId)
```

- **UnitSelectionPage**: replica `packages/web-admin/src/components/UnitSelector.tsx`
- Sem login na primeira tela (ADR-003)
- Auth contextual na Etapa 2

## Integração Firebase

| Recurso | Uso no FlutterFlow |
|---------|-------------------|
| Firestore | Dashboard realtime, alertas |
| Auth | Login contextual |
| Storage | Fotos curativos, exames |
| Cloud Functions | API calls via HTTP |

## Custom Actions necessárias

```dart
// Exemplo: selecionar unidade e persistir sessão
Future<void> selectUnit(String unitId, String unitName) async {
  FFAppState().activeUnitId = unitId;
  FFAppState().activeUnitName = unitName;
  // Navigate to Dashboard
}
```

## API endpoints (Cloud Functions)

| Endpoint | Método | Descrição |
|----------|--------|-----------|
| `/health` | GET | Health check |
| `/api/units` | GET | Listar unidades do tenant |
| `/api/patients` | GET | Pacientes da unidade |
| `/api/audit` | POST | Registrar auditoria |

## Design tokens

Importar cores de `design-system/tokens/colors.json`:

- Dark mode como padrão
- Cores por unidade (`unit.uti-cardio`, etc.)
- Fonte: Inter

## Offline

Habilitar Firestore persistence no FlutterFlow para operação offline em UTI.

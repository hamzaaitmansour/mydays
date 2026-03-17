# MyDays Constitution

## Core Principles

### I. Feature-Driven Architecture (NON-NEGOTIABLE)
Every feature lives in `lib/features/<feature_name>/` and is fully
self-contained with its own data, domain, and presentation layers.
No feature may import directly from another feature — all shared
logic lives in `lib/core/`. Structure per feature:
data/ → domain/ → presentation/. No exceptions.

### II. Offline-First, Local-Only
No network calls for data persistence. All data is stored in SQLite
via `sqflite`. `DatabaseHelper` is the single DB instance owned by
`core/database/`. Features access data only through their own
datasource — never by calling `DatabaseHelper` directly from
presentation or domain layers.

### III. Strict Layer Boundaries (NON-NEGOTIABLE)
Data flows in one direction only:
`Datasource → Repository → Usecase → ViewModel → Screen`.
- Screens never call usecases directly — only ViewModels.
- ViewModels never import datasources or models.
- Domain layer (entities, repositories, usecases) has zero Flutter
  dependencies — pure Dart only.
- Models (data layer) handle fromMap/toMap. Entities (domain layer)
  are clean Dart objects with no serialization logic.

### IV. Dependency Injection via get_it
Every dependency is registered in `core/di/injector.dart` and
resolved via `getIt<T>()`. No class instantiates its own
dependencies with `= SomeDependency()`. Registration order:
core singletons → datasources → repositories → usecases → viewmodels.
ViewModels are registered as factories, singletons as lazy singletons.

### V. Provider for State, go_router for Navigation
State management: `ChangeNotifier` + `Provider` only. No Riverpod,
no Bloc, no setState in business logic screens.
Navigation: `go_router` only. No `Navigator.push` anywhere in the
codebase. All routes are defined as constants in `core/router/app_router.dart`.
Bottom nav uses a `ShellRoute`.

## Technology Stack

- **Flutter**: 3.x stable channel, Dart 3.x, null safety mandatory
- **State**: provider ^6.1.2
- **DI**: get_it ^7.6.7
- **Navigation**: go_router ^13.2.0
- **Database**: sqflite ^2.3.3 + path_provider ^2.1.3 + path ^1.9.0
- **Audio**: record ^5.1.2 + just_audio ^0.9.39
- **Links**: http ^1.2.1 + url_launcher ^6.3.0
- **Media**: image_picker ^1.1.2
- **Utilities**: intl ^0.19.0 + uuid ^4.4.0

No package may be added without a documented reason. Prefer
Flutter-native solutions before adding a dependency.

## Development Workflow

### Build Order (strict)
1. `core/database/` — constants + helper
2. `core/di/` — injector
3. `core/router/` — all routes
4. `core/theme/` — colors, typography, card styles
5. Features in this order: **notes → tasks → audio → links → dashboard**
6. Each feature must be fully working (datasource → screen) before
   the next feature begins.

### Per-Feature Completion Gate
A feature is considered done only when ALL of the following pass:
- [ ] Entity is pure Dart, no Flutter imports
- [ ] Repository interface defined in domain/
- [ ] Datasource implements all CRUD methods
- [ ] ViewModel exposes `ViewState` enum + data list
- [ ] Screen shows empty state, loading state, and loaded state
- [ ] Errors surface as SnackBar — never silent failures
- [ ] Feature is wired into `injector.dart` and `app_router.dart`

### Naming Conventions
- Files: `snake_case.dart`
- Classes: `PascalCase`
- Variables/methods: `camelCase`
- Constants: `camelCase` (no ALL_CAPS except in `DBConstants`)
- Route paths: `/kebab-case`

## Governance

This constitution supersedes all other instructions. If a prompt
or suggestion conflicts with any principle above, the constitution
wins. Amendments require an explicit update to this file before
implementation begins.

All generated code must be verified against the Feature Completion
Gate before moving to the next feature. Complexity must be
justified — if a simpler solution satisfies the spec, prefer it.

**Version**: 1.0.0 | **Ratified**: 2026-03-17 | **Last Amended**: 2026-03-17
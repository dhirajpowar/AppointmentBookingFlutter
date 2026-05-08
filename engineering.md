# Engineering Standards

> All developers must read this before implementing any feature.
> `developer.md` references this file for implementation guidance.

---

## Architecture: Clean Architecture

Every feature follows three layers. Dependencies point inward only.

```
Presentation  →  Data  →  Domain
                           (no outward deps)
```

| Layer | Location | Rule |
|-------|----------|------|
| Domain | `features/<f>/domain/` | Pure Dart. No Flutter imports. No data layer imports. |
| Data | `features/<f>/data/` | Implements domain interfaces. Contains models + datasources. |
| Presentation | `features/<f>/presentation/` | Cubit + screens + widgets. No direct datasource access. |

**Never:** import a datasource directly from a screen. Always go through a repository and use case.

---

## SOLID Principles

**Single Responsibility** — Each class does one thing. Each Cubit owns one screen's state. Each UseCase encapsulates one business operation.

**Open/Closed** — Add a new datasource (e.g. real API) by implementing the abstract interface. Existing use cases and cubits do not change.

**Liskov Substitution** — `MockLabDataSource` and a future `ApiLabDataSource` must be interchangeable through `LabDataSource` abstract class.

**Interface Segregation** — Keep repository interfaces small and feature-specific. `LabRepository` and `SlotRepository` are separate.

**Dependency Inversion** — Domain defines the abstract repository. Data implements it. Presentation receives it via DI (get_it). Nothing in domain or presentation depends on a concrete class.

---

## DRY Principles

- Shared widgets (`LoadingWidget`, `ErrorWidget`, `EmptyStateWidget`) live in `shared/widgets/` — do not duplicate them per feature.
- Shared theme tokens (`AppTheme`, `AppColors`, `AppTextStyles`) live in `shared/theme/` — do not hardcode colors or font sizes in widgets.
- All DI wiring lives in `core/di/injection.dart` — do not instantiate repositories or use cases manually in screens or cubits.

---

## State Management: Cubit

Each feature has its own Cubit with a sealed state hierarchy:

```dart
// Pattern for every Cubit state file
sealed class XxxState extends Equatable {}
final class XxxInitial extends XxxState {}
final class XxxLoading extends XxxState {}
final class XxxLoaded extends XxxState { final List<X> items; ... }
final class XxxEmpty extends XxxState {}   // when fetch succeeds but list is empty
final class XxxError extends XxxState { final String message; ... }
```

Rules:
- States extend `Equatable` — required for `BlocBuilder` to detect changes.
- Cubits call use cases, not repositories or datasources directly.
- Cubits emit `Loading` before any async operation; always emit a terminal state (`Loaded`, `Empty`, `Error`) after.
- Never put navigation logic inside a Cubit. Use `BlocListener` in the screen.

---

## Flutter Coding Standards

- `ConsumerWidget` / `StatelessWidget` preferred. Use `StatefulWidget` only when local ephemeral state (e.g. animation) is needed.
- Screens are thin: layout + `BlocBuilder`/`BlocListener` only. Extract any widget more than ~30 lines into its own file under `widgets/`.
- Naming: `screen` suffix for full pages, `widget` / descriptive noun for components.
- Use `context.read<XxxCubit>()` for one-off calls (button taps). Use `context.watch<XxxCubit>()` or `BlocBuilder` for reactive rebuilds.
- No magic strings in UI — define route names in `app_routes.dart`.

---

## Dependency Injection

Use `get_it` registered in `core/di/injection.dart` via `setupDependencies()` called once in `main.dart`.

```dart
sl.registerLazySingleton<LabDataSource>(() => LabMockDataSource());
sl.registerLazySingleton<LabRepository>(() => LabRepositoryImpl(sl()));
sl.registerLazySingleton(() => GetNearbyLabs(sl()));
sl.registerFactory(() => LocationCubit(sl()));  // Factory: new instance per screen
```

To swap mock → real API: change the `registerLazySingleton<LabDataSource>` line only.

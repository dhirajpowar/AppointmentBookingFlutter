# Developer Guide

> Read `engineering.md` before implementing any feature.
> This guide explains how to apply those standards in practice.

---

## How to Add a New Feature

Follow this order for every new feature. Never skip a layer.

### 1. Domain Layer
Create `features/<feature>/domain/`:

```
entities/          ← plain Dart classes (no JSON, no Flutter)
repositories/      ← abstract class XxxRepository { Future<X> getX(); }
usecases/          ← class GetX { Future<X> call(Params p) => repo.getX(p); }
```

### 2. Data Layer
Create `features/<feature>/data/`:

```
datasources/       ← abstract XxxDataSource + MockXxxDataSource impl
models/            ← XxxModel extends XxxEntity, adds fromJson/toJson
repositories/      ← XxxRepositoryImpl implements XxxRepository
```

### 3. DI Registration
Add to `core/di/injection.dart`:

```dart
sl.registerLazySingleton<XxxDataSource>(() => MockXxxDataSource());
sl.registerLazySingleton<XxxRepository>(() => XxxRepositoryImpl(sl()));
sl.registerLazySingleton(() => GetX(sl()));
sl.registerFactory(() => XxxCubit(sl()));
```

### 4. Presentation Layer
Create `features/<feature>/presentation/`:

```
cubit/xxx_state.dart    ← sealed states: Initial, Loading, Loaded, Empty, Error
cubit/xxx_cubit.dart    ← extends Cubit<XxxState>, calls use case
screens/xxx_screen.dart ← BlocProvider(create: (_) => sl<XxxCubit>()..load())
widgets/                ← extracted sub-widgets
```

### 5. Navigation
Add a route in `app.dart` using go_router.

---

## Cubit Boilerplate

```dart
class XxxCubit extends Cubit<XxxState> {
  final GetX _getX;
  XxxCubit(this._getX) : super(XxxInitial());

  Future<void> load() async {
    emit(XxxLoading());
    final result = await _getX(NoParams());
    result.fold(
      (failure) => emit(XxxError(failure.message)),
      (items) => items.isEmpty ? emit(XxxEmpty()) : emit(XxxLoaded(items)),
    );
  }
}
```

---

## Step Guard Pattern

Disable navigation buttons until Cubit reaches a "selected" state:

```dart
BlocBuilder<LocationCubit, LocationState>(
  builder: (context, state) {
    final isReady = state is LocationSelected;
    return ElevatedButton(
      onPressed: isReady ? () => context.push('/date-time') : null,
      child: const Text('Continue'),
    );
  },
)
```

---

## Shared Widgets

| Widget | When to use |
|--------|------------|
| `LoadingWidget` | While any async operation is in progress |
| `ErrorWidget(message, onRetry)` | When a fetch or submit fails |
| `EmptyStateWidget(message)` | When a fetch succeeds but returns no data |

Import from `shared/widgets/`.

---

## Mock Data Guidelines

- Mock datasources live in `data/datasources/xxx_mock_datasource.dart`
- Use `Future.delayed(Duration(milliseconds: 600))` to simulate network latency
- For slots: seed availability using `date.day % 3` or similar so different dates have different slot counts (some dates should have 0 slots to trigger the empty state)

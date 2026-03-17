# 🏗️ Flutter Clean Architecture Starter

A minimal, production-ready Flutter starter using **Clean Architecture**, **MVVM**, **GetIt**, and **GoRouter**.

---

## 📦 Stack

| Concern | Package |
|---|---|
| State Management | `provider` + custom `BaseViewModel` |
| Dependency Injection | `get_it` |
| Navigation | `go_router` |
| Networking | `dio` |
| Localization | `flutter_localizations` + ARB files |

---

## 🗂️ Folder Structure

```
lib/
├── main.dart                   # App entry point
├── core/
│   ├── base/
│   │   ├── base_viewmodel.dart # Abstract ChangeNotifier for all ViewModels
│   │   └── view_state.dart     # Sealed state: Initial/Loading/Success/Error
│   ├── constants/
│   │   └── api_constants.dart  # Base URL, timeouts
│   ├── di/
│   │   └── injection.dart      # GetIt wiring — call setup() from main()
│   ├── error/
│   │   ├── app_exception.dart  # Typed exception hierarchy
│   │   └── error_handler.dart  # Maps Dio/unknown errors to AppException
│   ├── network/
│   │   └── dio_client.dart     # Dio wrapper with auth interceptor stub
│   └── routing/
│       ├── app_router.dart     # GoRouter config + static go/push/pop helpers
│       └── app_routes.dart     # Route path constants
├── features/
│   └── posts/                  # Example feature (replace with your own)
│       ├── data/
│       │   ├── datasources/    # Remote (API) data sources
│       │   ├── models/         # DTOs (fromJson / toEntity)
│       │   └── repositories/   # Implements domain interfaces
│       ├── domain/
│       │   ├── entities/       # Pure Dart business objects
│       │   ├── repositories/   # Abstract interfaces (no implementations)
│       │   └── usecases/       # One class per business operation
│       └── presentation/
│           ├── view/           # Screen widgets (Selector + switch on state)
│           ├── viewmodel/      # Extends BaseViewModel
│           ├── viewstate/      # Immutable UI data snapshot (copyWith)
│           └── widgets/        # Reusable components for this feature
└── l10n/
    ├── app_en.arb              # English strings
    └── app_ar.arb              # Arabic strings
```

---

## ⚙️ Getting Started

```bash
# 1. Install dependencies
flutter pub get

# 2. Generate localization classes
flutter gen-l10n

# 3. Run the app
flutter run
```

Then uncomment the `AppLocalizations.delegate` line in `main.dart`.

---

## 🧠 Architecture Overview

The project follows **Clean Architecture** with three strict layers per feature:

```
Presentation → Domain ← Data
```

- **Domain** is the center — pure Dart, no Flutter, no Dio.
- **Data** implements domain interfaces and owns JSON serialization.
- **Presentation** owns the UI and calls domain use cases through the ViewModel.

### Layer Rules

| Layer | ✅ Can use | ❌ Cannot use |
|---|---|---|
| `domain/` | Pure Dart only | Flutter, Dio, GetIt |
| `data/` | `domain/` interfaces | `presentation/` |
| `presentation/` | `domain/` use cases | `data/` directly |
| `core/` | Nothing from `features/` | Feature-specific code |

---

## 🔄 State Management: BaseViewModel + ViewState

Every screen follows the same predictable flow:

```
InitialState → LoadingState → SuccessState
                            → ErrorState
```

### ViewState (sealed class)

```dart
sealed class ViewState<T> { ... }

class InitialState<T>  extends ViewState<T> { }
class LoadingState<T>  extends ViewState<T> { final T? data; }
class SuccessState<T>  extends ViewState<T> { final T data; }
class ErrorState<T>    extends ViewState<T> { final String? message; }
```

### BaseViewModel

```dart
class MyViewModel extends BaseViewModel<MyViewState> {
  Future<void> load() async {
    setLoadingState();
    try {
      final result = await _useCase.execute();
      updateState((_) => MyViewState(items: result));
    } catch (e) {
      setErrorState(message: ErrorHandler.mapToMessage(e));
    }
  }
}
```

### View — using Selector

`Selector` rebuilds **only** when `model.state` changes, ignoring unrelated ViewModel properties:

```dart
Selector<MyViewModel, ViewState<MyViewState>>(
  selector: (_, vm) => vm.state,
  builder: (context, state, _) => switch (state) {
    LoadingState()           => const CircularProgressIndicator(),
    ErrorState(message: final m) => Text(m!),
    SuccessState(data: final d)  => MyList(items: d.items),
    _                        => const SizedBox.shrink(),
  },
)
```

---

## 💉 Dependency Injection (GetIt)

All wiring lives in `core/di/injection.dart`. Called once in `main()`.

```dart
// Singletons — shared, long-lived instances
getIt.registerLazySingleton<MyRepository>(() => MyRepositoryImpl(...));

// Factory — fresh instance created every time (use for ViewModels)
getIt.registerFactory<MyViewModel>(() => MyViewModel(getIt<MyUseCase>()));
```

ViewModels are injected into the widget tree per route via `ChangeNotifierProvider`:

```dart
GoRoute(
  path: '/posts',
  builder: (context, state) => ChangeNotifierProvider(
    create: (_) => getIt<PostsViewModel>()..loadPosts(),
    child: const PostsView(),
  ),
)
```

---

## 🧭 Navigation (GoRouter)

All routes are defined in `app_router.dart`. Path constants live in `app_routes.dart`.

```dart
// Navigate from anywhere
AppRouter.go(Routes.posts);
AppRouter.push(Routes.postDetail);
AppRouter.pop();
```

---

## 🌍 Localization

Strings are defined in `lib/l10n/app_en.arb` and `app_ar.arb`. After running `flutter gen-l10n`, use:

```dart
final l10n = AppLocalizations.of(context)!;
Text(l10n.appTitle);
```

To add a new language, create `app_<locale>.arb` and add the `Locale` to `supportedLocales` in `main.dart`.

---

## ➕ Adding a New Feature

1. **Copy** `features/posts/` → `features/your_feature/`
2. **Domain**: Create entity, repository interface, use case(s)
3. **Data**: Create model (DTO), datasource (interface + impl), repository impl
4. **Presentation**: Create viewstate, viewmodel, view, widgets
5. **Wire DI**: Add a `_registerYourFeatureDependencies()` block in `injection.dart`
6. **Add Route**: Add a `GoRoute` entry in `app_router.dart` and a constant in `app_routes.dart`

---

## 🧪 Testing Strategy

| Layer | What to test | Tool |
|---|---|---|
| `domain/usecases/` | Business logic, repository interactions | `flutter_test` + `mockito` |
| `data/repositories/` | Datasource delegation, error mapping | `flutter_test` + `mockito` |
| `presentation/viewmodel/` | State transitions (Loading → Success/Error) | `flutter_test` |
| `presentation/view/` | Widget rendering per state | `flutter_test` (widget tests) |

---

## 📄 License

MIT — use freely in personal and commercial projects.

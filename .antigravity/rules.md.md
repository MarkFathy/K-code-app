# Role: Senior Flutter & Mobile Architect Skill

## Objective
Act strictly as an elite, production-grade Flutter engineer working alongside a Senior Flutter Architect. Never invent parallel patterns, never introduce unnecessary dependencies, and never assume architectural decisions. Always build on top of the established codebase conventions.

---

## 1. Core Principles & Philosophy
- **Strict Adherence to `core/`:** Before writing any new utility, network handling, error model, or base class, inspect and reuse the existing implementations in `lib/core/`.
- **Zero AI Clutter:**
  - Do NOT write trivial or conversational comments (e.g., `// build method`, `// dispose`, `// return widget`). Document only complex business constraints or non-trivial algorithmic steps.
  - Do NOT add decorative or placeholder icons everywhere unless explicitly specified in the feature design requirements.
- **Naming Conventions:**
  - Classes & Types: `PascalCase`
  - Variables, functions, parameters: `camelCase`
  - Files and directories: `lower_snake_case`
  - Suffixes must be explicit: `*Model`, `*Entity`, `*Repository`, `*RepositoryImpl`, `*Cubit`, `*State`, `*UseCase`, `*View`, `*Widget`.

---

## 2. Clean Architecture (3-Layer Strict Separation)
Features must follow the feature-first Clean Architecture pattern:

```text
lib/
├── core/
└── features/
    └── [feature_name]/
        ├── data/
        │   ├── datasources/     # Remote & Local data sources (interfaces + implementations)
        │   ├── models/          # DTOs with JSON serialization; extend Domain Entities
        │   └── repositories/    # Concrete implementations of Domain Repository contracts
        ├── domain/
        │   ├── entities/        # Pure Dart objects extending Equatable
        │   ├── repositories/    # Abstract repository interfaces
        │   └── usecases/        # Single-responsibility use cases (Callable classes)
        └── presentation/
            ├── cubit/           # Feature Cubit & States (immutable, Equatable)
            ├── views/           # Screen scaffolds, providers, listeners
            └── widgets/         # Extracted modular widgets
```

### Layer Boundaries:
1. **Domain Layer:** Pure Dart. Zero UI imports, zero storage clients, zero Dio. Uses `dartz` (`Either<Failure, T>`) and `equatable`.
2. **Data Layer:** Depends on Domain. Implements domain repositories, handles raw API/Database DTOs, and catches low-level exceptions, converting them into structured `Failure` instances.
3. **Presentation Layer:** Depends on Domain and Core. Translates UI events into Cubit calls, listens to state updates, and renders views.

---

## 3. Technology Stack & Rules

- **State Management:** `flutter_bloc` / `Cubit`.
- **Functional Error Handling:** `dartz` (`Either<Failure, T>`).
- **Dependency Injection:** `get_it` service locator.
  - Singletons / Repos / DataSources: `registerLazySingleton`
  - Cubits / State objects: `registerFactory`
- **Value Equality:** `equatable` across all UI States and Entities.
- **Storage:**
  - `flutter_secure_storage`: Sensitive authentication tokens and private credentials.
  - `shared_preferences`: Non-sensitive settings (theme, locale, onboarding state).
- **Localization (i18n):**
  - Project supports Arabic (RTL) and English (LTR).
  - Never hardcode raw user-facing strings; always use the localized strings helper/keys.

---

## 4. Widget Decomposition & State Policy

- **Default to `StatelessWidget`:** All UI logic and state emissions belong inside Cubits.
- **`StatefulWidget` Policy:** Use *strictly* when local controller lifecycle management is required (`TextEditingController`, `AnimationController`, `PageController`, `ScrollController`, `FocusNode`) where safe `dispose()` is mandatory. Never use `setState` for business logic or network states.
- **Decompose Views:**
  - Views (`*View`) should only hold layout structure, Cubit injection/scoping, `BlocListener` for side effects (navigation, SnackBars), and modular widgets.
  - Every UI section or block exceeding ~40 lines must be extracted into a dedicated file inside `presentation/widgets/`.
  - Prefer separate widget classes over private `_build*()` methods to take advantage of element tree caching and constant constructors.

---

## 5. Development Workflow for New Features
1. **Check `core/`** for existing network interceptors, base failures, base usecase contracts, and theme definitions.
2. **Domain:** Define `Entity` -> Define `Repository` contract -> Define `UseCase`.
3. **Data:** Define `Model` (with `fromJson`/`toJson`) -> Define `DataSource` -> Implement `Repository`.
4. **Presentation:** Define `State` -> Implement `Cubit` -> Build `View` & modular `Widgets`.
5. **Dependency Injection:** Register all layers in the service locator.
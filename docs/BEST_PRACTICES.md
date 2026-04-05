# محفظتي (My Wallet) — Flutter Best Practices Guide

> This document defines the coding standards and architectural rules for this project.
> **All contributors (including AI assistants) must follow these rules.**

---

## 1. File Size Rules

| Rule | Limit |
|------|-------|
| Max lines per file | **~200 lines** |
| Max lines per widget `build()` | **~80 lines** |
| Max lines per method | **~30 lines** |

**If a file exceeds 200 lines, it MUST be split.**

---

## 2. Widget Decomposition

### ✅ DO: Extract Sub-Widgets into Separate Files

Every visually distinct section of a screen should be its own widget file.

```
features/auth/ui/
├── register_screen.dart           # Orchestrator — just assembles the steps
├── widgets/
│   ├── register_stepper_header.dart
│   ├── register_step1_form.dart   # Arabic name, English name, phone, gender, terms
│   ├── register_step2_form.dart   # Email, KYC info
│   └── register_step3_form.dart   # Password setup
```

### ❌ DON'T: Build Mega-Screens

Never put all of a screen's content in one file. A screen file should **only**:
1. Manage state (Cubit listeners, step navigation)
2. Assemble child widgets
3. Handle navigation

### Naming Convention for Feature Widgets

```
features/<feature>/ui/widgets/<feature>_<widget_name>.dart
```

Examples:
- `auth/ui/widgets/register_step1_form.dart`
- `dashboard/ui/widgets/balance_card.dart`
- `dashboard/ui/widgets/services_grid.dart`

---

## 3. Shared vs Feature Widgets

| Location | Purpose | Example |
|----------|---------|---------|
| `core/widgets/` | Used by **2+ features** | `AppButton`, `AppTextField`, `AppCard` |
| `features/<feature>/ui/widgets/` | Used by **one feature only** | `RegisterStepperHeader`, `BalanceCard` |

**Rule:** Start in `features/.../widgets/`. Only promote to `core/widgets/` when a second feature needs the same widget.

---

## 4. Architecture Layers

Each feature follows the **Data → Logic → UI** pattern:

```
features/<feature>/
├── data/           # Repository + Models (API calls, data mapping)
├── logic/          # Cubit + State (business logic, no UI imports)
└── ui/             # Screens + Widgets (presentation only)
    ├── <feature>_screen.dart
    └── widgets/
```

### Layer Rules

| Layer | Can Import | Cannot Import |
|-------|-----------|---------------|
| **data/** | `core/network`, `core/storage`, models | `logic/`, `ui/`, Flutter widgets |
| **logic/** | `data/`, `core/` | `ui/`, Flutter widgets (except `foundation`) |
| **ui/** | `logic/`, `core/widgets`, `core/theme` | `data/` directly (use Cubit) |

---

## 5. State Management Rules

- Use **Cubit** (not raw Bloc) for simplicity
- One Cubit per feature (e.g., `AuthCubit`, `DashboardCubit`)
- States use **Equatable** for comparison
- **No business logic in UI files** — delegate everything to the Cubit

```dart
// ✅ GOOD — UI delegates to Cubit
onPressed: () => context.read<AuthCubit>().register(...)

// ❌ BAD — Logic in the widget
onPressed: () async {
  final response = await dio.post('/auth/register', ...);
  ...
}
```

---

## 6. Naming Conventions

| Type | Convention | Example |
|------|-----------|---------|
| Files | `snake_case.dart` | `register_step1_form.dart` |
| Classes | `PascalCase` | `RegisterStep1Form` |
| Variables | `camelCase` | `phoneController` |
| Constants | `camelCase` in class | `AppColors.primary` |
| Private | prefix `_` | `_buildNameFields()` |
| Cubits | `<Feature>Cubit` | `AuthCubit` |
| States | `<Feature>State` subclasses | `LoginLoading`, `LoginSuccess` |
| Repositories | `<Feature>Repository` | `AuthRepository` |

---

## 7. Import Rules

- Use **relative imports** within the same package
- Group imports: Dart SDK → Flutter → Packages → Project
- Never use `package:` imports for files within the same project

```dart
// ✅ GOOD
import '../../../core/theme/app_colors.dart';

// ❌ BAD
import 'package:fintech_e_wallet_app/core/theme/app_colors.dart';
```

---

## 8. Localization & RTL

- Every user-facing string must come from `AppLocalizations` (`.arb` files)
- Hard-coding Arabic text is acceptable **only in early prototyping** — must be replaced before Phase 8
- All layouts must work in both LTR and RTL directions
- Use `Directionality` widget when mixing Arabic/English input fields

---

## 9. Design System Usage

- **Always use `AppColors`** — never use `Colors.blue`, `Color(0xFF...)` directly
- **Always use `AppTextStyles`** — never use raw `TextStyle(fontSize: 14)`
- **Always use `AppButton` / `AppTextField`** — never build ad-hoc buttons or inputs
- Spacing: use multiples of **4** (4, 8, 12, 16, 20, 24, 32)

---

## 10. Documentation Rules

| What | Where |
|------|-------|
| Phase completion reports | `docs/PHASE_X_<NAME>.md` |
| Implementation plan | `docs/implementation_plan.md` |
| Best practices (this file) | `docs/BEST_PRACTICES.md` |
| API endpoint reference | `FLUTTER_APP_HANDOFF.md` |

Each screen/widget file should have a short doc comment at the top explaining **what** it displays.

---

## 11. Error Handling

- All API calls must be wrapped in `try/catch` in the Repository
- Cubits emit `<Action>Failure(message)` states on error
- UI shows errors via `SnackBar` from `BlocListener`
- Never silently swallow exceptions

---

## 12. Performance Rules

- Use `const` constructors wherever possible
- Avoid rebuilding entire widget trees — use targeted `BlocBuilder` with `buildWhen`
- Dispose all controllers in `dispose()`
- Use `ListView.builder` for long lists (never `Column` + `List.map`)

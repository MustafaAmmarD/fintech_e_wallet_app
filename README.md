# 💳 محفظتي (My Wallet) — FinTech E-Wallet App

A modern FinTech E-Wallet Flutter application built with clean architecture, BLoC state management, and Dio networking.

## 📖 Project Documentation

All project planning, phase breakdowns, and step-by-step progress are documented in the `docs/` folder:

1. **[Backend API Handoff](./FLUTTER_APP_HANDOFF.md)**: The original REST API specification.
2. **[Implementation Plan](./docs/implementation_plan.md)**: The complete design system extraction, project structure planning, and phase breakdown.
3. **[Task Checklist](./docs/checklist.md)**: The dynamic tracking checklist of all remaining and completed tasks.
4. **[Phase 0: Discussion](./docs/PHASE_0_DISCUSSION.md)**: Initial architectural decisions and design approvals.
5. **[Phase 1: Setup](./docs/PHASE_1_SETUP.md)**: Documentation of the foundation, architecture, and core setup.

## 🛠️ Technology Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **State Management**: `flutter_bloc`
- **Networking**: `dio` (with auto JWT interceptor)
- **Routing**: `go_router`
- **Dependency Injection**: `get_it`
- **Storage**: `flutter_secure_storage`
- **Localization**: Arabic (Default RTL) & English

## 🚀 Getting Started

1. Ensure you have Flutter 3.29+ installed.
2. Clone the repository and run:
   ```bash
   flutter pub get
   flutter run
   ```

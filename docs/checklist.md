# Flutter E-Wallet App — Task Checklist

## Phase 0: Pre-Development Discussion

- [x] Read FLUTTER_APP_HANDOFF.md and understand backend API
- [x] Analyze wallet-ui-design-main HTML prototype (all CSS/JS/HTML)
- [x] Capture screenshots of ALL design screens (18 screenshots)
- [x] Extract design system (colors, fonts, spacing, components)
- [x] Confirm user decisions (structure, theme, colors, plan)
- [x] Create implementation plan — approved ✅

## Phase 1: Project Setup & Core Architecture

- [x] Flutter project created (already existed)
- [x] Set up folder structure (feature-first)
- [x] Install core packages (flutter_bloc, dio, go_router, get_it, etc.)
- [x] Create design system (`app_colors.dart`, `app_text_styles.dart`, `app_theme.dart`)
- [x] Set up Dio + JWT interceptor (`api_client.dart`)
- [x] Set up secure storage (`secure_storage_service.dart`)
- [x] Set up GoRouter navigation (`app_router.dart`)
- [x] Set up GetIt DI (`injection.dart`)
- [x] Set up localization — Arabic + English (`app_ar.arb`, `app_en.arb`)
- [x] Create reusable widgets (`app_button.dart`, `app_text_field.dart`, `app_card.dart`)
- [x] Verify build compiles successfully

## Phase 2: Authentication

- [x] Login screen
- [x] Register screen (3-step stepper)
- [x] Splash screen with auto-login
- [x] Token refresh logic
- [x] Logout flow

## Phase 3: Dashboard & Wallets

- [x] Home screen layout
- [x] Swipeable balance card
- [x] Services grid
- [x] Recent transactions
- [x] Drawer menu
- [x] Notification bell badge

## Phase 4: Send Money (Transfers)

- [ ] Transfer bottom sheet (options)
- [ ] Transfer screen (matching design)
- [ ] Preview transfer (fee breakdown)
- [ ] Confirm & execute
- [ ] Success/error result screen
- [ ] Transfer history

## Phase 5–8: (Detailed in implementation_plan.md)

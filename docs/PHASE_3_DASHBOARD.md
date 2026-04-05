# Phase 3: Dashboard & Wallets

## Objective
Implement the main application entry point after login (the "Home" or "Dashboard" screen). This screen displays the user's wallet balances, quick actions, a services grid, recent transactions, and a side drawer menu.

## Adherence to BEST_PRACTICES.md
This phase will strictly follow our defined coding standards:
- **Max File Size:** No file will exceed ~200 lines. The main `dashboard_screen.dart` will only act as an assembly orchestrator.
- **Decomposition:** Every distinct visual section of the dashboard will be a separate file in `ui/widgets/`.
- **Logic Separation:** All API calls (`/wallets/`, `/notifications/unread-count`) will be handled securely in the `DashboardRepository` and exposed via the `DashboardCubit`.

---

## 1. Widget Decomposition Strategy

According to the design (HTML screenshots 6, 7, and 8), the dashboard is composed of the following pieces:

```text
lib/features/dashboard/ui/
├── dashboard_screen.dart                  # Main Scaffold, manages Cubit & Pull-to-refresh
└── widgets/
    ├── home_app_bar.dart                  # Custom App bar: Avatar, Name, Notification Bell badge
    ├── dashboard_drawer.dart              # Side menu: Profile header, settings, logout
    ├── balance_card_swiper.dart           # Swipeable cards for YER / USD / SAR wallets
    ├── promo_banners_carousel.dart        # Auto-scrolling promotional banners
    ├── services_grid.dart                 # 2-column grid of icons (Transfer, Bills, Exchange, etc.)
    └── recent_transactions_list.dart      # List of latest transactions
```

---

## 2. State & Logic Definitions

### Cubit: `DashboardCubit`
Manages the state of the dashboard, loading wallets, transactions, and notifications simultaneously.

**States:**
- `DashboardLoading` (Shows Shimmer placeholders on cards and lists)
- `DashboardLoaded` (Contains List<Wallet>, List<Transaction>, int unreadNotifications)
- `DashboardError` (Shows a unified error message with a 'Retry' button)

### Data / Repository: `DashboardRepository`
Handles integration with the backend API.
- `Future<List<Wallet>> getWallets()` → `GET /api/v1/wallets/`
- `Future<List<Transaction>> getRecentTransactions(String walletId)` → `GET /api/v1/wallets/{id}/transactions`
- `Future<int> getUnreadNotificationsCount()` → `GET /api/v1/notifications/unread-count`

---

## 3. Implementation Steps

1. **Models:** Create `Wallet` and `Transaction` data classes in `features/dashboard/data/models/`.
2. **Repository:** Create `DashboardRepository` and inject it via GetIt.
3. **Logic:** Create `DashboardCubit` and `DashboardState`. Provide it in `main.dart` or `app_router.dart`.
4. **UI Skeleton:** Create the `features/dashboard/ui/widgets/` empty files.
5. **App Bar & Drawer:** Implement `home_app_bar.dart` and `dashboard_drawer.dart`.
6. **Balance Cards:** Implement `balance_card_swiper.dart` (fetching dynamic YER/USD/SAR data).
7. **Services & Promos:** Implement the static grid and banners.
8. **Transactions:** Implement the recent list at the bottom.
9. **Orchestration:** Tie everything together in `dashboard_screen.dart`, wrap it all in a `RefreshIndicator` for pull-to-refresh functionality.

---

## 4. Design System Tokens Used
- **Colors:** `AppColors.primary` (Headers), `AppColors.accent` (Buttons/Icons), `AppColors.blueLight` (Card Backgrounds), `AppColors.success` (Positive numbers).
- **Typography:** `AppTextStyles.headingMD` (Balance), `AppTextStyles.bodySM` (Service Titles).
- **Core Widgets:** Custom rounded container boxes matching `app_card.dart`.

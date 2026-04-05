# Flutter E-Wallet App — Implementation Plan

> **Status:** Awaiting user approval before writing any code.

---

## Design Reference Analysis

I studied your `wallet-ui-design-main` HTML prototype in detail. Here is what the Flutter app will replicate:

### Screenshots from Your Design

```carousel
![1. Login — Logo, phone/password fields, orange button](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/login_screen_1773231238360.png)
<!-- slide -->
![2. Registration Top — 3-step stepper, Arabic/English name grid](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/registration_top_1773448916617.png)
<!-- slide -->
![3. Registration Bottom — Phone, gender radio, terms checkbox](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/registration_bottom_1773448929102.png)
<!-- slide -->
![4. Activation Top — ID number, email, DOB fields](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/activation_top_1773448939771.png)
<!-- slide -->
![5. Activation Bottom — KYC document upload grid](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/activation_bottom_1773448948902.png)
<!-- slide -->
![6. Home Top — Balance card, promo banners](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/home_screen_1773231249841.png)
<!-- slide -->
![7. Home Bottom — 2-column services grid (9 items)](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/home_bottom_1773231814093.png)
<!-- slide -->
![8. Drawer Menu — Profile, verified badge, nav items](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/drawer_screen_1773449140417.png)
<!-- slide -->
![9. Transfer Bottom Sheet — Transfer type options](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/transfer_bottom_sheet_1773449085302.png)
<!-- slide -->
![10. Account Details — Profile, completion bar, info rows](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/account_details_top_1773231838224.png)
<!-- slide -->
![11. Security — PIN, biometric toggle, devices](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/security_screen_1773231274001.png)
<!-- slide -->
![12. Privacy — Name visibility toggle, policy link](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/privacy_screen_1773448964645.png)
<!-- slide -->
![13. Delete Account — ID input, reason dropdown](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/delete_account_screen_1773448972959.png)
<!-- slide -->
![14. Transfer — Recipient, amount, currency selector](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/transfer_screen_1773231284181.png)
<!-- slide -->
![15. Exchange — Currency swap, rate card](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/exchange_screen_1773231293201.png)
<!-- slide -->
![16. Invite Friend — Banner, phone/name fields](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/invite_friend_screen_1773448988700.png)
<!-- slide -->
![17. Limits — Daily/monthly progress bars](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/limits_screen_1773448997076.png)
<!-- slide -->
![18. Receive — Transfer/operation number fields, tabs](C:/Users/Mustafa Ammar/.gemini/antigravity/brain/df12bec5-ca80-4747-bf8a-faacc7a2b0fd/receive_screen_1773449121682.png)
```

### Design System Extracted

| Token             | Value                 | Usage                           |
| ----------------- | --------------------- | ------------------------------- |
| **Primary**       | `#1B3A5C` (Navy Blue) | Headers, text, drawer header    |
| **Accent**        | `#E8722A` (Orange)    | Buttons, icons, active states   |
| **Background**    | `#FFFFFF` / `#F5F5F5` | Screen bg / secondary bg        |
| **Border**        | `#E0E0E0`             | Card borders, dividers          |
| **Success**       | `#27AE60`             | Verified badges, success states |
| **Accent Light**  | `#F5C6A0`             | Disabled buttons                |
| **Accent BG**     | `#FFF3EB`             | Light orange backgrounds        |
| **Blue Light**    | `#EBF3FA`             | Exchange rate card              |
| **Font**          | Cairo (Google Fonts)  | All text                        |
| **Border Radius** | 8 / 12 / 20 px        | Small / Medium / Large          |

### Screens to Build (from the design)

| #   | Screen                    | Description                                                                    |
| --- | ------------------------- | ------------------------------------------------------------------------------ |
| 1   | **Login**                 | Logo, phone + password fields, orange login button, register link              |
| 2   | **Register**              | 3-step stepper, name fields (Arabic grid), phone, gender radio                 |
| 3   | **Activation**            | ID upload, email, KYC document upload grid                                     |
| 4   | **Home/Dashboard**        | Balance card (swipeable), banners, 2-column services grid, recent transactions |
| 5   | **Drawer Menu**           | User profile header, navigation items with icons, logout                       |
| 6   | **Account Details**       | Profile avatar, completion progress, info rows                                 |
| 7   | **Security**              | Password change, biometric toggle, linked devices                              |
| 8   | **Privacy**               | Name visibility toggle, privacy policy link                                    |
| 9   | **Invite Friend**         | Banner, friend phone/name fields                                               |
| 10  | **Limits**                | Daily/monthly limit progress bars                                              |
| 11  | **Transfer**              | Recipient phone, amount + currency, balance display                            |
| 12  | **Exchange**              | Currency from/to selector, swap button, rate card                              |
| 13  | **Notifications**         | List (not in HTML but in API)                                                  |
| 14  | **Transfer Bottom Sheet** | Options: client, local, non-client, exchange                                   |

> [!IMPORTANT]
> The design is **Arabic RTL** with English language toggle support. The Flutter app will support **both Arabic and English** from the start.

---

## Confirmed Decisions

| #   | Decision         | Choice                                            |
| --- | ---------------- | ------------------------------------------------- |
| 1   | Folder structure | **Feature-First** (Option A)                      |
| 2   | Theme            | **Light theme** matching the design               |
| 3   | Colors           | **Navy #1B3A5C + Orange #E8722A** from the design |
| 4   | App name         | **محفظتي** (My Wallet) from the design            |
| 5   | Style            | **Clean Card-Based** matching the design          |
| 6   | Phase plan       | **8 phases** (approved)                           |
| 7   | Packages         | No concerns from user                             |

---

## Technology Stack

| Purpose          | Package                          | Why                                       |
| ---------------- | -------------------------------- | ----------------------------------------- |
| State Management | `flutter_bloc` (Cubit)           | Industry standard, clean separation       |
| HTTP Client      | `dio`                            | JWT interceptors, retry, timeout handling |
| Secure Storage   | `flutter_secure_storage`         | Encrypt tokens on device                  |
| Navigation       | `go_router`                      | Declarative routing, guards               |
| DI               | `get_it` + `injectable`          | Service locator pattern                   |
| Localization     | `flutter_localizations` + `intl` | Arabic + English support                  |
| Image Picker     | `image_picker`                   | KYC document upload                       |

---

## Phase-by-Phase Plan

### Phase 1: Project Setup & Core Architecture

| Step | What                                   | Files                                                                  |
| ---- | -------------------------------------- | ---------------------------------------------------------------------- |
| 1.1  | Create Flutter project                 | `flutter create`                                                       |
| 1.2  | Set up folder structure                | `lib/core/`, `lib/features/`                                           |
| 1.3  | Install core packages                  | `pubspec.yaml`                                                         |
| 1.4  | Create design system                   | `core/theme/app_colors.dart`, `app_text_styles.dart`, `app_theme.dart` |
| 1.5  | Set up Dio + JWT interceptor           | `core/network/`                                                        |
| 1.6  | Set up secure storage                  | `core/storage/`                                                        |
| 1.7  | Set up GoRouter                        | `core/routing/`                                                        |
| 1.8  | Set up GetIt DI                        | `core/di/`                                                             |
| 1.9  | Set up localization (Arabic + English) | `core/l10n/`                                                           |
| 1.10 | Create reusable widgets                | `core/widgets/` (buttons, inputs, cards matching design)               |

**Deliverable:** Empty app with design system, navigation, HTTP client, and all infrastructure ready.

---

### Phase 2: Authentication

| Step | What                             | API Endpoints          |
| ---- | -------------------------------- | ---------------------- |
| 2.1  | Login screen (matching design)   | `POST /auth/login`     |
| 2.2  | Register screen (3-step stepper) | `POST /auth/register`  |
| 2.3  | Splash screen with auto-login    | Token check on startup |
| 2.4  | Token refresh logic              | `POST /auth/refresh`   |
| 2.5  | Logout flow                      | `POST /auth/logout`    |
| 2.6  | Auth state management (Cubit)    | —                      |

**Deliverable:** User can register, login, stay logged in, and logout.

---

### Phase 3: Dashboard & Wallets

| Step | What                                 | API Endpoints                     |
| ---- | ------------------------------------ | --------------------------------- |
| 3.1  | Home screen layout (matching design) | —                                 |
| 3.2  | Swipeable balance card (YER/USD/SAR) | `GET /wallets/`                   |
| 3.3  | Services grid (2-column)             | —                                 |
| 3.4  | Recent transactions section          | `GET /wallets/{id}/transactions`  |
| 3.5  | Drawer menu (matching design)        | User profile data                 |
| 3.6  | Notification bell with badge         | `GET /notifications/unread-count` |

**Deliverable:** Dashboard shows real wallet balances and recent transactions.

---

### Phase 4: Send Money (Transfers)

| Step | What                              | API Endpoints             |
| ---- | --------------------------------- | ------------------------- |
| 4.1  | Transfer bottom sheet (options)   | —                         |
| 4.2  | Transfer screen (matching design) | —                         |
| 4.3  | Preview transfer (fee breakdown)  | `POST /transfers/preview` |
| 4.4  | Confirm & execute                 | `POST /transfers/execute` |
| 4.5  | Success/error result screen       | —                         |
| 4.6  | Transfer history                  | `GET /transfers/history`  |

**Deliverable:** Full send-money flow with preview, confirm, execute.

---

### Phase 5: Bill Payments

| Step | What                 | API Endpoints         |
| ---- | -------------------- | --------------------- |
| 5.1  | Biller list screen   | `GET /bills/billers`  |
| 5.2  | Bill payment form    | —                     |
| 5.3  | Preview bill payment | `POST /bills/preview` |
| 5.4  | Execute bill payment | `POST /bills/execute` |
| 5.5  | Bill payment history | `GET /bills/history`  |

**Deliverable:** User can pay bills with preview/confirm flow.

---

### Phase 6: Currency Exchange

| Step | What                              | API Endpoints            |
| ---- | --------------------------------- | ------------------------ |
| 6.1  | Exchange screen (matching design) | —                        |
| 6.2  | Exchange rates display            | `GET /exchange/rates`    |
| 6.3  | Get live quote                    | `GET /exchange/quote`    |
| 6.4  | Execute exchange                  | `POST /exchange/execute` |
| 6.5  | Exchange history                  | `GET /exchange/history`  |

**Deliverable:** Currency exchange with live quotes and swap animation.

---

### Phase 7: KYC, Notifications & Settings

| Step | What                   | API Endpoints                    |
| ---- | ---------------------- | -------------------------------- |
| 7.1  | KYC upload screen      | `POST /kyc/upload`               |
| 7.2  | KYC status screen      | `GET /kyc/status`                |
| 7.3  | Notifications list     | `GET /notifications/`            |
| 7.4  | Mark as read           | `PATCH /notifications/{id}/read` |
| 7.5  | Referral code screen   | `GET /referrals/my-code`         |
| 7.6  | Privacy settings       | `GET/PATCH /privacy/settings`    |
| 7.7  | Device management      | `GET/DELETE /devices/`           |
| 7.8  | Change password        | `POST /auth/change-password`     |
| 7.9  | Account details screen | User profile data                |

**Deliverable:** All remaining features complete.

---

### Phase 8: Polish & Testing

| Step | What                                             |
| ---- | ------------------------------------------------ |
| 8.1  | Error handling (network errors, validation)      |
| 8.2  | Loading states for all screens                   |
| 8.3  | Empty states (no transactions, no notifications) |
| 8.4  | Render cold-start handling (50s timeout)         |
| 8.5  | Pull-to-refresh on lists                         |
| 8.6  | End-to-end testing on physical device            |
| 8.7  | Final UI pixel-perfect review vs design          |

**Deliverable:** Production-quality, polished app.

---

## Folder Structure (Final)

```
lib/
├── core/
│   ├── constants/          # API URLs, app constants
│   ├── di/                 # GetIt dependency injection
│   ├── l10n/               # Arabic + English translations
│   ├── network/            # Dio client, JWT interceptor, API exceptions
│   ├── routing/            # GoRouter configuration
│   ├── storage/            # Secure token storage
│   ├── theme/              # AppColors, AppTextStyles, AppTheme
│   └── widgets/            # Shared widgets (AppButton, AppInput, AppCard, etc.)
│
├── features/
│   ├── auth/
│   │   ├── data/           # AuthRemoteDataSource, AuthRepository
│   │   ├── logic/          # AuthCubit, AuthState
│   │   └── ui/             # LoginScreen, RegisterScreen, SplashScreen
│   ├── dashboard/
│   │   ├── data/
│   │   ├── logic/
│   │   └── ui/
│   ├── transfer/
│   ├── bills/
│   ├── exchange/
│   ├── kyc/
│   ├── notifications/
│   ├── referral/
│   └── settings/           # Privacy, Devices, Password, Account
│
└── main.dart
```

---

## Verification Plan

### Per-Phase Verification

After each phase, we verify by:

1. **Build check:** `flutter build apk --debug` must succeed
2. **Run on device:** Install on physical Android phone
3. **API integration:** Test against the live API at `https://fintech-e-wallet.onrender.com`
4. **Visual comparison:** Compare each screen side-by-side with the HTML design

### User Manual Testing

After each phase, I will:

- Provide you with step-by-step instructions to test on your physical phone
- Tell you exactly what to tap and what you should see
- Ask you to confirm it matches the design before moving on

---

## Documentation Plan

Each phase will be documented in a markdown file:

- `PHASE_1.md` — Project setup steps & explanations
- `PHASE_2.md` — Authentication implementation
- `PHASE_3.md` — Dashboard & wallets
- ... and so on

Each file will explain **what** we did, **why** we did it, and contain the **code** with comments.

# Phase 0: Pre-Development Discussion

> **Goal:** Agree on project structure, design style, and development plan before writing any code.

---

## Discussion 1: Project Folder Structure

In Flutter, there are two common approaches to organizing your codebase. I recommend **Option A** for this project, but let me explain both so you can pick.

### Option A: Feature-First (Recommended ✅)

Every feature (auth, wallet, transfers, etc.) has its own folder with all its layers inside. This keeps related code together — when you work on "transfers," everything is in one place.

```
lib/
├── core/                          # Shared code used by all features
│   ├── network/                   # HTTP client, JWT interceptor
│   ├── storage/                   # Secure token storage
│   ├── theme/                     # App colors, text styles, reusable widgets
│   ├── routing/                   # Navigation setup
│   └── constants.dart             # API base URL, timeouts, etc.
│
├── features/                      # One folder per feature
│   ├── auth/                      # Login, Register, Change Password
│   │   ├── data/                  # API calls & data models
│   │   ├── logic/                 # State management (business logic)
│   │   └── ui/                    # Screens & widgets
│   │
│   ├── dashboard/                 # Home screen with wallet balances
│   │   ├── data/
│   │   ├── logic/
│   │   └── ui/
│   │
│   ├── transfer/                  # Send money
│   │   ├── data/
│   │   ├── logic/
│   │   └── ui/
│   │
│   ├── bills/                     # Bill payments
│   ├── exchange/                  # Currency exchange
│   ├── kyc/                       # KYC document upload & status
│   ├── notifications/             # Notification list
│   ├── referral/                  # Referral code sharing
│   ├── settings/                  # Privacy, devices, password change
│   └── splash/                    # Splash screen / loading
│
└── main.dart                      # App entry point
```

**Why I recommend this:**

- Mirrors your backend's module structure (easy to mentally map API → Flutter feature)
- Each feature is self-contained — you can build and test one feature at a time
- Scales well as the app grows
- This is the industry-standard approach for medium-to-large Flutter apps

### Option B: Layer-First

All models in one folder, all screens in another, all services in another. Simpler, but gets messy as the app grows.

```
lib/
├── models/         # All data classes
├── services/       # All API calls
├── providers/      # All state management
├── screens/        # All screens
├── widgets/        # All reusable widgets
└── main.dart
```

**Why I don't recommend this:** As you add features, each folder becomes a long list of unrelated files. Finding the transfer screen, its API call, and its model means jumping between 3+ folders.

### ❓ Question 1

> **Which structure do you prefer: Option A (Feature-First) or Option B (Layer-First)?**

---

## Discussion 2: Design Preferences

Before I propose any UI, I need to understand your taste. Here are some questions:

### ❓ Question 2: Color Theme

> Do you want a **dark theme**, **light theme**, or **both** (with a toggle)?
>
> For a fintech app, dark themes feel premium and modern. Light themes feel clean and trustworthy. Both is ideal but adds complexity.

### ❓ Question 3: Primary Color

> What primary color do you like for the app? Some common fintech choices:
>
> | Color          | Feeling             | Examples            |
> | -------------- | ------------------- | ------------------- |
> | 🔵 Deep Blue   | Trust, stability    | PayPal, Stripe      |
> | 🟢 Green       | Money, growth       | Wise, Cash App      |
> | 🟣 Purple      | Premium, innovation | Nubank, Revolut     |
> | 🔵 Teal/Cyan   | Modern, fresh       | N26, Monzo          |
> | 🟠 Orange/Gold | Energy, warmth      | ING, Bitcoin-themed |
>
> Or tell me a specific hex color if you have a brand color in mind.

### ❓ Question 4: App Name Display

> What name should be shown on the splash screen and app bar? Some options:
>
> - "E-Wallet"
> - "FinWallet"
> - Your own name choice?

### ❓ Question 5: General Style

> Which overall art style do you prefer?
>
> - **A) Glassmorphism** — Frosted glass cards, blur effects, translucent overlays (very trendy)
> - **B) Neumorphism** — Soft raised/inset elements with subtle shadows (elegant but can be less accessible)
> - **C) Clean Material** — Google's Material Design 3, clean cards with rounded corners and elevation (most standard/reliable)
> - **D) Gradient-heavy** — Bold gradients on cards and backgrounds (eye-catching and unique)
>
> I recommend **C or D** for a fintech app — reliable, professional, and still visually impressive.

---

## Discussion 3: Phase-by-Phase Development Plan

Here is my proposed plan for building the entire app. Each phase builds on the previous one.

### Phase 1: Project Setup & Core Architecture

> Set up the Flutter project, install essential packages, create the design system (theme, colors, fonts), configure the HTTP client with JWT authentication, and set up state management and navigation.
>
> **End result:** An empty app that can make authenticated API calls and navigate between screens, with a beautiful theme in place.

### Phase 2: Authentication (Login & Register)

> Build the login screen, registration screen, and splash/loading screen. Handle token storage, auto-login on app restart, and the logout flow.
>
> **End result:** A user can register, login, and stay logged in across app restarts.

### Phase 3: Dashboard & Wallets

> Build the main home screen showing all wallet balances (YER, USD, SAR), recent transactions, and quick-action buttons (Send, Pay Bills, Exchange).
>
> **End result:** After login, the user sees their wallet dashboard with real balances from the API.

### Phase 4: Send Money (Transfers)

> Build the transfer flow: select recipient → enter amount → preview (see fees) → confirm → success. Include transfer history.
>
> **End result:** User can send money to another user and see their transfer history.

### Phase 5: Bill Payments

> Build the bill payment flow: select biller → enter account & amount → preview → confirm → success. Include payment history.
>
> **End result:** User can pay bills (telecom, electricity, internet, water).

### Phase 6: Currency Exchange

> Build the exchange flow: choose currencies → enter amount → get live quote → confirm → success. Include exchange history.
>
> **End result:** User can convert between YER, USD, and SAR.

### Phase 7: KYC, Notifications & Profile

> Build the KYC document upload screen, notification list, referral code sharing, and profile/settings screens (privacy, devices, change password).
>
> **End result:** All remaining features are complete.

### Phase 8: Polish & Final Testing

> Error handling improvements, loading states, empty states, connection timeout handling (for the Render cold-start), final UI/UX polish, and end-to-end testing on physical device.
>
> **End result:** A complete, polished, production-quality app.

### ❓ Question 6

> **Does this phase plan look good to you? Would you like to reorder, merge, or split any phases?**

---

## Discussion 4: Key Library Choices (Preview)

Before Phase 1, I'll need your approval on the key Flutter packages we'll use. Here's a preview of what I'll propose (we'll discuss in detail during Phase 1):

| Purpose              | Package I'll Propose     | Why                                             |
| -------------------- | ------------------------ | ----------------------------------------------- |
| State Management     | `flutter_bloc` (Cubit)   | Industry standard, beginner-friendly with Cubit |
| HTTP Client          | `dio`                    | Interceptors for JWT, retry, timeouts           |
| Secure Storage       | `flutter_secure_storage` | Encrypts JWT tokens on device                   |
| Navigation           | `go_router`              | Declarative routing, deep link support          |
| Dependency Injection | `get_it`                 | Simple service locator pattern                  |

> [!NOTE]
> We won't install all of these at once. We'll add packages one at a time as each phase needs them, and I'll explain what each does.

### ❓ Question 7

> **Any concerns about these packages? Or do you want me to explain what each one does in more detail?**

---

## Summary of Questions

| #   | Question                                               |
| --- | ------------------------------------------------------ |
| Q1  | Feature-First (A) or Layer-First (B) structure?        |
| Q2  | Dark theme, light theme, or both?                      |
| Q3  | What primary color? (blue, green, purple, etc.)        |
| Q4  | What app name for splash screen?                       |
| Q5  | Style: Glassmorphism, Neumorphism, Material, Gradient? |
| Q6  | Is the phase plan okay?                                |
| Q7  | Any concerns about the proposed packages?              |

> **Please answer these questions and I'll finalize everything before we write a single line of code!** 🚀

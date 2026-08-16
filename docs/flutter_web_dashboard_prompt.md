# Flutter Web Admin Dashboard — Full Backend API Reference & Prompt

Copy everything below this line and send it to your Flutter Web project AI assistant.

---

I need to build a **Flutter Web Admin Dashboard** for my existing FinTech E-Wallet Spring Boot backend. The backend is running at `http://localhost:8080`. The Swagger UI is available at `http://localhost:8080/swagger-ui/index.html`.

## Authentication

All protected endpoints require a `Bearer` JWT token in the `Authorization` header.  
Tokens are obtained via `POST /api/v1/auth/login`.  
Some mutating endpoints also require an `Idempotency-Key` header (a UUID).

**Login Payload:**
```json
{
  "phoneNumber": "+967770900001",
  "password": "Password123!",
  "deviceId": "admin-device-01",
  "deviceName": "Admin Dashboard"
}
```

**Login Response** (example):
```json
{
  "accessToken": "eyJ...",
  "refreshToken": "eyJ...",
  "userId": "uuid-string",
  "role": "ADMIN",
  "fullName": "Admin User"
}
```

**Token Refresh:** `POST /api/v1/auth/refresh` with `Authorization: Bearer <refreshToken>`.

---

## Test Accounts

| Role    | Phone           | Password         | Device ID                    | Account Number |
|---------|-----------------|------------------|------------------------------|----------------|
| ADMIN   | +967770900001   | Password123!     | admin-device-01              | 305330789      |
| AGENT   | +967770900002   | Password123!     | agent-device-01              | 130224157      |
| USER    | +967770900003   | NewPassword456!  | customer-device-01           | 724585799      |
| AGENT   | +967771112233   | Password123!     | idempotency-agent-device-01  | 653998708      |

---

## Roles & Access

- `ADMIN` — Full dashboard access (all admin endpoints under `/api/v1/admin/**`).
- `AGENT` — Can perform deposits (`/deposits/agent`) and withdrawals (`/withdrawals/agent`, `/withdrawals/agent/redeem`).
- `USER`  — Standard user. Can do transfers, exchange, bill payments, etc.

---

## Complete API Endpoint Reference

### 1. Auth (`/api/v1/auth`)

| Method | Endpoint               | Auth | Description                          |
|--------|------------------------|------|--------------------------------------|
| POST   | `/auth/register`       | ❌   | Register new user                    |
| POST   | `/auth/login`          | ❌   | Login, returns JWT tokens            |
| POST   | `/auth/refresh`        | ✅   | Refresh access token (send refresh token as Bearer) |
| POST   | `/auth/logout`         | ✅   | Blacklist tokens                     |
| GET    | `/auth/me`             | ✅   | Get authenticated user's full profile |
| POST   | `/auth/change-password`| ✅   | Change password                      |

**Register Payload:**
```json
{
  "phoneNumber": "+967...",
  "password": "...",
  "fullName": "...",
  "deviceId": "...",
  "deviceName": "...",
  "referralCode": "optional"
}
```

**`GET /auth/me` Response** includes: `userId`, `phoneNumber`, `fullName`, `englishFullName`, `email`, `accountNumber`, `kycStatus`, `accountStatus`, `role`, `language`, `referralCode`, `showFullName`, `createdAt`.

---

### 2. Admin Dashboard (`/api/v1/admin`) — ROLE_ADMIN only

| Method | Endpoint                                | Description                                  |
|--------|-----------------------------------------|----------------------------------------------|
| GET    | `/admin/stats/summary`                  | System-wide stats (total users, transactions, volume, fees) |
| GET    | `/admin/users/search?q=query`           | Search users by name/phone/account number    |
| GET    | `/admin/users/{userId}/profile`         | Get full user profile with wallets, transactions, notifications |
| POST   | `/admin/users/{userId}/promote-agent`   | Promote a USER to AGENT role                 |
| GET    | `/admin/transactions?userId=UUID&limit=50` | Get user transactions (max 100)           |
| POST   | `/admin/wallets/{walletId}/freeze`      | Freeze a wallet                              |
| POST   | `/admin/wallets/{walletId}/unfreeze`    | Unfreeze a wallet                            |
| POST   | `/admin/exchange-rates`                 | Set exchange rate                            |
| GET    | `/admin/fees/rules?operationType=TRANSFER&currency=YER` | Get fee rules        |
| POST   | `/admin/fees/rules`                     | Create a fee rule                            |
| GET    | `/admin/kyc/accounts/pending`           | List pending KYC verifications               |
| GET    | `/admin/kyc/accounts`                   | List all KYC accounts                        |
| GET    | `/admin/kyc/accounts/{userId}`          | Get KYC account details for a user           |
| POST   | `/admin/kyc/accounts/{userId}/approve`  | Approve a KYC account                        |
| POST   | `/admin/kyc/accounts/{userId}/pend`     | Set a KYC account to pending review          |
| POST   | `/admin/kyc/documents/{documentId}/approve` | Approve a KYC document                  |

**`GET /admin/stats/summary` Response:**
```json
{
  "totalUsers": 42,
  "totalTransactions": 1500,
  "totalTransactionVolume": 2500000.00,
  "totalSystemFees": 35000.00
}
```

**`GET /admin/users/{userId}/profile` Response:**
```json
{
  "id": "uuid",
  "phoneNumber": "+967...",
  "fullName": "...",
  "email": "...",
  "kycStatus": "APPROVED | PENDING | NOT_SUBMITTED",
  "accountStatus": "ACTIVE | INACTIVE | LOCKED",
  "role": "USER | AGENT | ADMIN",
  "language": "ar",
  "referralCode": "ABC123",
  "accountNumber": "305330789",
  "showFullName": true,
  "failedLoginAttempts": 0,
  "lastLoginAt": "2026-08-10T...",
  "lockedUntil": null,
  "createdAt": "2026-07-01T...",
  "wallets": [
    {
      "id": "wallet-uuid",
      "currency": "YER",
      "balance": 50000.00,
      "status": "ACTIVE",
      "createdAt": "..."
    },
    {
      "id": "wallet-uuid",
      "currency": "USD",
      "balance": 100.00,
      "status": "ACTIVE",
      "createdAt": "..."
    }
  ],
  "wasReferred": false,
  "totalPeopleReferred": 3,
  "recentTransactions": [...],
  "recentNotifications": [...]
}
```

**Freeze Wallet Payload:**
```json
{
  "reason": "Suspicious activity detected"
}
```

**Set Exchange Rate Payload:**
```json
{
  "fromCurrency": "USD",
  "toCurrency": "YER",
  "rate": 250.50
}
```

**Create Fee Rule Payload:**
```json
{
  "operationType": "TRANSFER | DEPOSIT | WITHDRAWAL | EXCHANGE | BILL_PAYMENT",
  "currency": "YER | USD | SAR",
  "feeType": "FLAT | PERCENTAGE",
  "feeValue": 50.00,
  "minAmount": 0,
  "maxAmount": 999999999
}
```

---

### 3. Wallets (`/api/v1/wallets`) — ROLE_USER

| Method | Endpoint                                | Description                                  |
|--------|-----------------------------------------|----------------------------------------------|
| GET    | `/wallets`                              | List all wallets for authenticated user      |
| GET    | `/wallets/{walletId}`                   | Get balance for a specific wallet            |
| GET    | `/wallets/{walletId}/transactions`      | Paginated transaction history (params: `type`, `startDate`, `endDate`, `page`, `size`) |
| POST   | `/wallets/transfer`                     | Transfer money (legacy endpoint, requires Idempotency-Key) |

**Currencies enum:** `YER`, `USD`, `SAR`  
**Wallet statuses:** `ACTIVE`, `FROZEN`, `CLOSED`  
**Entry types (for filtering):** `CREDIT`, `DEBIT`

---

### 4. Transfers (`/api/v1/transfers`) — ROLE_USER

| Method | Endpoint                  | Headers              | Description                          |
|--------|---------------------------|----------------------|--------------------------------------|
| POST   | `/transfers/preview`      | Auth                 | Preview transfer (fee breakdown)     |
| POST   | `/transfers/execute`      | Auth + Idempotency   | Execute the transfer                 |
| GET    | `/transfers/{id}`         | Auth                 | Get transfer details                 |
| GET    | `/transfers/history?limit=20` | Auth             | List transfer history (sent + received) |
| POST   | `/transfers/receive`      | Auth + Idempotency   | Claim a pending transfer             |
| POST   | `/transfers/cancel`       | Auth + Idempotency   | Cancel a pending transfer            |

**Transfer statuses:** `COMPLETED`, `REVERSED`, `PENDING`, `UNCLAIMED`, `CANCELLED`

**Preview Payload:**
```json
{
  "recipientAccountNumber": "724585799",
  "targetPhoneNumber": null,
  "amount": 1000,
  "currency": "YER"
}
```

**Execute Payload:**
```json
{
  "recipientAccountNumber": "724585799",
  "targetPhoneNumber": null,
  "amount": 1000,
  "currency": "YER",
  "description": "Rent payment"
}
```

**Receive (Claim) Payload:**
```json
{
  "transferNumber": "TRF-20260805-A1B2C3",
  "processNumber": "uuid-of-transaction"
}
```

**Cancel Payload:**
```json
{
  "transferNumber": "TRF-20260805-A1B2C3",
  "processNumber": "uuid-of-transaction",
  "currency": "YER",
  "reason": "Sent to wrong number"
}
```

---

### 5. Deposits (`/api/v1/deposits`) — ROLE_AGENT

| Method | Endpoint             | Headers              | Description                    |
|--------|----------------------|----------------------|--------------------------------|
| POST   | `/deposits/agent`    | Auth + Idempotency   | Agent deposits cash into user's wallet |
| GET    | `/deposits/history?limit=20` | Auth         | Agent deposit history          |

**Agent Deposit Payload:**
```json
{
  "userAccountNumber": "724585799",
  "amount": 5000,
  "currency": "YER",
  "description": "Cash deposit"
}
```

---

### 6. Withdrawals (`/api/v1/withdrawals`)

| Method | Endpoint                       | Role  | Headers            | Description                          |
|--------|--------------------------------|-------|--------------------|--------------------------------------|
| POST   | `/withdrawals/agent`           | AGENT | Auth + Idempotency | Agent withdraws from user wallet     |
| GET    | `/withdrawals/history?limit=20`| AGENT | Auth               | Agent withdrawal history             |
| POST   | `/withdrawals/request`         | USER  | Auth               | User creates withdrawal request (gets OTP code) |
| GET    | `/withdrawals/my-requests`     | USER  | Auth               | User views their withdrawal requests |
| DELETE | `/withdrawals/request/{id}`    | USER  | Auth               | User cancels a withdrawal request    |
| POST   | `/withdrawals/agent/redeem`    | AGENT | Auth               | Agent redeems user's OTP code        |

**User Withdrawal Request Payload:**
```json
{
  "amount": 2000,
  "currency": "YER",
  "description": "Cash withdrawal"
}
```

**Agent Redeem Payload:**
```json
{
  "otpCode": "123456"
}
```

---

### 7. Exchange (`/api/v1/exchange`)

| Method | Endpoint                     | Auth | Description                          |
|--------|------------------------------|------|--------------------------------------|
| GET    | `/exchange/rates`            | ❌   | Get all exchange rates               |
| GET    | `/exchange/quote?from=USD&to=YER&amount=100` | ✅ USER | Get 30-second exchange quote |
| POST   | `/exchange/execute`          | ✅ USER + Idempotency | Execute exchange            |
| GET    | `/exchange/history?limit=20` | ✅ USER | Exchange history                   |

**Execute Exchange Payload:**
```json
{
  "quoteId": "uuid-from-quote-response",
  "fromCurrency": "USD",
  "toCurrency": "YER",
  "amount": 100
}
```

---

### 8. Bill Payments (`/api/v1/bills`)

| Method | Endpoint                  | Auth     | Description                       |
|--------|---------------------------|----------|-----------------------------------|
| GET    | `/bills/billers?category=TELECOM` | ❌ | List billers (categories: TELECOM, ELECTRICITY, WATER, INTERNET, GOVERNMENT) |
| POST   | `/bills/preview`          | ✅ USER  | Preview bill payment              |
| POST   | `/bills/execute`          | ✅ USER + Idempotency | Execute bill payment     |
| GET    | `/bills/history`          | ✅ USER  | Bill payment history              |

---

### 9. KYC (`/api/v1/kyc`) — ROLE_USER

| Method | Endpoint          | Description                          |
|--------|-------------------|--------------------------------------|
| POST   | `/kyc/upload`     | Upload KYC documents (multipart: idFront, idBack, selfie) |
| GET    | `/kyc/status`     | Get user's KYC status                |

---

### 10. Notifications (`/api/v1/notifications`) — ROLE_USER

| Method | Endpoint                        | Description                      |
|--------|---------------------------------|----------------------------------|
| GET    | `/notifications?limit=20`       | List notifications               |
| GET    | `/notifications/unread-count`   | Get unread notification count    |
| PATCH  | `/notifications/{id}/read`      | Mark one notification as read    |
| POST   | `/notifications/mark-all-read`  | Mark all notifications as read   |

---

### 11. Referrals (`/api/v1/referrals`) — ROLE_USER

| Method | Endpoint               | Description                       |
|--------|------------------------|-----------------------------------|
| GET    | `/referrals/my-code`   | Get user's referral code          |
| GET    | `/referrals/stats`     | Get referral statistics           |
| GET    | `/referrals/history?limit=20` | Get referral history       |

---

### 12. Devices (`/api/v1/devices`)

| Method | Endpoint               | Auth | Description                       |
|--------|------------------------|------|-----------------------------------|
| GET    | `/devices`             | ✅   | List trusted devices              |
| DELETE | `/devices/{deviceId}`  | ✅   | Revoke a device                   |
| POST   | `/devices/request-otp` | ❌   | Request OTP for new device        |
| POST   | `/devices/verify-otp`  | ❌   | Verify OTP and register device    |

---

### 13. Privacy (`/api/v1/privacy`) — ROLE_USER

| Method | Endpoint              | Description                       |
|--------|-----------------------|-----------------------------------|
| GET    | `/privacy/settings`   | Get privacy settings              |
| PATCH  | `/privacy/settings`   | Update privacy settings           |

---

### 14. Limits (`/api/v1/limits`) — ROLE_USER

| Method | Endpoint    | Description                          |
|--------|-------------|--------------------------------------|
| GET    | `/limits`   | Get transaction limits for user tier |

---

## Dashboard Pages to Build

### Page 1: Login Screen
- Simple admin login form (phone + password + device ID).
- Store JWT tokens securely (e.g., in memory or secure storage).

### Page 2: Dashboard Home (Overview)
- **Stats Cards:** Total Users, Total Transactions, Total Volume, Total Fees (from `GET /admin/stats/summary`).
- **Quick Actions:** Links to User Management, KYC Reviews, Fee Management, Exchange Rates.

### Page 3: User Management
- **Search Bar:** Search users via `GET /admin/users/search?q=...`.
- **User Table:** Display phone, name, account number, role, KYC status, account status.
- **User Detail Modal/Page:** Click a user → show full profile from `GET /admin/users/{userId}/profile`.
  - Show wallets with balances.
  - Show recent transactions and notifications.
  - **Actions:** Freeze/Unfreeze wallet, Promote to Agent.

### Page 4: KYC Management
- **Pending Reviews Table:** from `GET /admin/kyc/accounts/pending`.
- **All KYC Accounts Table:** from `GET /admin/kyc/accounts`.
- **Detail View:** Click a row → `GET /admin/kyc/accounts/{userId}` → show documents, approve/pend actions.

### Page 5: Fee Management
- **View Fee Rules:** `GET /admin/fees/rules?operationType=TRANSFER&currency=YER`.
- **Create Fee Rule Form:** Operation type dropdown, currency dropdown, fee type (FLAT/PERCENTAGE), value, min/max amount.

### Page 6: Exchange Rate Management
- **Current Rates:** `GET /exchange/rates` (public).
- **Set Rate Form:** From currency, To currency, Rate value.

### Page 7: Transaction Viewer
- Select a user → view their transactions from `GET /admin/transactions?userId=...&limit=50`.

---

## Design Requirements
- **Premium, modern dark theme** with glassmorphism cards and gradients.
- **Responsive layout** that works on desktop browsers.
- Use **Google Fonts** (Inter or Outfit).
- Smooth transitions and micro-animations.
- Sidebar navigation with icons.
- Status badges with color-coded chips (green=active, red=frozen, yellow=pending).
- Data tables with sorting, search, and pagination.
- Toast notifications for success/error feedback.

---

## Technical Requirements
- Flutter Web project using Riverpod or Bloc for state management.
- Dio for HTTP networking.
- Router (go_router) for navigation.
- Store auth tokens in memory (or SharedPreferences for persistence across refreshes).
- Add interceptors for automatic token refresh on 401 responses.
- Add Idempotency-Key header automatically for POST/PUT/DELETE requests.


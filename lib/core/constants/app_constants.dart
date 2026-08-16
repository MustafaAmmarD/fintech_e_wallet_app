/// ============================================================
/// API Constants
/// ============================================================
/// All backend URLs and configuration in one place.
///
/// WHY: If the backend URL changes (e.g., from Render free tier
/// to a production server), we only update this file.
/// ============================================================

class ApiConstants {
  ApiConstants._();

  /// Base URL for the Spring Boot backend
  /// (Laptop IP on mobile hotspot)
  static const String baseUrl = 'http://10.129.22.117:8080/api/v1';

  /// Connection timeout (50s because Render cold-starts take ~30-i50s)
  static const Duration connectTimeout = Duration(seconds: 50);

  /// Receive timeout
  static const Duration receiveTimeout = Duration(seconds: 30);

  // ── Auth Endpoints ──────────────────────────────────────
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refreshToken = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String changePassword = '/auth/change-password';
  static const String profile = '/auth/me';

  // ── Wallet Endpoints ────────────────────────────────────
  static const String wallets = '/wallets';

  // ── Transfer Endpoints ──────────────────────────────────
  static const String transferPreview = '/transfers/preview';
  static const String transferExecute = '/transfers/execute';
  static const String transferHistory = '/transfers/history';
  static const String transferReceive = '/transfers/receive';
  static const String transferCancel = '/transfers/cancel';

  // ── Bill Endpoints ──────────────────────────────────────
  static const String billers = '/bills/billers';
  static const String billPreview = '/bills/preview';
  static const String billExecute = '/bills/execute';
  static const String billHistory = '/bills/history';

  // ── Exchange Endpoints ──────────────────────────────────
  static const String exchangeRates = '/exchange/rates';
  static const String exchangeQuote = '/exchange/quote';
  static const String exchangeExecute = '/exchange/execute';
  static const String exchangeHistory = '/exchange/history';

  // ── KYC Endpoints ───────────────────────────────────────
  static const String kycUpload = '/kyc/upload';
  static const String kycStatus = '/kyc/status';

  // ── Notification Endpoints ──────────────────────────────
  static const String notifications = '/notifications';
  static const String unreadCount = '/notifications/unread-count';

  // ── Referral Endpoints ──────────────────────────────────
  static const String referralCode = '/referrals/my-code';

  // ── Privacy Endpoints ───────────────────────────────────
  static const String privacySettings = '/privacy/settings';

  // ── Limits Endpoints ────────────────────────────────────
  static const String limits = '/limits';

  // ── Device Endpoints ────────────────────────────────────
  static const String devices = '/devices';
}

/// ============================================================
/// Storage Keys
/// ============================================================
/// Keys for Flutter Secure Storage (encrypted key-value store).
/// ============================================================

class StorageKeys {
  StorageKeys._();

  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String userId = 'user_id';
  static const String userName = 'user_name';
  static const String userPhone = 'user_phone';
  static const String deviceId = 'device_id';
  static const String appLanguage = 'app_language';
}

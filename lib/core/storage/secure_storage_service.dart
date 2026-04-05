import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../constants/app_constants.dart';

/// ============================================================
/// SecureStorageService — Encrypted Token Storage
/// ============================================================
/// Wraps Flutter Secure Storage to encrypt sensitive data
/// like JWT tokens on the device.
///
/// WHY: Storing tokens in plain SharedPreferences is INSECURE.
/// Flutter Secure Storage uses:
///   - Android: EncryptedSharedPreferences (AES-256)
///   - iOS: Keychain Services
/// ============================================================

class SecureStorageService {
  final FlutterSecureStorage _storage;

  SecureStorageService()
    : _storage = const FlutterSecureStorage(
        aOptions: AndroidOptions(encryptedSharedPreferences: true),
      );

  // ── Token Operations ────────────────────────────────────

  /// Save access token after login
  Future<void> saveAccessToken(String token) async {
    await _storage.write(key: StorageKeys.accessToken, value: token);
  }

  /// Get stored access token (returns null if not logged in)
  Future<String?> getAccessToken() async {
    return await _storage.read(key: StorageKeys.accessToken);
  }

  /// Save refresh token after login
  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: StorageKeys.refreshToken, value: token);
  }

  /// Get stored refresh token
  Future<String?> getRefreshToken() async {
    return await _storage.read(key: StorageKeys.refreshToken);
  }

  // ── User Info Operations ────────────────────────────────

  /// Save user ID
  Future<void> saveUserId(String id) async {
    await _storage.write(key: StorageKeys.userId, value: id);
  }

  /// Get user ID
  Future<String?> getUserId() async {
    return await _storage.read(key: StorageKeys.userId);
  }

  /// Save user name
  Future<void> saveUserName(String name) async {
    await _storage.write(key: StorageKeys.userName, value: name);
  }

  /// Get user name
  Future<String?> getUserName() async {
    return await _storage.read(key: StorageKeys.userName);
  }

  /// Save user phone
  Future<void> saveUserPhone(String phone) async {
    await _storage.write(key: StorageKeys.userPhone, value: phone);
  }

  /// Get user phone
  Future<String?> getUserPhone() async {
    return await _storage.read(key: StorageKeys.userPhone);
  }

  // ── Session Operations ──────────────────────────────────

  /// Check if user is logged in (has an access token)
  Future<bool> isLoggedIn() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  /// Clear ALL stored data (used on logout)
  /// Note: deviceId is NOT cleared — it persists across sessions
  Future<void> clearAll() async {
    final deviceId = await _storage.read(key: StorageKeys.deviceId);
    await _storage.deleteAll();
    // Restore deviceId — it should survive logout
    if (deviceId != null) {
      await _storage.write(key: StorageKeys.deviceId, value: deviceId);
    }
  }

  // ── Language ──────────────────────────────────────────────

  Future<void> saveLanguage(String languageCode) async {
    await _storage.write(key: StorageKeys.appLanguage, value: languageCode);
  }

  Future<String?> getLanguage() async {
    return await _storage.read(key: StorageKeys.appLanguage);
  }

  // ── Device ID ────────────────────────────────────────────

  /// Get or create a unique device UUID.
  /// Generated once on first launch, reused forever after.
  Future<String> getOrCreateDeviceId() async {
    final existing = await _storage.read(key: StorageKeys.deviceId);
    if (existing != null && existing.isNotEmpty) return existing;

    final newId = _generateUuidV4();
    await _storage.write(key: StorageKeys.deviceId, value: newId);
    return newId;
  }

  /// Simple UUID v4 generator (no external package needed)
  String _generateUuidV4() {
    final rng = Random.secure();
    final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40; // version 4
    bytes[8] = (bytes[8] & 0x3f) | 0x80; // variant 1
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
        '${hex.substring(12, 16)}-${hex.substring(16, 20)}-'
        '${hex.substring(20, 32)}';
  }
}

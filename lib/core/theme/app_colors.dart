import 'package:flutter/material.dart';

/// ============================================================
/// AppColors — Design System Colors
/// ============================================================
/// Extracted from wallet-ui-design-main CSS variables.
/// These are the EXACT colors used in the HTML prototype.
///
/// WHY: Having all colors in one place means if the brand
/// colors change, we only update this file.
/// ============================================================

class AppColors {
  AppColors._(); // Private constructor — no instances

  // ── Brand Colors ──────────────────────────────────────────
  /// Navy Blue — Headers, text, drawer header, primary actions
  static const Color primary = Color(0xFF1B3A5C);

  static const Color accent = Color(0xFFE8722A);
  
  /// Orange Background — Active states
  static const Color accentBg = Color(0xFFFFF5EC);

  // ── Background Colors ─────────────────────────────────────
  /// Main screen background
  static const Color background = Color(0xFFFFFFFF);

  /// Secondary background (cards, sections)
  static const Color backgroundSecondary = Color(0xFFF5F5F5);

  /// Light orange background (accent highlights)
  static const Color accentBackground = Color(0xFFFFF3EB);

  /// Light blue background (exchange rate cards)
  static const Color blueLight = Color(0xFFEBF3FA);

  // ── Text Colors ───────────────────────────────────────────
  /// Primary text (dark navy)
  static const Color textPrimary = Color(0xFF1B3A5C);

  /// Secondary text (muted)
  static const Color textSecondary = Color(0xFF6B7B8D);

  /// Light text (placeholders, hints)
  static const Color textLight = Color(0xFF9EA8B4);

  // ── State Colors ──────────────────────────────────────────
  /// Success (verified badges, completed states)
  static const Color success = Color(0xFF27AE60);

  /// Error/Danger (delete account, error states)
  static const Color error = Color(0xFFE74C3C);

  /// Warning (note boxes, pending states)
  static const Color warning = Color(0xFFF39C12);

  // ── Border & Divider ──────────────────────────────────────
  /// Border color for cards and inputs
  static const Color border = Color(0xFFE0E0E0);

  /// Divider color (lighter than border)
  static const Color divider = Color(0xFFF0F0F0);

  // ── Accent Variants ───────────────────────────────────────
  /// Light accent (disabled buttons)
  static const Color accentLight = Color(0xFFF5C6A0);

  /// Blue border for exchange cards
  static const Color blueBorder = Color(0xFFB8D8F0);

  // ── Common ────────────────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  /// WhatsApp green
  static const Color whatsapp = Color(0xFF25D366);
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ============================================================
/// AppTextStyles — Typography Design System
/// ============================================================
/// Uses the Cairo font via google_fonts package.
///
/// Font sizes from the design CSS:
///   --font-size-xs:   11px
///   --font-size-sm:   13px
///   --font-size-base: 15px
///   --font-size-md:   17px
///   --font-size-lg:   22px
///   --font-size-xl:   28px
///
/// WHY: Centralized text styles ensure consistency across
/// every screen. Think of this as your design tokens.
/// ============================================================

class AppTextStyles {
  AppTextStyles._();

  // ── Heading Styles ────────────────────────────────────────

  /// Page titles (28px, ExtraBold)
  /// Used for: Login title "مرحباً بك", screen headings
  static TextStyle headingXL = GoogleFonts.cairo(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    height: 1.3,
  );

  /// Section titles (22px, Bold)
  /// Used for: Balance amount, section headers "الخدمات"
  static TextStyle headingLG = GoogleFonts.cairo(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    height: 1.3,
  );

  /// Card titles (17px, Bold)
  /// Used for: Drawer name, card titles, form section labels
  static TextStyle headingMD = GoogleFonts.cairo(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    height: 1.4,
  );

  // ── Body Styles ───────────────────────────────────────────

  /// Default body text (15px, Regular)
  /// Used for: Normal paragraphs, descriptions
  static TextStyle bodyBase = GoogleFonts.cairo(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  /// Semibold body (15px, SemiBold)
  /// Used for: Button labels, important body text
  static TextStyle bodySemiBold = GoogleFonts.cairo(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 1.5,
  );

  // ── Small Styles ──────────────────────────────────────────

  /// Small text (13px, Regular)
  /// Used for: Info row values, menu items, secondary info
  static TextStyle bodySM = GoogleFonts.cairo(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  /// Small semibold (13px, SemiBold)
  /// Used for: Menu item labels, badge text, drawer items
  static TextStyle bodySMSemiBold = GoogleFonts.cairo(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 1.5,
  );

  // ── Extra Small Styles ────────────────────────────────────

  /// Extra small text (11px, Regular)
  /// Used for: Labels, hints, timestamps
  static TextStyle bodyXS = GoogleFonts.cairo(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  /// Extra small semibold (11px, SemiBold)
  /// Used for: Badges, chips, status text
  static TextStyle bodyXSSemiBold = GoogleFonts.cairo(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.5,
  );

  // ── Button Styles ─────────────────────────────────────────

  /// Primary button text (15px, Bold)
  static TextStyle button = GoogleFonts.cairo(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    height: 1.3,
  );

  /// Small button text (13px, Bold)
  static TextStyle buttonSmall = GoogleFonts.cairo(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    height: 1.3,
  );
}

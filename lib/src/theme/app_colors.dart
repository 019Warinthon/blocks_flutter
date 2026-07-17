import 'package:flutter/material.dart';

/// Color tokens matching blocks.so design system
class AppColors {
  AppColors._();

  // ── Light Mode ──────────────────────────────────────────────
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color foregroundLight = Color(0xFF09090B);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardForegroundLight = Color(0xFF09090B);
  static const Color primaryLight = Color(0xFF18181B);
  static const Color primaryForegroundLight = Color(0xFFFAFAFA);
  static const Color secondaryLight = Color(0xFFF4F4F5);
  static const Color secondaryForegroundLight = Color(0xFF18181B);
  static const Color mutedLight = Color(0xFFF4F4F5);
  static const Color mutedForegroundLight = Color(0xFF71717A);
  static const Color accentLight = Color(0xFFF4F4F5);
  static const Color accentForegroundLight = Color(0xFF18181B);
  static const Color borderLight = Color(0xFFE4E4E7);
  static const Color inputLight = Color(0xFFE4E4E7);
  static const Color ringLight = Color(0xFF71717A);
  static const Color destructiveLight = Color(0xFFEF4444);
  static const Color destructiveForegroundLight = Color(0xFFFAFAFA);

  // ── Dark Mode ────────────────────────────────────────────────
  static const Color backgroundDark = Color(0xFF09090B);
  static const Color foregroundDark = Color(0xFFFAFAFA);
  static const Color cardDark = Color(0xFF18181B);
  static const Color cardForegroundDark = Color(0xFFFAFAFA);
  static const Color primaryDark = Color(0xFFFAFAFA);
  static const Color primaryForegroundDark = Color(0xFF18181B);
  static const Color secondaryDark = Color(0xFF27272A);
  static const Color secondaryForegroundDark = Color(0xFFFAFAFA);
  static const Color mutedDark = Color(0xFF27272A);
  static const Color mutedForegroundDark = Color(0xFFA1A1AA);
  static const Color accentDark = Color(0xFF27272A);
  static const Color accentForegroundDark = Color(0xFFFAFAFA);
  static const Color borderDark = Color(0xFF27272A);
  static const Color inputDark = Color(0xFF27272A);
  static const Color ringDark = Color(0xFF52525B);
  static const Color destructiveDark = Color(0xFFEF4444);
  static const Color destructiveForegroundDark = Color(0xFFFAFAFA);

  // ── Shared / Semantic ────────────────────────────────────────
  static const Color success = Color(0xFF22C55E);
  static const Color successBackground = Color(0xFFDCFCE7);
  static const Color successForeground = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningBackground = Color(0xFFFEF3C7);
  static const Color warningForeground = Color(0xFFD97706);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoBackground = Color(0xFFDFEFFE);
  static const Color infoForeground = Color(0xFF2563EB);

  // ── Input / Form ─────────────────────────────────────────────
  /// Near-white input background (light mode)
  static const Color inputBackgroundLight = Color(0xFFFAFAFA);
  /// Disabled input fill (dark mode)
  static const Color disabledFillDark = Color(0xFF3F3F46);
  /// Disabled input fill (light mode) — same as secondaryLight
  static const Color disabledFillLight = Color(0xFFF4F4F5);

  // ── Chart / Data Visualization Palette ───────────────────────
  static const Color chartIndigo   = Color(0xFF6366F1); // Indigo-500
  static const Color chartCyan     = Color(0xFF06B6D4); // Cyan-500
  static const Color chartAmber    = Color(0xFFF59E0B); // Amber-500
  static const Color chartGreen    = Color(0xFF22C55E); // Green-500
  static const Color chartPurple   = Color(0xFFA855F7); // Purple-500
  static const Color chartRed      = Color(0xFFEF4444); // Red-500
  static const Color chartBlue     = Color(0xFF3B82F6); // Blue-500
  static const Color chartOrange   = Color(0xFFF97316); // Orange-500
  static const Color chartNeutral  = Color(0xFFA1A1AA); // Zinc-400

  // ── Spacing ──────────────────────────────────────────────────
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacing2xl = 48.0;

  // ── Border Radius ────────────────────────────────────────────
  static const double radiusSm = 6.0;
  static const double radiusMd = 8.0;
  static const double radiusLg = 10.0;
  static const double radiusXl = 14.0;
  static const double radiusFull = 9999.0;
}

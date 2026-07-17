import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Text styles matching blocks.so typography (Inter font)
class AppTextStyles {
  AppTextStyles._();

  // ── Font sizes ───────────────────────────────────────────────
  static const double _xs = 12.0;
  static const double _sm = 14.0;
  static const double _base = 16.0;
  static const double _lg = 18.0;
  static const double _xl = 20.0;
  static const double _xxl = 24.0;
  static const double _xxxl = 30.0;
  static const double _xxxxl = 36.0;

  // ── Base builder ────────────────────────────────────────────
  static TextStyle _inter({
    required double size,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? height,
    double? letterSpacing,
  }) =>
      GoogleFonts.inter(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height ?? 1.5,
        letterSpacing: letterSpacing,
      );

  // ── Display ─────────────────────────────────────────────────
  static TextStyle display({Color? color}) => _inter(
        size: _xxxxl,
        weight: FontWeight.w700,
        color: color,
        height: 1.1,
        letterSpacing: -0.02,
      );

  static TextStyle h1({Color? color}) => _inter(
        size: _xxxl,
        weight: FontWeight.w700,
        color: color,
        height: 1.2,
        letterSpacing: -0.01,
      );

  static TextStyle h2({Color? color}) => _inter(
        size: _xxl,
        weight: FontWeight.w600,
        color: color,
        height: 1.3,
      );

  static TextStyle h3({Color? color}) => _inter(
        size: _xl,
        weight: FontWeight.w600,
        color: color,
        height: 1.4,
      );

  static TextStyle h4({Color? color}) => _inter(
        size: _lg,
        weight: FontWeight.w600,
        color: color,
        height: 1.4,
      );

  // ── Body ─────────────────────────────────────────────────────
  static TextStyle bodyLarge({Color? color}) => _inter(
        size: _lg,
        color: color,
      );

  static TextStyle body({Color? color}) => _inter(
        size: _base,
        color: color,
      );

  static TextStyle bodySmall({Color? color}) => _inter(
        size: _sm,
        color: color,
      );

  // ── Label ────────────────────────────────────────────────────
  static TextStyle labelLarge({Color? color}) => _inter(
        size: _sm,
        weight: FontWeight.w500,
        color: color,
      );

  static TextStyle label({Color? color}) => _inter(
        size: _sm,
        weight: FontWeight.w500,
        color: color,
      );

  static TextStyle labelSmall({Color? color}) => _inter(
        size: _xs,
        weight: FontWeight.w500,
        color: color,
        letterSpacing: 0.02,
      );

  // ── Caption / Helper ────────────────────────────────────────
  static TextStyle caption({Color? color}) => _inter(
        size: _xs,
        color: color,
      );

  // ── Button ──────────────────────────────────────────────────
  static TextStyle button({Color? color}) => _inter(
        size: _sm,
        weight: FontWeight.w500,
        color: color,
        height: 1.0,
      );

  // ── Code / Mono ─────────────────────────────────────────────
  static TextStyle mono({double size = _sm, Color? color}) =>
      TextStyle(
        fontFamily: 'monospace',
        fontSize: size,
        color: color,
        height: 1.5,
      );
}

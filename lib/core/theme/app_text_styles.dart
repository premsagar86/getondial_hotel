import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Premium type system — Sora for display/headings (geometric, confident),
/// Inter for body copy (highly legible at small sizes).
class AppTextStyles {
  AppTextStyles._();

  static TextStyle _sora(double size, FontWeight weight, {Color? color, double? height, double? letterSpacing}) =>
      GoogleFonts.sora(
        fontSize: size,
        fontWeight: weight,
        color: color ?? AppColors.textPrimary,
        height: height,
        letterSpacing: letterSpacing,
      );

  static TextStyle _inter(double size, FontWeight weight, {Color? color, double? height, double? letterSpacing}) =>
      GoogleFonts.inter(
        fontSize: size,
        fontWeight: weight,
        color: color ?? AppColors.textSecondary,
        height: height,
        letterSpacing: letterSpacing,
      );

  // Display / Hero
  static TextStyle displayXl({Color? color}) =>
      _sora(56, FontWeight.w700, color: color, height: 1.05, letterSpacing: -1.2);
  static TextStyle displayLg({Color? color}) =>
      _sora(44, FontWeight.w700, color: color, height: 1.08, letterSpacing: -0.8);
  static TextStyle displayMd({Color? color}) =>
      _sora(34, FontWeight.w700, color: color, height: 1.1, letterSpacing: -0.5);

  // Headings
  static TextStyle h1({Color? color}) => _sora(30, FontWeight.w700, color: color, letterSpacing: -0.4);
  static TextStyle h2({Color? color}) => _sora(24, FontWeight.w700, color: color, letterSpacing: -0.3);
  static TextStyle h3({Color? color}) => _sora(20, FontWeight.w600, color: color);
  static TextStyle h4({Color? color}) => _sora(17, FontWeight.w600, color: color);

  // Body
  static TextStyle bodyLg({Color? color}) => _inter(16, FontWeight.w400, color: color, height: 1.5);
  static TextStyle bodyMd({Color? color}) => _inter(14, FontWeight.w400, color: color, height: 1.5);
  static TextStyle bodySm({Color? color}) => _inter(12.5, FontWeight.w400, color: color, height: 1.4);

  // Labels / buttons
  static TextStyle labelLg({Color? color}) => _inter(15, FontWeight.w600, color: color ?? AppColors.textPrimary);
  static TextStyle labelMd({Color? color}) => _inter(13, FontWeight.w600, color: color ?? AppColors.textPrimary);
  static TextStyle overline({Color? color}) => _inter(
        12,
        FontWeight.w600,
        color: color ?? AppColors.brandRed,
        letterSpacing: 2.2,
      );

  static TextStyle price({Color? color}) => _sora(22, FontWeight.w700, color: color ?? AppColors.textPrimary);
}

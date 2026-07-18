import 'package:flutter/material.dart';

/// GetOnDial visual identity — Premium red/coral branding with
/// bold red accents used across CTAs, buttons and interactive elements.
class AppColors {
  AppColors._();

  // Base surfaces
  static const Color background = Color(0xFFF8F8F8);
  static const Color backgroundAlt = Color(0xFFF0F0F0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceElevated = Color(0xFFFAFAFA);

  // Glass
  static const Color glassFill = Color(0x14000000);
  static const Color glassBorder = Color(0x26CCCCCC);
  static const Color glassHighlight = Color(0x33EEEEEE);

  // Brand gradient stops - Red/Coral theme
  static const Color brandRed = Color(0xFFEE3535);
  static const Color brandRedDark = Color(0xFFD42B2B);
  static const Color brandRedLight = Color(0xFFF15555);
  static const Color brandRedAccent = Color(0xFFFB6B6B);
  static const Color brandRedBold = Color(0xFFC41E1E);

  // Text
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textMuted = Color(0xFF999999);

  // Status
  static const Color success = Color(0xFF34D399);
  static const Color warning = Color(0xFFFBBF24);
  static const Color error = Color(0xFFEE3535);
  static const Color gold = Color(0xFFF5C451);

  // Gradients
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brandRed, brandRedLight, brandRedAccent],
  );

  static const LinearGradient brandGradientSoft = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [brandRed, brandRedDark],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFF6B6B), Color(0xFFEE3535), Color(0xFFD42B2B)],
  );

  static RadialGradient glow(Color color, {double opacity = 0.35}) =>
      RadialGradient(
        colors: [color.withOpacity(opacity), color.withOpacity(0)],
      );

  static const List<Color> auroraColors = [brandRed, brandRedLight, brandRedAccent];
}

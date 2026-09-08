import 'package:flutter/material.dart';

/// शिल्पkaar Design System - Custom Artisan Palette
/// Custom Palette:
/// 1. #772F1A (Deep Rust Terracotta)
/// 2. #F58549 (Warm Terracotta Orange)
/// 3. #F2A65A (Terracotta Amber)
/// 4. #EEC170 (Warm Sand Gold)
/// 5. #585123 (Deep Bronze Olive)
abstract class AppColors {
  // Exact 5-Color User Palette
  static const Color deepRust = Color(0xFF772F1A);        // #772F1A
  static const Color warmTerracotta = Color(0xFFF58549);   // #F58549
  static const Color terracottaAmber = Color(0xFFF2A65A);  // #F2A65A
  static const Color warmSand = Color(0xFFEEC170);         // #EEC170
  static const Color deepBronze = Color(0xFF585123);       // #585123

  // Core Brand Mappings
  static const Color terracotta = deepRust;
  static const Color terracottaDark = deepBronze;
  static const Color terracottaLight = Color(0xFFFDF6ED);
  static const Color saffron = terracottaAmber;

  // Background & Surfaces
  static const Color warmCream = Color(0xFFFEFAEE);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color surfaceSubtle = Color(0xFFF9F7EE);

  // Marketplace Brand Badges
  static const Color gemBlue = Color(0xFF0284C7);
  static const Color amazonOrange = Color(0xFFFF9900);
  static const Color flipkartYellow = Color(0xFFFFE500);
  static const Color ondcGreen = Color(0xFF059669);

  // Status & Feedback
  static const Color success = Color(0xFF16A34A);
  static const Color forestGreen = Color(0xFF15803D);
  static const Color warning = Color(0xFFEA580C);
  static const Color error = Color(0xFFDC2626);

  // Typography Colors
  static const Color textPrimary = deepBronze;             // #585123
  static const Color textSecondary = Color(0xFF6B5E4B);
  static const Color textMuted = Color(0xFF9E927A);
  static const Color textLight = Color(0xFFFFFFFF);
}

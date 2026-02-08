import 'package:flutter/material.dart';

class AppColors {
  // Deep Dark Background (Hex #050510)
  static const Color background = Color(0xFF050510);

  // Surface with transparency for glass
  static const Color surface = Color(0xFF13151A);
  static const Color surfaceGlass = Color(0xB313151A); // ~70% opacity for better blur visibility

  // Electric Blue / Cyan Accents (Hex #007AFF or #00F0FF)
  static const Color primary = Color(0xFF007AFF);
  static const Color primaryDark = Color(0xFF0055BB);
  static const Color primaryLight = Color(0xFF4DA3FF);

  // Cyan for secondary/active glow
  static const Color accent = Color(0xFF00F0FF);

  // Text Hierarchy
  static const Color textPrimary = Color(0xFFFFFFFF); // 100%
  static const Color textSecondary = Color(0x99FFFFFF); // 60%
  static const Color textTertiary = Color(0x66FFFFFF); // 40%

  // Borders
  static const Color border = Color(0xFF2F333D);
  static const Color borderHighlight = Color(0x33FFFFFF); // 20% white for glass border

  static const Color success = Color(0xFF00E676);
  static const Color error = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFAB40);

  static const Color transparent = Colors.transparent;
  static const Color black = Colors.black;
  static const Color white = Colors.white;
}

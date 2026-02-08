import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppShadows {
  static const BoxShadow card = BoxShadow(
    color: Color(0x33000000), // 20% black
    blurRadius: 20,
    offset: Offset(0, 8),
  );

  static const BoxShadow floating = BoxShadow(
    color: Color(0x4D000000), // 30% black
    blurRadius: 32,
    offset: Offset(0, 12),
  );

  // Neon Glow: BoxShadow with blue/cyan color and high blur radius
  static BoxShadow neonGlow = BoxShadow(
    color: AppColors.primary.withOpacity(0.6),
    blurRadius: 24,
    spreadRadius: 2,
    offset: const Offset(0, 4),
  );

  static BoxShadow accentGlow = BoxShadow(
    color: AppColors.accent.withOpacity(0.5),
    blurRadius: 20,
    spreadRadius: 1,
  );

  static const BoxShadow textGlow = BoxShadow(
    color: Color(0x80007AFF), // 50% Primary Blue
    blurRadius: 12,
    spreadRadius: 0,
  );
}

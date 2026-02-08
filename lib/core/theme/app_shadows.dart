import 'package:flutter/material.dart';

class AppShadows {
  static const BoxShadow card = BoxShadow(
    color: Color(0x1A000000), // 10% black
    blurRadius: 16,
    offset: Offset(0, 4),
  );

  static const BoxShadow floating = BoxShadow(
    color: Color(0x33000000), // 20% black
    blurRadius: 24,
    offset: Offset(0, 8),
  );

  static const BoxShadow glow = BoxShadow(
    color: Color(0x4D2D68FF), // 30% Primary Blue
    blurRadius: 20,
    spreadRadius: 0,
  );

  static const BoxShadow textGlow = BoxShadow(
    color: Color(0x802D68FF), // 50% Primary Blue
    blurRadius: 8,
    spreadRadius: 0,
  );
}

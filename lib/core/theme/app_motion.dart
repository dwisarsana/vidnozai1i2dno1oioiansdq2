import 'package:flutter/material.dart';

class AppMotion {
  static const Duration micro = Duration(milliseconds: 150);
  static const Duration standard = Duration(milliseconds: 250);
  static const Duration emphasis = Duration(milliseconds: 350);
  static const Duration long = Duration(milliseconds: 500);
  static const Duration splash = Duration(seconds: 3);

  static const Curve curveStandard = Curves.easeInOut;
  static const Curve curveBounce = Curves.elasticOut;
  static const Curve curveDecel = Curves.decelerate;
}

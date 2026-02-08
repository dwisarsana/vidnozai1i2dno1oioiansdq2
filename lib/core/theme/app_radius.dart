import 'package:flutter/material.dart';

class AppRadius {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
  static const double pill = 100.0;

  static const Radius rxs = Radius.circular(xs);
  static const Radius rsm = Radius.circular(sm);
  static const Radius rmd = Radius.circular(md);
  static const Radius rlg = Radius.circular(lg);
  static const Radius rxl = Radius.circular(xl);
  static const Radius rxxl = Radius.circular(xxl);

  static const Radius rpill = Radius.circular(pill);

  static const BorderRadius bxs = BorderRadius.all(rxs);
  static const BorderRadius bsm = BorderRadius.all(rsm);
  static const BorderRadius bmd = BorderRadius.all(rmd);
  static const BorderRadius blg = BorderRadius.all(rlg);
  static const BorderRadius bxl = BorderRadius.all(rxl);
  static const BorderRadius bxxl = BorderRadius.all(rxxl);
  static const BorderRadius bpill = BorderRadius.all(rpill);
}

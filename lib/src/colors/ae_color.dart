import 'package:flutter/material.dart';

/// AE-Color Shades (Guidelines | UAE design system 2.0)
class AEColor {
  AEColor._();

  static const MaterialColor gold = MaterialColor(
    0xffb68a35,
    <int, Color>{
      50: Color(0xfff9f7ed),
      100: Color(0xfff2eccf),
      200: Color(0xffe6d7a2),
      300: Color(0xffd7bc6d),
      400: Color(0xffcba344),
      500: Color(0xffb68a35), // Primary color
      600: Color(0xff92722a),
      700: Color(0xff7c5e24),
      800: Color(0xff6c4527),
      900: Color(0xff5d3b26),
      950: Color(0xff361e12),
    },
  );

  static const MaterialColor green = MaterialColor(
    0xff4a9d5c,
    <int, Color>{
      50: Color(0xfff3faf4),
      100: Color(0xffe4f4e7),
      200: Color(0xffcae8cf),
      300: Color(0xffa0d5ab),
      400: Color(0xff6fb97f),
      500: Color(0xff4a9d5c), // Primary color
      600: Color(0xff3f8e50),
      700: Color(0xff2f663c),
      800: Color(0xff2a5133),
      900: Color(0xff24432b),
      950: Color(0xff0f2415),
    },
  );

  static const MaterialColor red = MaterialColor(
    0xffea4f49,
    <int, Color>{
      50: Color(0xfffef2f2),
      100: Color(0xfffde4e3),
      200: Color(0xfffdcdcb),
      300: Color(0xfffaaaa7),
      400: Color(0xfff47a75),
      500: Color(0xffea4f49), // Primary color
      600: Color(0xffd83731),
      700: Color(0xffb52520),
      800: Color(0xff95231f),
      900: Color(0xff7c2320),
      950: Color(0xff430e0c),
    },
  );

  static const MaterialColor black = MaterialColor(
    0xff000000,
    <int, Color>{
      50: Color(0xfff7f7f7),
      100: Color(0xffe1e3e5),
      200: Color(0xffc3c6cb),
      300: Color(0xff9ea2a9),
      400: Color(0xff797e86),
      500: Color(0xff5f646d),
      600: Color(0xff4b4f58),
      700: Color(0xff3e4046),
      800: Color(0xff232528),
      900: Color(0xff1b1d21),
      950: Color(0xff0e0f12),
    },
  );
}

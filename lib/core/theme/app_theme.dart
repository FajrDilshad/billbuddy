import 'package:flutter/material.dart';

class AppTheme {
  static const Color purple = Color(0xff322a5f);
  static const Color cardPurple = Color(0xff3c336b);
  static const Color peach = Color(0xfff3c998);

  static ThemeData theme = ThemeData(
    scaffoldBackgroundColor: purple,
    primaryColor: peach,
    fontFamily: "Poppins",
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.white),
    ),
  );

  static Color? get lightPurple => null;
}

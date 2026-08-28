import 'package:flutter/material.dart';

const babyBlue = Color(0xFF83D5F5);
const ink = Color(0xFF17324D);
const softBlue = Color(0xFFEAF8FE);
const coral = Color(0xFFFF947F);

ThemeData appTheme() {
  return ThemeData(
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme.fromSeed(seedColor: babyBlue),
    fontFamily: 'Trebuchet MS',
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: ink,
      elevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: softBlue,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide(color: babyBlue, width: 2),
      ),
    ),
  );
}

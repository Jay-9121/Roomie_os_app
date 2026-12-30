import 'package:flutter/material.dart';

ThemeData getApplicationTheme() {
  const red = Color(0xFFE53935);

  return ThemeData(
    useMaterial3: true,
    fontFamily: 'PlayfairDisplay',
    colorScheme: ColorScheme.fromSeed(
      seedColor: red,
      primary: red,
      surface: const Color(0xFFFFFBFA),
    ),
    scaffoldBackgroundColor: const Color(0xFFFFFBFA),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFFFBFA),
      foregroundColor: Color(0xFF252525),
      elevation: 0,
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: red,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: red,
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
  );
}

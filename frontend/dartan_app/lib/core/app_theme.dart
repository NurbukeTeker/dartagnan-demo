import 'package:flutter/material.dart';

class EVATheme {
  // Brand colors
  static const Color empathLavender = Color(0xffd4afe6);   // EVA
  static const Color assistantTeal = Color(0xff4caab8);   // Atlas
  static const Color mentorGold = Color(0xffede873);      // Nova

  static const Color softBg = Color(0xfff7f3fa);
  static const Color textDark = Color(0xff1b1d1f);
  static const Color textLight = Color(0xff4f5154);

  static final ThemeData theme = ThemeData(
    fontFamily: 'Roboto',
    scaffoldBackgroundColor: softBg,
    primaryColor: empathLavender,

    colorScheme: ColorScheme.fromSeed(
      seedColor: empathLavender,
      primary: empathLavender,
      secondary: assistantTeal,
      tertiary: mentorGold,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 1,
      foregroundColor: Color(0xff1b1d1f),
      titleTextStyle:
          TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.black),
    ),

    textTheme: const TextTheme(
      headlineMedium: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(fontSize: 16),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor:
            MaterialStatePropertyAll<Color>(assistantTeal),
        foregroundColor:
            MaterialStatePropertyAll<Color>(Colors.white),
        shape: MaterialStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
        ),
        padding: MaterialStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: empathLavender, width: 2),
      ),
      border: OutlineInputBorder(),
    ),
  );
}

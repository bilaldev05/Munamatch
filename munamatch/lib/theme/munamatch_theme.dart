// lib/theme/munamatch_theme.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:munamatch/theme/app_colors.dart';

class MunamatchTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    splashFactory: NoSplash.splashFactory,
    fontFamily: GoogleFonts.roboto().fontFamily,
    scaffoldBackgroundColor: MunamatchColors.background,
    primaryColor: MunamatchColors.primary,
    colorScheme: const ColorScheme.light(
      primary: MunamatchColors.primary,
      secondary: MunamatchColors.accent,
      background: MunamatchColors.background,
      surface: MunamatchColors.surface,
      onPrimary: MunamatchColors.onPrimary,
    ),
    iconTheme: const IconThemeData(color: MunamatchColors.onPrimary),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: MunamatchColors.onPrimary),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    ),
    textTheme: _textTheme(),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: MunamatchColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
        textStyle: GoogleFonts.roboto(
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: MunamatchColors.primary,
        side: const BorderSide(color: MunamatchColors.primary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
        textStyle: GoogleFonts.roboto(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFCBCBCB)),
      ),
      hintStyle: GoogleFonts.poppins(fontSize: 16, color: Colors.grey.shade600),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    splashFactory: NoSplash.splashFactory,
    fontFamily: GoogleFonts.roboto().fontFamily,
    scaffoldBackgroundColor: Colors.black,
    primaryColor: MunamatchColors.primary,
    colorScheme: const ColorScheme.dark(
      primary: MunamatchColors.primary,
      secondary: MunamatchColors.accent,
      background: Colors.black,
      surface: Color(0xFF1E1E1E),
      onPrimary: Colors.white,
    ),
    iconTheme: const IconThemeData(color: Colors.white),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.light,
      ),
    ),
    textTheme: _textTheme(baseColor: Colors.white),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: MunamatchColors.primary,
        foregroundColor: Color(0xFF383838),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
        textStyle: GoogleFonts.roboto(
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: MunamatchColors.primary,
        side: const BorderSide(color: MunamatchColors.primary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
        textStyle: GoogleFonts.roboto(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF555555)),
      ),
      hintStyle: GoogleFonts.poppins(fontSize: 16, color: Colors.grey.shade400),
    ),
  );

  static TextTheme _textTheme({Color baseColor = MunamatchColors.onPrimary}) {
    return TextTheme(
      displayLarge: GoogleFonts.poppins(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: baseColor,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w400,
        color: baseColor,
      ),
      bodyLarge: GoogleFonts.roboto(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: baseColor,
      ),
      bodyMedium: GoogleFonts.roboto(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: baseColor,
      ),
      labelLarge: GoogleFonts.roboto(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: baseColor,
      ),
      titleLarge: GoogleFonts.roboto(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: baseColor,
      ),
    );
  }
}

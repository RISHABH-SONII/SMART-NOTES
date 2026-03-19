import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/theme_cubit.dart';

class AppTheme {
  // Colors dynamically adapting to Light/Dark Mode
  static Color get bg => ThemeCubit.isLightMode ? const Color(0xFFF9F9FC) : const Color(0xFF0D0D14);
  static Color get bg2 => ThemeCubit.isLightMode ? const Color(0xFFF0F0F5) : const Color(0xFF111118);
  static Color get bg3 => ThemeCubit.isLightMode ? const Color(0xFFE5E5EA) : const Color(0xFF16161F);
  static Color get bg4 => ThemeCubit.isLightMode ? const Color(0xFFDCDCE0) : const Color(0xFF1C1C28);
  
  static Color get surface => ThemeCubit.isLightMode ? Colors.white : const Color(0xFF1E1E2E);
  static Color get surface2 => ThemeCubit.isLightMode ? const Color(0xFFF0F0F5) : const Color(0xFF252538);
  
  static Color get border => ThemeCubit.isLightMode ? const Color(0x1F000000) : const Color(0x12FFFFFF);
  static Color get border2 => ThemeCubit.isLightMode ? const Color(0x2F000000) : const Color(0x1EFFFFFF);
  
  static Color get text => ThemeCubit.isLightMode ? const Color(0xFF1E1E2E) : const Color(0xFFF0EFF8);
  static Color get text2 => ThemeCubit.isLightMode ? const Color(0xFF5C5B74) : const Color(0xFF9E9DB8);
  static Color get text3 => ThemeCubit.isLightMode ? const Color(0xFF8E8D98) : const Color(0xFF5C5B74);
  
  static const Color accent = Color(0xFF7C6FF7);
  static const Color accent2 = Color(0xFF5B51E8);
  static const Color accentGlow = Color(0x337C6FF7);
  
  static const Color teal = Color(0xFF2DD4BF);
  static const Color tealDim = Color(0x262DD4BF);
  
  static const Color coral = Color(0xFFFF6B6B);
  static const Color coralDim = Color(0x26FF6B6B);
  
  static const Color amber = Color(0xFFFFBA47);
  static const Color amberDim = Color(0x1EFFBA47);
  
  static const Color green = Color(0xFF4ADE80);
  static const Color greenDim = Color(0x1E4ADE80);

  static const Color purpleDim = Color(0x1E7C6FF7);

  // Gradients
  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accent2],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient splashLogoGradient = LinearGradient(
    colors: [accent, teal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.dark(
        primary: accent,
        secondary: teal,
        surface: surface,
        error: coral,
        onPrimary: Colors.white,
        onSurface: text,
      ),
      fontFamily: GoogleFonts.dmSans().fontFamily,
      textTheme: GoogleFonts.dmSansTextTheme(ThemeData.dark().textTheme).copyWith(
        displayLarge: GoogleFonts.syne(color: text, fontWeight: FontWeight.w800),
        displayMedium: GoogleFonts.syne(color: text, fontWeight: FontWeight.w800),
        displaySmall: GoogleFonts.syne(color: text, fontWeight: FontWeight.w700),
        headlineLarge: GoogleFonts.syne(color: text, fontWeight: FontWeight.w700),
        headlineMedium: GoogleFonts.syne(color: text, fontWeight: FontWeight.w700),
        headlineSmall: GoogleFonts.syne(color: text, fontWeight: FontWeight.w700),
        titleLarge: GoogleFonts.syne(color: text, fontWeight: FontWeight.w700),
        titleMedium: GoogleFonts.syne(color: text, fontWeight: FontWeight.w600),
        titleSmall: GoogleFonts.syne(color: text, fontWeight: FontWeight.w600),
        bodyLarge: GoogleFonts.dmSans(color: text),
        bodyMedium: GoogleFonts.dmSans(color: text2),
        bodySmall: GoogleFonts.dmSans(color: text3),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: text),
        titleTextStyle: GoogleFonts.syne(
          color: accent,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      dividerColor: border,
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF9F9FC),
      colorScheme: const ColorScheme.light(
        primary: accent,
        secondary: teal,
        surface: Colors.white,
        error: coral,
        onPrimary: Colors.white,
        onSurface: Color(0xFF1E1E2E), // text dark
      ),
      fontFamily: GoogleFonts.dmSans().fontFamily,
      textTheme: GoogleFonts.dmSansTextTheme(ThemeData.light().textTheme).copyWith(
        displayLarge: GoogleFonts.syne(color: const Color(0xFF1E1E2E), fontWeight: FontWeight.w800),
        titleLarge: GoogleFonts.syne(color: const Color(0xFF1E1E2E), fontWeight: FontWeight.w700),
        titleMedium: GoogleFonts.syne(color: const Color(0xFF1E1E2E), fontWeight: FontWeight.w600),
        bodyLarge: GoogleFonts.dmSans(color: const Color(0xFF1E1E2E)),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: Color(0xFF1E1E2E)),
        titleTextStyle: GoogleFonts.syne(
          color: accent,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      dividerColor: const Color(0xFFE0E0E5),
    );
  }
}

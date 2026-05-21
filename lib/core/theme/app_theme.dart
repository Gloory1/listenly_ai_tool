import 'package:flutter/material.dart';

class AppTheme {
  // Customized dark palette based on user preference
  static const primaryColor = Color(0xFF10B981); // Emerald Green (Now Primary)
  static const secondaryColor = Color(0xFF6366F1); // Indigo (Now Secondary)
  static const backgroundColor = Color(0xFF020617); // Deep Blue/Slate Background
  static const cardColor = Color(0xFF0F172A); // Slightly lighter Blue for cards
  static const surfaceVariant = Color(0xFF1E293B); 
  static const textColor = Colors.white; // Pure white for primary text
  static const textSecondaryColor = Color(0xFFA1A1AA); // Zinc 400 for secondary

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: secondaryColor,
        surface: backgroundColor,
        onSurface: textColor,
        onPrimary: Colors.white,
        surfaceContainerLow: cardColor,
        surfaceContainerHighest: surfaceVariant,
      ),
      scaffoldBackgroundColor: backgroundColor,
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFF1E293B)),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: textColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF1E293B)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF1E293B)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        labelStyle: const TextStyle(color: textSecondaryColor),
        hintStyle: const TextStyle(color: Color(0xFF475569)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 32),
        headlineMedium: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 24),
        titleLarge: TextStyle(color: textColor, fontWeight: FontWeight.w700, fontSize: 20),
        titleMedium: TextStyle(color: textColor, fontWeight: FontWeight.w600, fontSize: 16),
        bodyLarge: TextStyle(color: textColor, fontSize: 16, height: 1.5),
        bodyMedium: TextStyle(color: textSecondaryColor, fontSize: 14, height: 1.5),
        bodySmall: TextStyle(color: Color(0xFF71717A), fontSize: 12),
      ),
    );
  }
}

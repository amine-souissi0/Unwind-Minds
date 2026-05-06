import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Unwind Minds Color Palette - Warm, Approachable, Human-Centered
  static const Color primaryCoral = Color(0xFFFF9B8A); // Warm coral/peach
  static const Color secondaryPurple = Color(0xFFB8A4E8); // Soft lavender
  static const Color accentPeach = Color(0xFFFFD4C8); // Light peach
  static const Color warmBeige = Color(0xFFFFF8F3); // Warm background
  static const Color softPink = Color(0xFFFFC4D6); // Gentle pink
  static const Color deepPurple = Color(0xFF8B7AB8); // Rich purple
  static const Color backgroundLight = Color(0xFFFFFBF7); // Warm white
  static const Color cardBackground = Colors.white;
  static const Color textPrimary = Color(0xFF4A4A4A); // Warm dark gray
  static const Color textSecondary = Color(0xFF8E8E8E); // Soft gray

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryCoral,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: backgroundLight,
    textTheme: GoogleFonts.dmSansTextTheme(), // Warmer, friendlier font
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.dmSans(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: -0.5,
      ),
      iconTheme: const IconThemeData(color: textPrimary),
    ),
    cardTheme: CardThemeData(
      color: cardBackground,
      elevation: 0,
      shadowColor: Colors.black.withOpacity(0.05),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24), // More rounded
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryCoral,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30), // Pill-shaped
        ),
        textStyle: GoogleFonts.dmSans(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    ),
  );

  static BoxDecoration gradientBackground = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        primaryCoral.withOpacity(0.1),
        secondaryPurple.withOpacity(0.1),
        accentPeach.withOpacity(0.15),
      ],
    ),
  );

  // Soft shadow for cards
  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: primaryCoral.withOpacity(0.08),
      blurRadius: 20,
      offset: const Offset(0, 4),
    ),
  ];

  // Warm gradient for headers
  static LinearGradient warmGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primaryCoral,
      secondaryPurple,
    ],
  );
}
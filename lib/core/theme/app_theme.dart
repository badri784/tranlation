/// Application theme — dark glassmorphism design system.
///
/// Defines the complete visual identity: colors, typography, shapes,
/// and reusable decoration helpers used across all widgets.
library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ──────────────────────────────────────────────
//  Color Palette
// ──────────────────────────────────────────────

/// Deep navy background.
const Color kBackgroundColor = Color(0xFF0A0E21);

/// Slightly lighter surface for cards.
const Color kSurfaceColor = Color(0xFF1A1F38);

/// Primary accent — teal.
const Color kPrimaryColor = Color(0xFF00D4AA);

/// Secondary accent — cyan.
const Color kSecondaryColor = Color(0xFF00B4D8);

/// Muted text color.
const Color kMutedTextColor = Color(0xFF8D8DA8);

/// Error / limit-exceeded color.
const Color kErrorColor = Color(0xFFFF6B6B);

/// Warning color — near character limit.
const Color kWarningColor = Color(0xFFFFB347);

/// Glass card border color (translucent white).
const Color kGlassBorderColor = Color(0x33FFFFFF);

/// Glass card fill color (translucent surface).
const Color kGlassFillColor = Color(0x1AFFFFFF);

// ──────────────────────────────────────────────
//  Theme
// ──────────────────────────────────────────────

/// Builds the dark [ThemeData] with glassmorphism aesthetics.
ThemeData buildAppTheme() {
  final baseTextTheme = GoogleFonts.interTextTheme(ThemeData.dark().textTheme);

  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: kBackgroundColor,
    primaryColor: kPrimaryColor,
    colorScheme: const ColorScheme.dark(
      primary: kPrimaryColor,
      secondary: kSecondaryColor,
      surface: kSurfaceColor,
      error: kErrorColor,
      onPrimary: kBackgroundColor,
      onSecondary: kBackgroundColor,
      onSurface: Colors.white,
      onError: Colors.white,
    ),
    textTheme: baseTextTheme.copyWith(
      headlineLarge: baseTextTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: Colors.white,
      ),
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(
        fontSize: 16,
        color: Colors.white,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        fontSize: 14,
        color: kMutedTextColor,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: kPrimaryColor,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.transparent,
      border: InputBorder.none,
      hintStyle: baseTextTheme.bodyLarge?.copyWith(
        color: kMutedTextColor.withAlpha(128),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimaryColor,
        foregroundColor: kBackgroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: baseTextTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: baseTextTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 22,
        color: Colors.white,
      ),
    ),
  );
}

// ──────────────────────────────────────────────
//  Glassmorphism Decorations
// ──────────────────────────────────────────────

/// Standard glass card decoration with gradient border.
BoxDecoration glassDecoration({
  double borderRadius = 20,
  Color? borderColor,
}) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(borderRadius),
    color: kGlassFillColor,
    border: Border.all(
      color: borderColor ?? kGlassBorderColor,
      width: 1.5,
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withAlpha(40),
        blurRadius: 24,
        offset: const Offset(0, 8),
      ),
    ],
  );
}

/// Gradient used for accent elements (buttons, active borders).
const LinearGradient kAccentGradient = LinearGradient(
  colors: [kPrimaryColor, kSecondaryColor],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

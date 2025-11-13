import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ================== DARK COLORS ==================
class AppColorsDark {
  static const backgroundTop = Color(0xFF161B33);
  static const backgroundBottom = Color(0xFF0B1020);
  static const card = Color(0xFF1F243B);
  static const accent = Color(0xFFFFC857);
}

/// ================== LIGHT COLORS ==================
class AppColorsLight {
  static const backgroundTop = Color(0xFFEAEAEA);
  static const backgroundBottom = Color(0xFFD5D5D5);
  static const card = Color(0xFFFFFFFF);
  static const accent = Color(0xFF161B33);
}

/// ================== THEMES ==================
ThemeData buildDarkTheme() {
  final base = ThemeData.dark();

  return base.copyWith(
    useMaterial3: true,
    scaffoldBackgroundColor: Colors.transparent,
    textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).apply(
      bodyColor: Colors.white,
      displayColor: Colors.white,
    ),
    colorScheme: base.colorScheme.copyWith(
      primary: AppColorsDark.accent,
      secondary: AppColorsDark.accent,
    ),
  );
}

ThemeData buildLightTheme() {
  final base = ThemeData.light();

  return base.copyWith(
    useMaterial3: true,
    scaffoldBackgroundColor: Colors.transparent,
    textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).apply(
      bodyColor: Colors.black,
      displayColor: Colors.black,
    ),
    colorScheme: base.colorScheme.copyWith(
      primary: AppColorsLight.accent,
      secondary: AppColorsLight.accent,
    ),
  );
}

/// ================== GRADIENT BACKGROUND ==================
class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final top =
        isDark ? AppColorsDark.backgroundTop : AppColorsLight.backgroundTop;
    final bottom = isDark
        ? AppColorsDark.backgroundBottom
        : AppColorsLight.backgroundBottom;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [top, bottom],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(child: child),
    );
  }
}

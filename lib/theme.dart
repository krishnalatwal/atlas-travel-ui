import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Atlas design system — one cohesive palette, used everywhere.
///
/// Deep teal ink + warm sand. Cream paper background, Fraunces for display
/// headlines, Outfit for body text. Nothing else sneaks in.
abstract final class AtlasColors {
  static const Color ink = Color(0xFF0A1E26); // near-black teal, text + dark bg
  static const Color deep = Color(0xFF0D3232); // deep teal, hero panels
  static const Color teal = Color(0xFF12726B); // primary teal
  static const Color aqua = Color(0xFF2AA198); // bright teal accent
  static const Color sand = Color(0xFFE3B96A); // warm sand, the one warm accent
  static const Color sandDeep = Color(0xFFC99A3C); // darker sand for text on light
  static const Color cream = Color(0xFFF7F1E5); // paper background
  static const Color sandLight = Color(0xFFEEE3CC); // soft sand surface
  static const Color card = Color(0xFFFFFFFF);
  static const Color muted = Color(0xFF5B6B70); // secondary text
  static const Color line = Color(0xFFE3D9C4); // hairline borders

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[Color(0xFF0E3A3A), ink, Color(0xFF08222B)],
  );

  static const LinearGradient sandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[Color(0xFFF0CD85), sandDeep],
  );
}

abstract final class AtlasTheme {
  static ThemeData get light {
    final TextTheme base = ThemeData.light().textTheme;
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AtlasColors.cream,
      colorScheme: const ColorScheme.light(
        primary: AtlasColors.teal,
        secondary: AtlasColors.sandDeep,
        surface: AtlasColors.card,
        onSurface: AtlasColors.ink,
      ),
      textTheme: base.copyWith(
        displayLarge: GoogleFonts.fraunces(
          fontSize: 40,
          fontWeight: FontWeight.w600,
          color: AtlasColors.ink,
          height: 1.05,
        ),
        displayMedium: GoogleFonts.fraunces(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          color: AtlasColors.ink,
          height: 1.1,
        ),
        displaySmall: GoogleFonts.fraunces(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AtlasColors.ink,
          height: 1.15,
        ),
        titleLarge: GoogleFonts.fraunces(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AtlasColors.ink,
        ),
        titleMedium: GoogleFonts.outfit(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AtlasColors.ink,
        ),
        bodyLarge: GoogleFonts.outfit(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AtlasColors.ink,
          height: 1.5,
        ),
        bodyMedium: GoogleFonts.outfit(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AtlasColors.ink,
          height: 1.5,
        ),
        bodySmall: GoogleFonts.outfit(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AtlasColors.muted,
          height: 1.45,
        ),
        labelLarge: GoogleFonts.outfit(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AtlasColors.ink,
        ),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: AtlasColors.card,
        selectedColor: AtlasColors.ink,
        labelStyle: TextStyle(color: AtlasColors.ink),
        side: BorderSide(color: AtlasColors.line),
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AtlasColors.ink,
          foregroundColor: AtlasColors.cream,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          textStyle: GoogleFonts.outfit(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// Small shared bits of Atlas chrome.
class AtlasWordmark extends StatelessWidget {
  final double size;
  final Color color;
  final Color dotColor;

  const AtlasWordmark({
    super.key,
    this.size = 44,
    this.color = AtlasColors.cream,
    this.dotColor = AtlasColors.sand,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: <Widget>[
        Text(
          'ATLAS',
          style: GoogleFonts.fraunces(
            fontSize: size,
            fontWeight: FontWeight.w600,
            letterSpacing: size * 0.14,
            color: color,
            height: 1,
          ),
        ),
        Text(
          '.',
          style: GoogleFonts.fraunces(
            fontSize: size,
            fontWeight: FontWeight.w600,
            color: dotColor,
            height: 1,
          ),
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';

class WeddingColors {
  WeddingColors._();

  static const Color obsidian = Color(0xFF0A0A0A);
  static const Color charcoal = Color(0xFF141414);
  static const Color graphite = Color(0xFF222222);
  static const Color slate = Color(0xFF6E6E6E);
  static const Color silver = Color(0xFFBDBDBD);
  static const Color hairlineDark = Color(0xFF2A2A2A);
  static const Color hairlineLight = Color(0xFFE0E0DC);
  static const Color silkIvory = Color(0xFFF4F3EF);
  static const Color alabaster = Color(0xFFFAFAFA);
  static const Color pureWhite = Color(0xFFFFFFFF);
}

class WeddingRadius {
  WeddingRadius._();

  static const double card = 16.0;
  static const double medium = 12.0;
  static const double control = 10.0;
  static const double badge = 8.0;
}

class WeddingTypography {
  WeddingTypography._();

  static const String serifDisplay = 'Cormorant Garamond';
  static const String serifEditorial = 'Playfair Display';
  static const String scriptAccent = 'Great Vibes';
  static const String sansBody = 'Montserrat';

  static TextStyle displayHero(BuildContext context, {Color color = WeddingColors.pureWhite}) {
    final width = MediaQuery.sizeOf(context).width;
    final size = width < 600 ? 44.0 : (width < 1024 ? 64.0 : 82.0);
    return TextStyle(
      fontFamily: serifDisplay,
      fontSize: size,
      fontWeight: FontWeight.w300,
      letterSpacing: 3.0,
      height: 1.05,
      color: color,
    );
  }

  static TextStyle sectionTitle(BuildContext context, {Color color = WeddingColors.obsidian}) {
    final width = MediaQuery.sizeOf(context).width;
    return TextStyle(
      fontFamily: serifDisplay,
      fontSize: width < 600 ? 34.0 : 48.0,
      fontWeight: FontWeight.w400,
      letterSpacing: 2.2,
      height: 1.15,
      color: color,
    );
  }

  static TextStyle editorialSubheading({Color color = WeddingColors.obsidian, double fontSize = 24}) {
    return TextStyle(
      fontFamily: serifEditorial,
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      letterSpacing: 1.2,
      height: 1.3,
      color: color,
    );
  }

  static TextStyle script({Color color = WeddingColors.pureWhite, double fontSize = 36}) {
    return TextStyle(
      fontFamily: scriptAccent,
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      height: 1.2,
      color: color,
    );
  }

  static TextStyle overline({Color color = WeddingColors.slate, double fontSize = 11}) {
    return TextStyle(
      fontFamily: sansBody,
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      letterSpacing: 4.0,
      color: color,
    );
  }

  static TextStyle body({
    Color color = WeddingColors.graphite,
    double fontSize = 14,
    double height = 1.75,
    FontWeight fontWeight = FontWeight.w300,
  }) {
    return TextStyle(
      fontFamily: sansBody,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: 0.4,
      height: height,
      color: color,
    );
  }
}

/// High-contrast editorial monochrome color filter matrix.
const ColorFilter editorialGrayscaleFilter = ColorFilter.matrix(<double>[
  0.2126, 0.7152, 0.0722, 0, -8,
  0.2126, 0.7152, 0.0722, 0, -8,
  0.2126, 0.7152, 0.0722, 0, -8,
  0,      0,      0,      1,  0,
]);

ThemeData buildWeddingTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: WeddingColors.alabaster,
    colorScheme: const ColorScheme.light(
      primary: WeddingColors.obsidian,
      onPrimary: WeddingColors.pureWhite,
      secondary: WeddingColors.graphite,
      onSecondary: WeddingColors.pureWhite,
      surface: WeddingColors.alabaster,
      onSurface: WeddingColors.obsidian,
    ),
    fontFamily: WeddingTypography.sansBody,
    dividerTheme: const DividerThemeData(
      color: WeddingColors.hairlineLight,
      thickness: 1,
    ),
  );
}


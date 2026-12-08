import 'package:google_fonts/google_fonts.dart';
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

  static TextStyle displayHero(
    BuildContext context, {
    Color color = WeddingColors.pureWhite,
  }) {
    final width = MediaQuery.sizeOf(context).width;
    final size = width < 600 ? 48.0 : (width < 1024 ? 68.0 : 88.0);
    return GoogleFonts.cormorantGaramond(
      fontSize: size,
      fontWeight: FontWeight.w400,
      letterSpacing: 2.5,
      height: 1.05,
      color: color,
    );
  }

  static TextStyle sectionTitle(
    BuildContext context, {
    Color color = WeddingColors.obsidian,
  }) {
    final width = MediaQuery.sizeOf(context).width;
    return GoogleFonts.cormorantGaramond(
      fontSize: width < 600 ? 36.0 : 52.0,
      fontWeight: FontWeight.w400,
      letterSpacing: 2.0,
      height: 1.15,
      color: color,
    );
  }

  static TextStyle editorialSubheading({
    Color color = WeddingColors.obsidian,
    double fontSize = 24,
  }) {
    return GoogleFonts.playfairDisplay(
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.8,
      height: 1.3,
      color: color,
    );
  }

  static TextStyle quote({
    Color color = WeddingColors.pureWhite,
    double fontSize = 20,
  }) {
    return GoogleFonts.cormorantGaramond(
      fontSize: fontSize,
      fontStyle: FontStyle.italic,
      fontWeight: FontWeight.w400,
      height: 1.65,
      letterSpacing: 0.4,
      color: color,
    );
  }

  static TextStyle script({
    Color color = WeddingColors.pureWhite,
    double fontSize = 40,
  }) {
    return GoogleFonts.greatVibes(
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      height: 1.2,
      color: color,
    );
  }

  static TextStyle monogram({
    Color color = WeddingColors.pureWhite,
    double fontSize = 18,
  }) {
    return GoogleFonts.cormorantGaramond(
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.8,
      color: color,
    );
  }

  static TextStyle countdownNumber({
    Color color = WeddingColors.pureWhite,
    double fontSize = 36,
  }) {
    return GoogleFonts.cormorantGaramond(
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      color: color,
      height: 1.0,
    );
  }

  static TextStyle overline({
    Color color = WeddingColors.slate,
    double fontSize = 11,
  }) {
    return GoogleFonts.montserrat(
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      letterSpacing: 3.8,
      color: color,
    );
  }

  static TextStyle buttonLabel({
    Color color = WeddingColors.pureWhite,
    double fontSize = 11,
  }) {
    return GoogleFonts.montserrat(
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      letterSpacing: 3.0,
      color: color,
    );
  }

  static TextStyle body({
    Color color = WeddingColors.graphite,
    double fontSize = 14,
    double height = 1.75,
    FontWeight fontWeight = FontWeight.w300,
  }) {
    return GoogleFonts.montserrat(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: 0.35,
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
  final baseTextTheme = GoogleFonts.montserratTextTheme();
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
    textTheme: baseTextTheme,
    dividerTheme: const DividerThemeData(
      color: WeddingColors.hairlineLight,
      thickness: 1,
    ),
  );
}

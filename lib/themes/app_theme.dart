// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter/material.dart';

// class AppColors {
//   static const Color primary = Color(0xFF6B5B1E);
//   static const Color bg = Color(0xFFFAF9F7);
//   static const Color error = Color(0xFFD9534F);
//   static const Color border = Color(0xFFE3E7F0);
//   static const Color tealStart = Color(0xFF1F7A8C);
//   static const Color greenEnd = Color(0xFF7A9A4F);

//   static const LinearGradient pkiGradient = LinearGradient(
//     colors: [tealStart, greenEnd],
//     begin: Alignment.centerLeft,
//     end: Alignment.centerRight,
//   );
// }

// class AppTheme {
//   static ThemeData light(Locale locale) {
//     final textTheme = locale.languageCode == 'ar'
//         ? GoogleFonts.cairoTextTheme()
//         : GoogleFonts.poppinsTextTheme();

//     return ThemeData(
//       useMaterial3: true,
//       colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
//       scaffoldBackgroundColor: AppColors.bg,
//       textTheme: textTheme,
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: AppColors.primary,
//           foregroundColor: Colors.white,
//           minimumSize: const Size(30, 56),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadiusGeometry.circular(10),
//           ),
//           textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//         ),
//       ),
//       inputDecorationTheme: InputDecorationTheme(
//         filled: true,
//         fillColor: Colors.white,
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 16,
//           vertical: 18,
//         ),
//         hintStyle: const TextStyle(color: Colors.black38),
//         prefixIconColor: AppColors.primary,
//         suffixIconColor: Colors.black87,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(color: AppColors.border),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(color: AppColors.border),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(color: AppColors.error),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(color: AppColors.error, width: 1.5),
//         ),
//       ),
//       appBarTheme: const AppBarTheme(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         surfaceTintColor: Colors.transparent,
//       ),
//     );
//   }
// }

// class AppTextStyles {
//   static const double labelSize = 13;
//   static const double inputSize = 12;
//   static const double hintSize = 11;

//   static const FontWeight labelWeight = FontWeight.w500;
// }


import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:mcddemo/generated/tokens/app_colors.g.dart';

class AppColors {
  static const Color primary = Color(0xFF6B5B1E);
  static const Color bg = Color(0xFFFAF9F7);
  static const Color error = Color(0xFFD9534F);
  static const Color border = Color(0xFFE3E7F0);
  static const Color tealStart = Color(0xFF1F7A8C);
  static const Color greenEnd = Color(0xFF7A9A4F);

  static const LinearGradient pkiGradient = LinearGradient(
    colors: [tealStart, greenEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}

class AppTheme {
  static ThemeData light(Locale locale) =>
      _build(locale, Brightness.light, LightAppColors);

  static ThemeData dark(Locale locale) =>
      _build(locale, Brightness.dark, DarkAppColors);

  static ThemeData _build(
    Locale locale,
    Brightness brightness,
    AppColorsExtension t,
  ) {
    final base = locale.languageCode == 'ar'
        ? GoogleFonts.cairoTextTheme()
        : GoogleFonts.poppinsTextTheme();
    final textTheme = base.apply(bodyColor: t.appText, displayColor: t.appText);

    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: c, width: w),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: t.appPrimary,
        brightness: brightness,
      ).copyWith(
        primary: t.appPrimary,
        onPrimary: t.appOnPrimary,
        surface: t.appSurface,
        onSurface: t.appText,
        error: t.appNegative,
        outline: t.appOutline,
      ),
      scaffoldBackgroundColor: t.appBg,
      textTheme: textTheme,
      extensions: <ThemeExtension<dynamic>>[t],
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: t.appPrimary,
          foregroundColor: t.appOnPrimary,
          minimumSize: const Size(30, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: t.appSurface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        hintStyle: TextStyle(color: t.appTextVariant),
        prefixIconColor: t.appPrimary,
        suffixIconColor: t.appTextVariant,
        border: border(t.appOutline),
        enabledBorder: border(t.appOutline),
        focusedBorder: border(t.appPrimary, 1.5),
        errorBorder: border(t.appNegative),
        focusedErrorBorder: border(t.appNegative, 1.5),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}

class AppTextStyles {
  static const double labelSize = 13;
  static const double inputSize = 12;
  static const double hintSize = 11;

  static const FontWeight labelWeight = FontWeight.w500;
}
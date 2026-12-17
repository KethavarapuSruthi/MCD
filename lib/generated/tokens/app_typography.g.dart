/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
/// figma_flutter_token_mapper
/// *****************************************************

import 'package:flutter/material.dart'; 

abstract class AppTypography {
  static const typographyBody = TextStyle(
  fontFamily: 'Roboto',
  fontSize: 14.0,
  fontWeight: FontWeight.w400,
  height: 1.5,
  letterSpacing: 0.0,
);
  static const typographyLabel = TextStyle(
  fontFamily: 'Roboto',
  fontSize: 13.0,
  fontWeight: FontWeight.w500,
  height: 1.4,
  letterSpacing: 0.0,
);
  static const typographyHeadline = TextStyle(
  fontFamily: 'Roboto',
  fontSize: 18.0,
  fontWeight: FontWeight.w600,
  height: 1.3,
  letterSpacing: 0.0,
);

  static const textTheme = AppTextThemeExtension(
    typographyBody: AppTypography.typographyBody,
    typographyLabel: AppTypography.typographyLabel,
    typographyHeadline: AppTypography.typographyHeadline,
  );

  static AppTextThemeExtension applyTextColor(Color color) {
    return AppTextThemeExtension(
      typographyBody: typographyBody.copyWith(color: color),
      typographyLabel: typographyLabel.copyWith(color: color),
      typographyHeadline: typographyHeadline.copyWith(color: color),
    );
  }
}
class AppTextThemeExtension extends ThemeExtension<AppTextThemeExtension> {
  const AppTextThemeExtension({
    required this.typographyBody,
    required this.typographyLabel,
    required this.typographyHeadline,
  });

  final TextStyle? typographyBody;
  final TextStyle? typographyLabel;
  final TextStyle? typographyHeadline;

  @override
  ThemeExtension<AppTextThemeExtension> copyWith({
    TextStyle? typographyBody,
    TextStyle? typographyLabel,
    TextStyle? typographyHeadline,
  }) {
    return AppTextThemeExtension(
      typographyBody: typographyBody ?? this.typographyBody,
      typographyLabel: typographyLabel ?? this.typographyLabel,
      typographyHeadline: typographyHeadline ?? this.typographyHeadline,
    );
  }

  @override
  ThemeExtension<AppTextThemeExtension> lerp(
    covariant ThemeExtension<AppTextThemeExtension>? other,
    double t,
  ) {
    if (other is! AppTextThemeExtension) {
      return this;
    }

    return AppTextThemeExtension(
      typographyBody: TextStyle.lerp(typographyBody, other.typographyBody, t),
      typographyLabel: TextStyle.lerp(typographyLabel, other.typographyLabel, t),
      typographyHeadline: TextStyle.lerp(typographyHeadline, other.typographyHeadline, t),
    );
  }
}

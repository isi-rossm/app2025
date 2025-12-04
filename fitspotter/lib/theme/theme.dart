import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

@immutable
class CustomColors extends ThemeExtension<CustomColors> {
  const CustomColors({
    required this.celeste,
    required this.verdosos,
    required this.celestebaby,
    required this.celpotente,
  });

  final Color? celeste;
  final Color? verdosos;
  final Color? celestebaby;
  final Color? celpotente;

  @override
  CustomColors copyWith({
    Color? celeste,
    Color? verdosos,
    Color? celestebaby,
    Color? celpotente,
  }) {
    return CustomColors(
      celeste: celeste ?? this.celeste,
      verdosos: verdosos ?? this.verdosos,
      celestebaby: celestebaby ?? this.celestebaby,
      celpotente: celpotente ?? this.celpotente,
    );
  }

  @override
  CustomColors lerp(ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) return this;
    return CustomColors(
      celeste: Color.lerp(celeste, other.celeste, t),
      verdosos: Color.lerp(verdosos, other.verdosos, t),
      celestebaby: Color.lerp(celestebaby, other.celestebaby, t),
      celpotente: Color.lerp(celpotente, other.celpotente, t),
    );
  }
}

class AppTheme {
  static ThemeData lightTheme = FlexThemeData.light(
    scheme: FlexScheme.blueM3,
    subThemesData: const FlexSubThemesData(
      interactionEffects: true,
      tintedDisabledControls: true,
      useMaterial3Typography: true,
      useM2StyleDividerInM3: true,
      inputDecoratorIsFilled: true,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      alignedDropdown: true,
      navigationRailUseIndicator: true,
    ),
    visualDensity: FlexColorScheme.comfortablePlatformDensity,
    useMaterial3: true,
    cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
    fontFamily: GoogleFonts.prompt().fontFamily,
    extensions: const <ThemeExtension<dynamic>>[
      CustomColors(
        celeste: Color(0xFF2979FF),
        verdosos: Color(0xFF0077A6),
        celestebaby: Color(0xFFB9E9FA),
        celpotente: Color(0xFF40C4FF),
      ),
    ],
  );

  static ThemeData darkTheme = FlexThemeData.dark(
    scheme: FlexScheme.blueM3,
    subThemesData: const FlexSubThemesData(
      interactionEffects: true,
      tintedDisabledControls: true,
      blendOnColors: true,
      useMaterial3Typography: true,
      useM2StyleDividerInM3: true,
      inputDecoratorIsFilled: true,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      alignedDropdown: true,
      navigationRailUseIndicator: true,
    ),
    visualDensity: FlexColorScheme.comfortablePlatformDensity,
    useMaterial3: true,
    cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
    fontFamily: GoogleFonts.prompt().fontFamily,
    extensions: const <ThemeExtension<dynamic>>[
      CustomColors(
        celeste: Color(0xFF2979FF),
        verdosos: Color(0xFF0077A6),
        celestebaby: Color(0xFFB9E9FA),
        celpotente: Color(0xFF40C4FF),
      ),
    ],
  );
}

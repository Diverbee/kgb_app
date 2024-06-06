import 'package:flutter/material.dart';
import './colors.dart';

/* ------------------------------- Main Color ------------------------------- */

const MaterialColor mainteal =
    MaterialColor(_maintealPrimaryValue, <int, Color>{
  50: Color(0xFFE0F3F1),
  100: Color(0xFFB3E1DD),
  200: Color(0xFF80CDC7),
  300: Color(0xFF4DB8B0),
  400: Color(0xFF26A99F),
  500: Color(_maintealPrimaryValue),
  600: Color(0xFF009286),
  700: Color(0xFF00887B),
  800: Color(0xFF007E71),
  900: Color(0xFF006C5F),
});
const int _maintealPrimaryValue = 0xFF009A8E;

const MaterialColor maintealAccent =
    MaterialColor(_maintealAccentValue, <int, Color>{
  100: Color(0xFF9CFFF0),
  200: Color(_maintealAccentValue),
  400: Color(0xFF36FFE1),
  700: Color(0xFF1CFFDD),
});
const int _maintealAccentValue = 0xFF69FFE8;

/* ----------------------------- Secondary color ---------------------------- */

const MaterialColor secondyellow =
    MaterialColor(_secondyellowPrimaryValue, <int, Color>{
  50: Color(0xFFFFFDE0),
  100: Color(0xFFFFFBB3),
  200: Color(0xFFFFF880),
  300: Color(0xFFFFF54D),
  400: Color(0xFFFFF326),
  500: Color(_secondyellowPrimaryValue),
  600: Color(0xFFFFEF00),
  700: Color(0xFFFFED00),
  800: Color(0xFFFFEB00),
  900: Color(0xFFFFE700),
});
const int _secondyellowPrimaryValue = 0xFFFFF100;

const MaterialColor secondyellowAccent =
    MaterialColor(_secondyellowAccentValue, <int, Color>{
  100: Color(0xFFFFFFFF),
  200: Color(_secondyellowAccentValue),
  400: Color(0xFFFFF8BF),
  700: Color(0xFFFFF5A6),
});
const int _secondyellowAccentValue = 0xFFFFFEF2;

mixin SKSizes {
  static const borderWidth = 1.0;
  static const borderRadius = 12.0;
  static const inputPaddingVertical = 16.0;
  static const inputPaddingHorizontal = 24.0;
  static const bottomBarRadius = 25.0;
  static const bottomBarIcon = 24.0;
  static const bottomBarPadding = 12.0;
}

mixin SKThemes {
  static final light = ThemeData(
    fontFamily: 'Rubik',
    brightness: Brightness.light,
    primarySwatch: mainteal,
    primaryColor: SKColors.lightPrimary,
    scaffoldBackgroundColor: SKColors.lightComponent,
    disabledColor: SKColors.lightDisable,
    hoverColor: SKColors.lightBorder,
    colorScheme: const ColorScheme(
      primary: SKColors.lightPrimary,
      secondary: SKColors.lightSecondary,
      tertiary: SKColors.lightThird,
      surface: SKColors.lightComponent,
      background: SKColors.lightComponent,
      error: SKColors.errorColor,
      onPrimary: Colors.white,
      onSecondary: SKColors.lightText,
      onSurface: SKColors.lightText,
      onBackground: SKColors.lightText,
      onError: SKColors.lightText,
      brightness: Brightness.light,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w300,
        fontSize: 96,
        inherit: false,
        letterSpacing: -1.5,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      displayMedium: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w300,
        fontSize: 60,
        inherit: false,
        letterSpacing: -0.5,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      displaySmall: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w400,
        fontSize: 48.0,
        inherit: false,
        letterSpacing: 0,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      headlineLarge: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w400,
        fontSize: 40,
        inherit: false,
        letterSpacing: .25,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      headlineMedium: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w400,
        fontSize: 34,
        inherit: false,
        letterSpacing: .25,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      headlineSmall: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w400,
        fontSize: 24,
        inherit: false,
        letterSpacing: 0,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      labelLarge: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w500,
        fontSize: 14,
        inherit: false,
        letterSpacing: 1.25,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      labelMedium: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w500,
        fontSize: 11,
        inherit: false,
        letterSpacing: 1.5,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      labelSmall: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w500,
        fontSize: 10,
        inherit: false,
        letterSpacing: 1.5,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      titleLarge: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w500,
        fontSize: 20,
        inherit: false,
        letterSpacing: .15,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      titleMedium: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w400,
        fontSize: 16,
        inherit: false,
        letterSpacing: .15,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      titleSmall: TextStyle(
        color: SKColors.lightText,
        fontWeight: FontWeight.w500,
        fontSize: 14,
        inherit: false,
        letterSpacing: .1,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: SKColors.lightText,
        inherit: false,
        letterSpacing: .5,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: SKColors.lightText,
        inherit: false,
        letterSpacing: .25,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: SKColors.lightText,
        inherit: false,
        letterSpacing: .4,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
        decorationColor: SKColors.lightText,
      ),
    ),
    unselectedWidgetColor: SKColors.lightText,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: SKColors.lightDisable,
      unselectedItemColor: SKColors.secondPrimary,
    ),
  );

  static final dark = ThemeData(
    fontFamily: 'Rubik',
    brightness: Brightness.dark,
    primaryColor: SKColors.darkPrimary,
    scaffoldBackgroundColor: SKColors.darkComponent,
    disabledColor: SKColors.darkDisable,
    hoverColor: SKColors.darkBorder,
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        color: SKColors.darkText,
        fontWeight: FontWeight.w500,
        fontSize: 22.0,
      ),
      displayMedium: TextStyle(
        color: SKColors.darkText,
        fontWeight: FontWeight.w500,
        fontSize: 20.0,
      ),
      displaySmall: TextStyle(
        color: SKColors.darkText,
        fontWeight: FontWeight.w500,
        fontSize: 18.0,
      ),
      headlineMedium: TextStyle(
        color: SKColors.darkText,
        fontWeight: FontWeight.w500,
        fontSize: 16.0,
      ),
      headlineSmall: TextStyle(
        color: SKColors.darkText,
        fontWeight: FontWeight.w500,
        fontSize: 14.0,
      ),
      titleLarge: TextStyle(
        color: SKColors.darkText,
        fontWeight: FontWeight.w500,
        fontSize: 12.0,
      ),
      bodyLarge: TextStyle(
        fontSize: 12.0,
        fontWeight: FontWeight.w400,
        color: SKColors.darkText,
      ),
      bodyMedium: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w400,
        color: SKColors.darkText,
      ),
    ),
    unselectedWidgetColor: SKColors.darkText,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: SKColors.lightDisable,
      unselectedItemColor: SKColors.secondPrimary,
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: SKColors.darkPrimary,
      contentPadding: const EdgeInsets.only(
        left: SKSizes.inputPaddingHorizontal,
        top: SKSizes.inputPaddingVertical,
        right: SKSizes.inputPaddingHorizontal,
        bottom: SKSizes.inputPaddingVertical,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(SKSizes.borderRadius),
        borderSide: const BorderSide(color: SKColors.darkBorder),
      ),
    ),
    colorScheme: const ColorScheme(
      primary: SKColors.darkPrimary,
      secondary: SKColors.darkSecondary,
      tertiary: SKColors.darkThird,
      surface: SKColors.darkComponent,
      background: SKColors.darkComponent,
      error: SKColors.errorColor,
      onPrimary: Colors.white,
      onSecondary: SKColors.darkText,
      onSurface: SKColors.darkText,
      onBackground: SKColors.darkText,
      onError: SKColors.darkText,
      brightness: Brightness.dark,
    ).copyWith(error: SKColors.errorColor),
  );
}

enum ButtonState { loading, enabled, disabled }

const double primaryButtonHeight = 46.0;


// final ThemeData yellowTealTheme = ThemeData(
//   primaryColor: Color(0xFFFFF100), // Yellow
//   accentColor: Color(0xFF009A8E), // Teal
//   scaffoldBackgroundColor: Colors.white,
//   appBarTheme: AppBarTheme(
//     backgroundColor: Color(0xFFFFF100), // Yellow
//   ),
//   textTheme: TextTheme(
//     bodyText1: TextStyle(color: Colors.black),
//     bodyText2: TextStyle(color: Colors.black),
//   ),
// );


// final ThemeData tealYellowTheme = ThemeData(
//   primaryColor: Color(0xFF009A8E), // Teal
//   accentColor: Color(0xFFFFF100), // Yellow
//   scaffoldBackgroundColor: Colors.white,
//   appBarTheme: AppBarTheme(
//     backgroundColor: Color(0xFF009A8E), // Teal
//   ),
//   textTheme: TextTheme(
//     bodyText1: TextStyle(color: Colors.black),
//     bodyText2: TextStyle(color: Colors.black),
//   ),
// );

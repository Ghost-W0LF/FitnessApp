import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();
  static final ThemeData appThemeLight = ThemeData(
      // Define the default brightness and colors.
      brightness: Brightness.light,
      primaryColorLight: Colors.white,
      primarySwatch: _primarySwatch,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: _appBarThemeLight,
      iconButtonTheme: _iconButtonThemeDataLight,
      colorScheme: _lightColorScheme,
      outlinedButtonTheme: _outlineButtonThemeDataLight,
      textTheme: _textThemeLight,
      // cardTheme: CardTheme(color: _primarySwatch.shade50),
      toggleButtonsTheme: const ToggleButtonsThemeData(
        selectedColor: _primary,
      ),
      primaryColorDark: _primary);

  // Define the default font family.
  // fontFamily: Constants.fontThemeName,

  // Define the default `TextTheme`. Use this to specify the default
  // text styling for headlines, titles, bodies of text, and more.
  static final TextTheme _textThemeLight = TextTheme(
    displayLarge: _getHeadlineFontTextStyle().copyWith(
        fontSize: 30.sp,
        fontWeight: FontWeight.w700,
        decorationThickness: 1.8,
        color: _foregroundLight),
    titleLarge: _getHeadlineFontTextStyle().copyWith(
        fontSize: 20.0.sp,
        fontWeight: FontWeight.w700,
        decorationThickness: 1.8,
        color: _foregroundLight),
    titleMedium: _getHeadlineFontTextStyle().copyWith(
        fontSize: 16.0.sp,
        fontWeight: FontWeight.w700,
        decorationThickness: 1.8,
        color: _foregroundLight),
    titleSmall: _getHeadlineFontTextStyle().copyWith(
        fontSize: 12.0.sp,
        decorationThickness: 1.8,
        fontWeight: FontWeight.w700,
        color: _foregroundLight),
    bodyLarge: _getBodyFontTextStyle().copyWith(
        fontSize: 20.0.sp,
        decorationThickness: 1.8,
        fontWeight: FontWeight.w500,
        color: _foregroundLight),
    bodyMedium: _getBodyFontTextStyle().copyWith(
        fontSize: 16.0.sp,
        decorationThickness: 1.8,
        fontWeight: FontWeight.w500,
        color: _foregroundLight),
    bodySmall: _getBodyFontTextStyle().copyWith(
      fontSize: 12.0.sp,
      color: _foregroundLight,
      decorationThickness: 1.8,
    ),
  );

  /// Outlined Button theme for light theme.
  static final OutlinedButtonThemeData _outlineButtonThemeDataLight =
      OutlinedButtonThemeData(
    style: ButtonStyle(
      textStyle: MaterialStateProperty.all(const TextStyle(color: _primary)),
      backgroundColor: const MaterialStatePropertyAll(Colors.white),
      foregroundColor: const MaterialStatePropertyAll(_primary),
      side: MaterialStateProperty.all(
        const BorderSide(
          color: _primary,
        ),
      ),
    ),
  );

  // Color scheme for light theme.
  static const ColorScheme _lightColorScheme = ColorScheme.light(
    primary: _primary,
    secondary: _secondary,
    background: Colors.white,
    surface: Colors.white,
    onPrimary: Colors.white,
    onSecondary: Colors.black,
    onBackground: Colors.black,
    onSurface: Colors.black,
    error: Colors.red,
    onError: Colors.white,
    brightness: Brightness.light,
  );

  /// Icon button theme for light theme.
  static final IconButtonThemeData _iconButtonThemeDataLight =
      IconButtonThemeData(
    style: ButtonStyle(
        iconColor: MaterialStateProperty.all(_primary),
        foregroundColor: MaterialStateProperty.all(_primary)),
  );

  /// App theme for dark mode.
  static final ThemeData appThemeDark = ThemeData(
    // primaryColor: Colors.grey.shade800,
    // brightness: Brightness.dark,
    primarySwatch: _greySwatch,
        scaffoldBackgroundColor: Colors.grey.shade800,
    appBarTheme: _appBarThemeDark,
    iconButtonTheme: _iconButtonThemeDataDark,
    colorScheme: _darkColorScheme,
    textTheme: _textThemeDark,
    textButtonTheme: _textButtonThemeData,
    bottomNavigationBarTheme: _bottomNavigationBarThemeDark,
    buttonTheme: _buttonThemeDark,
    outlinedButtonTheme: _outlineButtonThemeDataDark,
    // cardTheme: CardTheme(color: Colors.grey.shade900),
    toggleButtonsTheme: const ToggleButtonsThemeData(
      selectedColor: Colors.white,
    ),
    primaryColorDark: Colors.white,
    primaryColorLight: Colors.grey.shade800,
  );

  /// Icon button theme for dark theme.
  static final IconButtonThemeData _iconButtonThemeDataDark =
      IconButtonThemeData(
    style: ButtonStyle(
      iconColor: MaterialStateProperty.all(Colors.white),
      foregroundColor: MaterialStateProperty.all(_primary),
    ),
  );

  /// Color scheme for dark theme.
  static final ColorScheme _darkColorScheme = ColorScheme.dark(
    primary: _primary,
    secondary: Colors.grey,
    background: Colors.grey,
    surface: Colors.grey.shade800,
    onPrimary: Colors.grey,
    onSecondary: Colors.white,
    onBackground: Colors.white,
    onSurface: Colors.black,
    error: Colors.red,
    onError: Colors.white,
    brightness: Brightness.dark,
  );

  /// Text theme for dark theme.
  static final TextTheme _textThemeDark = TextTheme(
    displayLarge: _getHeadlineFontTextStyle().copyWith(
      fontSize: 30.sp,
      fontWeight: FontWeight.w700,
      decorationThickness: 1.8,
      color: Colors.white,
    ),
    titleLarge: _getHeadlineFontTextStyle().copyWith(
      fontSize: 20.0.sp,
      fontWeight: FontWeight.w700,
      decorationThickness: 1.8,
      color: Colors.white,
    ),
    titleMedium: _getHeadlineFontTextStyle().copyWith(
      fontSize: 16.0.sp,
      fontWeight: FontWeight.w700,
      decorationThickness: 1.8,
      color: Colors.white,
    ),
    titleSmall: _getHeadlineFontTextStyle().copyWith(
      fontSize: 12.0.sp,
      decorationThickness: 1.8,
      fontWeight: FontWeight.w700,
      color: Colors.white,
    ),
    bodyLarge: _getBodyFontTextStyle().copyWith(
      fontSize: 20.0.sp,
      decorationThickness: 1.8,
      fontWeight: FontWeight.w500,
      color: Colors.white,
    ),
    bodyMedium: _getBodyFontTextStyle().copyWith(
      fontSize: 16.0.sp,
      decorationThickness: 1.8,
      fontWeight: FontWeight.w500,
      color: Colors.white,
    ),
    bodySmall: _getBodyFontTextStyle().copyWith(
      fontSize: 12.0.sp,
      color: Colors.black,
      decorationThickness: 1.8,
    ),
  );

  /// Text button theme for dark theme.
  static final TextButtonThemeData _textButtonThemeData = TextButtonThemeData(
      style: ButtonStyle(
    foregroundColor: MaterialStatePropertyAll(_greySwatch.shade300),
  ));

  /// Bottom navigation bar theme for dark theme.
  static final BottomNavigationBarThemeData _bottomNavigationBarThemeDark =
      BottomNavigationBarThemeData(
    backgroundColor: Colors.grey.shade800,
    elevation: 0,
    selectedItemColor: Colors.white,
    unselectedItemColor: _greySwatch.shade400,
  );

  /// Button theme for dark theme.
  static const ButtonThemeData _buttonThemeDark = ButtonThemeData(
    buttonColor: Colors.white,
    textTheme: ButtonTextTheme.primary,
  );

  /// Outlined button theme for dark theme.
  static final OutlinedButtonThemeData _outlineButtonThemeDataDark =
      OutlinedButtonThemeData(
    style: ButtonStyle(
      textStyle:
          MaterialStateProperty.all(const TextStyle(color: Colors.white)),
      backgroundColor: MaterialStatePropertyAll(Colors.grey.shade800),
      foregroundColor: const MaterialStatePropertyAll(Colors.white),
      side: MaterialStateProperty.all(
        const BorderSide(
          color: Colors.white,
        ),
      ),
    ),
  );
    /// App bar theme for dark theme.
  static final AppBarTheme _appBarThemeDark = AppBarTheme(
    color: Colors.grey.shade800,
    elevation: 0,
    systemOverlayStyle: SystemUiOverlayStyle.light.copyWith(
        systemNavigationBarColor: Colors.white,
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark),
    iconTheme: const IconThemeData(color: Colors.white),
    centerTitle: true,
    titleTextStyle: _getBodyFontTextStyle().copyWith(
      color: Colors.white,
      fontSize: 16.sp,
      fontWeight: FontWeight.bold,
    ),
  );

  /// Appbar theme for light theme.
  static final AppBarTheme _appBarThemeLight = AppBarTheme(
      actionsIconTheme: const IconThemeData(color: Colors.grey),
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: const IconThemeData(color: _primary),
      systemOverlayStyle: SystemUiOverlayStyle.light.copyWith(
          systemNavigationBarColor: Colors.white,
          statusBarColor: Colors.white,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.dark),
      centerTitle: true,
      titleTextStyle: _getBodyFontTextStyle().copyWith(
          color: _primary, fontSize: 16.sp, fontWeight: FontWeight.bold));

  ///#########################START COLORS############################################

  static const MaterialColor _primarySwatch =
      MaterialColor(0xff0066FF, <int, Color>{
    50: Color(0xFFE0EDFF),
    100: Color(0xFFB3D1FF),
    200: Color(0xFF80B3FF),
    300: Color(0xFF4D94FF),
    400: Color(0xFF267DFF),
    500: Color(0xff0066FF),
    600: Color(0xFF005EFF),
    700: Color(0xFF0053FF),
    800: Color(0xFF0049FF),
    900: Color(0xFF0038FF),
  });
  // static const MaterialColor _accentSwatch =
  //     MaterialColor(0xffF2F4FF, <int, Color>{
  //   100: Color(0xFFFFFFFF),
  //   200: Color(0xffF2F4FF),
  //   400: Color(0xFFBFC9FF),
  //   700: Color(0xFFA6B4FF),
  // });

  static const MaterialColor _greySwatch =
      MaterialColor(0xff808080, <int, Color>{
    50: Color(0xFFF0F0F0),
    100: Color(0xFFD9D9D9),
    200: Color(0xFFC0C0C0),
    300: Color(0xFFA6A6A6),
    400: Color(0xFF939393),
    500: Color(0xff808080),
    600: Color(0xFF787878),
    700: Color(0xFF6D6D6D),
    800: Color(0xFF636363),
    900: Color(0xFF505050),
  });
  static const Color _secondary = Color(0x800066FF);

  static const Color _primary = Color(0xff0066FF);
  // static const Color _accentValue = Color(0xffF2F4FF);
  static const Color _darkGray = Color(0xff686868);
  static get darkGray => _darkGray;
  static const Color _lightGray = Color(0xffAAAAAA);

  static get lightGray => _lightGray;
  // static const Color _secondaryButtonBg = Color(0xffE5F1FA);

  // static const Color _backgroundLight = Color(0XFFF5F9FA);
  static const Color _foregroundLight = Color(0xff0E1920);

  // static const Color _backgroundDark = Color(0xff05090A);
  // static const Color _foregroundDark = Color(0xffDFEAF1);
  static Color shimmerBaseColor = Colors.grey.shade500.withOpacity(0.5);
  static Color shimmerHighlightColor = Colors.grey.shade100.withOpacity(0.5);

  ///#########################END COLORS############################################

  static Color primaryColor(BuildContext context) {
    return Theme.of(context).colorScheme.primary;
  }

  static TextStyle? titleLargeTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.titleLarge;
  }

  static TextStyle? titleMediumTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.titleMedium;
  }

  static TextStyle? titleSmallTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.titleSmall;
  }

  static TextStyle? bodyLargeTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.bodyLarge;
  }

  static TextStyle? bodyMediumTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.bodyMedium;
  }

  static TextStyle? bodySmallTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.bodySmall;
  }
    static TextStyle _getHeadlineFontTextStyle() {
    return GoogleFonts.laila();
  }

  static TextStyle _getBodyFontTextStyle() {
    return GoogleFonts.imprima();
  }

  static Color secondaryColor(BuildContext context) {
    return Theme.of(context).colorScheme.secondary;
  }

  static Color onPrimaryColor(BuildContext context) {
    return Theme.of(context).colorScheme.onPrimary;
  }

  static Color onSurfaceColor(BuildContext context) {
    return Theme.of(context).colorScheme.onSurface;
  }

  static Color backgroundColor(BuildContext context) {
    return Theme.of(context).colorScheme.background;
  }

  static IconButtonThemeData iconButtonTheme(BuildContext context) {
    return Theme.of(context).iconButtonTheme;
  }

  static OutlinedButtonThemeData outlinedButtonTheme(BuildContext context) {
    return Theme.of(context).outlinedButtonTheme;
  }

  static TextButtonThemeData textButtonTheme(BuildContext context) {
    return Theme.of(context).textButtonTheme;
  }

  static ButtonThemeData buttonTheme(BuildContext context) {
    return Theme.of(context).buttonTheme;
  }

  static AppBarThemeData appBarTheme(BuildContext context) {
    return Theme.of(context).appBarTheme;
  }

  static Color getPrimaryColor(BuildContext context) {
    return Theme.of(context).colorScheme.primary;
  }

  static ColorScheme colorScheme(BuildContext context) {
    return Theme.of(context).colorScheme;
  }

  static Color primaryColorDark(BuildContext context) {
    return Theme.of(context).primaryColorDark;
  }

  static Color primaryColorLight(BuildContext context) {
    return Theme.of(context).primaryColorLight;
  }

  static TextTheme textTheme(BuildContext context) {
    return Theme.of(context).textTheme;
  }

  static SystemUiOverlayStyle systemUiOverlayStyle(BuildContext context) {
    return Theme.of(context).appBarTheme.systemOverlayStyle!;
  }
}

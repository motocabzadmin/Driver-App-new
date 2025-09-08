import 'package:driver/main.dart';
import 'package:driver/utils/dark_theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class AppColors {
  //===========================================================================================
  //primary swatch
  static const Map<int, Color> primaryColor = {
    50: Color.fromRGBO(1, 199, 5, 0.1),
    100: Color.fromRGBO(1, 199, 5, 0.2),
    200: Color.fromRGBO(1, 199, 5, 0.3),
    300: Color.fromRGBO(1, 199, 5, 0.4),
    400: Color.fromRGBO(1, 199, 5, 0.5),
    500: Color.fromRGBO(1, 199, 5, 0.6),
    600: Color.fromRGBO(1, 199, 5, 0.7),
    700: Color.fromRGBO(1, 199, 5, 0.8),
    800: Color.fromRGBO(1, 199, 5, 0.9),
    900: Color.fromRGBO(1, 199, 5, 1),
  };
  // Dark Mode Color
  static const Color black = Color.fromRGBO(0, 0, 0, 1);
  static const Color green = Color.fromRGBO(23, 44, 20, 1);
  static const Color whitePrimary = Color.fromRGBO(255, 255, 255, 1);
  static const Color whiteSecondary = Color.fromRGBO(250, 250, 250, 1);
  static const Color greenPrimary = Color.fromRGBO(1, 199, 5, 1);
  static const Color greenSecondary = Color.fromRGBO(179, 147, 82, 1);
  static const Color greenTertiary = Color.fromRGBO(108, 255, 111, 1);
  static const Color greenQuaternary = Color.fromRGBO(148, 170, 144, 1);
  static const Color darkPrimary = Color.fromRGBO(10, 10, 10, 1);
  static const Color darkSecondary = Color.fromRGBO(19, 19, 19, 1);
  static const Color darkTertiary = Color.fromRGBO(35, 35, 35, 1);
  static const Color darkQuaternary = Color.fromRGBO(49, 49, 49, 1);
  static const Color darkQuinary = Color.fromRGBO(80, 80, 80, 1);
  static const Color greyPrimary = Color.fromRGBO(229, 229, 229, 1);
  static const Color greySecondary = Color.fromRGBO(225, 225, 225, 1);
  static const Color greyTertiary = Color.fromRGBO(243, 243, 243, 1);
  static const Color greyQuaternary = Color.fromRGBO(146, 146, 146, 1);
  static const Color greyQuinary = Color.fromRGBO(179, 179, 179, 1);
  static const Color greyEnd = Color.fromRGBO(127, 127, 127, 1);
  static const Color greyNextEnd = Color.fromRGBO(110, 110, 110, 1);
  static const Color redPrimary = Color.fromRGBO(255, 0, 0, 1);
  static const Color redSecondary = Color.fromRGBO(221, 40, 27, 1);
  static const Color yellowPrimary = Color.fromRGBO(254, 205, 5, 1);
  static const Color yellowSecondary = Color.fromRGBO(90, 252, 79, 1);
  static const Color yellowTertiary = Color.fromRGBO(203, 255, 0, 1);

  static const Color darkContainerBorder = Color.fromRGBO(98, 98, 98, 1);

  static const Color newRewardBadgeBackgroundDark =
      Color.fromRGBO(165, 173, 165, 1);
  static const Color newRewardBadgeBackgroundLight =
      Color.fromRGBO(176, 188, 176, 1);

  static const Color newRewardIconBackgroundDark =
      Color.fromRGBO(60, 60, 60, 1);

  static const Color newRewardTextColorInLight = Color.fromRGBO(76, 76, 76, 1);

  static const Color quickSelectButtonBackgroundColor =
      Color.fromRGBO(245, 244, 242, 1);

  static const Color celebrationBackgroundColor =
      Color.fromRGBO(248, 248, 242, 1);

  static const Color flexButtonBackgroundColor =
      Color.fromRGBO(243, 243, 249, 1);

  static const Color transparent = Colors.transparent;

  // Gradient
  static LinearGradient darkGradient = LinearGradient(colors: <Color>[
    darkQuinary,
    darkQuaternary,
  ]);
  static LinearGradient lightGradient = LinearGradient(colors: <Color>[
    black.withValues(alpha: 0.3),
    black.withValues(alpha: 0.1),
  ]);

  // Transaction Icon Gradient
  static LinearGradient transactionGradient = LinearGradient(colors: <Color>[
    greenPrimary,
    greenTertiary,
  ]);

  // Button Linear Gradient
  static List<Color> buttonLinearGradient = <Color>[
    Color.fromRGBO(76, 255, 0, 1),
    Color.fromRGBO(61, 203, 24, 1),
    Color.fromRGBO(53, 178, 36, 1),
    Color.fromRGBO(46, 152, 48, 1),
  ];

  // Quick Select Linear Gradient
  static List<Color> quickSelectColorsList = <Color>[
    Color.fromRGBO(76, 255, 0, 1),
    Color.fromRGBO(61, 203, 24, 1),
    Color.fromRGBO(53, 178, 36, 1),
    Color.fromRGBO(46, 152, 48, 1),
  ];

  // statusBar
  static SystemUiOverlayStyle splashStatusBar() {
    return const SystemUiOverlayStyle(
        statusBarColor: transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: black,
        systemNavigationBarIconBrightness: Brightness.light,
        systemNavigationBarDividerColor: transparent);
  }

  static SystemUiOverlayStyle transparentStatusBar() {
    return SystemUiOverlayStyle(
        statusBarColor: transparent,
        statusBarBrightness: isDarkMode() ? Brightness.light : Brightness.dark,
        statusBarIconBrightness:
            isDarkMode() ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: isDarkMode() ? black : whitePrimary,
        systemNavigationBarIconBrightness:
            isDarkMode() ? Brightness.light : Brightness.dark,
        systemNavigationBarDividerColor: transparent);
  }

  static SystemUiOverlayStyle onBoardingStatusBar() {
    return SystemUiOverlayStyle(
      statusBarColor: transparent,
      statusBarIconBrightness:
          isDarkMode() ? Brightness.light : Brightness.dark,
      systemNavigationBarColor: isDarkMode() ? black : whitePrimary,
      systemNavigationBarIconBrightness:
          isDarkMode() ? Brightness.light : Brightness.dark,
      systemNavigationBarDividerColor: transparent,
    );
  }

  static SystemUiOverlayStyle signupStatusBar() {
    return SystemUiOverlayStyle(
      statusBarColor: transparent,
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: isDarkMode() ? black : whitePrimary,
      systemNavigationBarIconBrightness:
          isDarkMode() ? Brightness.light : Brightness.dark,
      systemNavigationBarDividerColor: transparent,
    );
  }

  static bool isDarkMode() {
    return Provider.of<DarkThemeProvider>(navigatorKey.currentContext!,
            listen: false)
        .darkModeEnabled;
  }

  static void toggleTheme() {
    return Provider.of<DarkThemeProvider>(navigatorKey.currentContext!,
            listen: false)
        .toggleTheme();
  }
}

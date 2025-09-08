import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:flutter/material.dart';

class Styles {
  static ThemeData themeData(bool isDarkTheme, BuildContext context) {
    return ThemeData(
      primarySwatch: const MaterialColor(0x5AB93B, AppColors.primaryColor),
      useMaterial3: false,
      colorScheme: ColorScheme(
          brightness: isDarkTheme ? Brightness.dark : Brightness.light,
          primary: isDarkTheme ? AppColors.greenPrimary : AppColors.darkPrimary,
          onPrimary:
              isDarkTheme ? AppColors.darkPrimary : AppColors.greenPrimary,
          secondary:
              isDarkTheme ? AppColors.whitePrimary : AppColors.whitePrimary,
          onSecondary:
              isDarkTheme ? AppColors.whitePrimary : AppColors.whitePrimary,
          error: isDarkTheme ? AppColors.whitePrimary : AppColors.whitePrimary,
          onError:
              isDarkTheme ? AppColors.whitePrimary : AppColors.whitePrimary,
          surface:
              isDarkTheme ? AppColors.whitePrimary : AppColors.whitePrimary,
          onSurface:
              isDarkTheme ? AppColors.whitePrimary : AppColors.whitePrimary),
      primaryColor:
          isDarkTheme ? AppColors.darkPrimary : AppColors.greenPrimary,
      hintColor: AppColors.greyQuaternary,
      brightness: isDarkTheme ? Brightness.dark : Brightness.light,
      textSelectionTheme: Theme.of(context).textSelectionTheme.copyWith(
            cursorColor:
                isDarkTheme ? AppColors.whitePrimary : AppColors.whitePrimary,
          ),
      buttonTheme: ButtonThemeData(
        textTheme:
            ButtonTextTheme.primary, //  <-- dark text for light whitePrimary
        colorScheme: Theme.of(context).colorScheme.copyWith(
            primary:
                isDarkTheme ? AppColors.greenPrimary : AppColors.darkPrimary),
      ),
      fontFamily: poppins,
      appBarTheme: AppBarTheme(
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white)),
    );
  }
}

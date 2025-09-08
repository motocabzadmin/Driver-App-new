import 'package:driver/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DarkThemePreference {
  static const themeStatus = "THEMESTATUS";

  setDarkTheme(int value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt(themeStatus, value);
    bool isDarkTheme = (value == 2);
    if (isDarkTheme) {
      Constants.mapStyle = await rootBundle
          .loadString('assets/google_map_style/dark_mode_style.json');
    } else {
      Constants.mapStyle = await rootBundle
          .loadString('assets/google_map_style/light_mode_style.json');
    }
    debugPrint("Get Theme : $value");
  }

  Future<int> getTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isDarkTheme = ((prefs.getInt(themeStatus) ?? 1) == 2);
    if (isDarkTheme) {
      Constants.mapStyle = await rootBundle
          .loadString('assets/google_map_style/dark_mode_style.json');
    } else {
      Constants.mapStyle = await rootBundle
          .loadString('assets/google_map_style/light_mode_style.json');
    }
    debugPrint("Get Theme : ${prefs.getInt(themeStatus)}");
    return prefs.getInt(themeStatus) ?? 1;
  }
}

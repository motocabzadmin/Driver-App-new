import 'dart:async';

import 'package:driver/controllers/splash_controller.dart';
import 'package:driver/helper/check_permissions.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/utils/dark_theme_preference.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:location/location.dart';

class DarkThemeProvider with ChangeNotifier {
  DarkThemePreference darkThemePreference = DarkThemePreference();

  int _darkTheme = 2; // 0 for default (system theme), 1 for light, 2 for dark
  bool _darkModeEnabled = true;

  int get darkTheme => _darkTheme;
  bool get darkModeEnabled => _darkModeEnabled;

  // Constructor to initialize the theme preference
  DarkThemeProvider() {
    _loadThemePreference();
  }

  // Load the saved theme preference and update the state
  Future<void> _loadThemePreference() async {
    _darkTheme = await darkThemePreference.getTheme();

    if (_darkTheme == 2) {
      enableDarkMode();
    } else if (_darkTheme == 1) {
      disableDarkMode();
    } else {
      _darkModeEnabled = getSystemThem();
      notifyListeners();
    }
  }

  // Update the theme preference and notify listeners
  set darkTheme(int value) {
    _darkTheme = value;
    darkThemePreference.setDarkTheme(value);
    if (value == 2) {
      enableDarkMode();
    } else if (value == 1) {
      disableDarkMode();
    } else {
      _darkModeEnabled = getSystemThem();
      notifyListeners();
    }
  }

  void enableDarkMode() {
    _darkModeEnabled = true;
    notifyListeners();
    // Get.find<HomeController>().getMapStyle();
  }

  void disableDarkMode() {
    _darkModeEnabled = false;
    notifyListeners();
  }

  void toggleTheme() async {
    _darkModeEnabled = !darkModeEnabled;
    await darkThemePreference.setDarkTheme(_darkModeEnabled ? 2 : 1);
    debugPrint("Dark Moode : $_darkModeEnabled");
    notifyListeners();
  }

  // Determine the current theme (system, dark, or light)
  bool getThem() {
    return darkTheme == 0 ? getSystemThem() : darkTheme == 2;
  }

  // Check the system's current theme
  bool getSystemThem() {
    var brightness =
        SchedulerBinding.instance.platformDispatcher.platformBrightness;
    return brightness == Brightness.dark;
  }

  /*=====================================================================>
   Location Updating
  <======================================================================*/

  Location changeLocationValue = Location();
  StreamSubscription<LocationData>? locationSubscription;

  onCurrentLocationChange() async {
    localUserUuid = await LocalDb.getUuid ?? '';
    bool isLocation = await CheckPermissions.checkLocationPermission();
    if (isLocation) {
      changeLocationValue.changeSettings(
        accuracy: LocationAccuracy.high,
        interval: 20000, //Milliseconds
        distanceFilter: 200, //Meters
      );

      locationSubscription = changeLocationValue.onLocationChanged.listen((
        LocationData currentLocation,
      ) async {
        if (currentLocation.latitude != null) {
          await FireStoreUtils.updateDriverCurrentLocation(
            currentLatitude: currentLocation.latitude!,
            currentLongitude: currentLocation.longitude!,
          );
        }
      });
    }
  }
}

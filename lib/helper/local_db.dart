import 'package:driver/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalDb {
  static String volumeOnOff = "volumeOnOff";
  static String uuid = "uuid";
  static String storeRideStart = "storeRideStart";
  static String storeRideStartTime = "storeRideStartTime";
  static const languageCodeKey = "languageCodeKey";

  //=============================================================================
  // Set volumeOnOff
  static Future<void> storeVolumeOnOffValue(bool value) async {
    // initialized shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // Store volumeOnOff in shared preferences
    sharedPreferences.setBool(volumeOnOff, value);
  }

  // Get volumeOnOff
  static Future<bool> get getVolumeOnOffValue async {
    // Initialized shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // Get the volumeOnOff  which we have stored in sharedPreferences before
    bool? volumeValue = sharedPreferences.getBool(volumeOnOff);
    return volumeValue ?? true;
  }

  //=============================================================================
  // Set uuid
  static Future<void> storeUuid(String value) async {
    // initialized shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // Store uuid in shared preferences
    sharedPreferences.setString(uuid, value);
  }

  // Get uuid
  static Future<String?> get getUuid async {
    // Initialized shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // Get the uuid  which we have stored in sharedPreferences before
    String? uuidValue = sharedPreferences.getString(uuid);
    return uuidValue;
  }

  //=============================================================================
  // Set uuid
  static Future<void> storeRideStartValue(bool value) async {
    // initialized shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // Store uuid in shared preferences
    sharedPreferences.setBool(storeRideStart, value);
  }

  // Get uuid
  static Future<bool?> get getRideStartValue async {
    // Initialized shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // Get the uuid  which we have stored in sharedPreferences before
    bool? rideStartValue = sharedPreferences.getBool(storeRideStart);
    return rideStartValue;
  }

  //=============================================================================
  // Set uuid
  static Future<void> storeRideStartTimeValue(String value) async {
    // initialized shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // Store uuid in shared preferences
    sharedPreferences.setString(storeRideStartTime, value);
  }

  // Get uuid
  static Future<String?> get getRideStartTimeValue async {
    // Initialized shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // Get the uuid  which we have stored in sharedPreferences before
    String? rideStartTime = sharedPreferences.getString(storeRideStartTime);
    return rideStartTime;
  }

  //=============================================================================
  // Set volumeOnOff
  static Future<void> storeLanguageValue(String value) async {
    // initialized shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // Store volumeOnOff in shared preferences
    sharedPreferences.setString(languageCodeKey, value);
  }

  // Get volumeOnOff
  static Future<String> get getLanguageValue async {
    // Initialized shared preferences
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // Get the volumeOnOff  which we have stored in sharedPreferences before
    String? language = sharedPreferences.getString(languageCodeKey);
    return language ?? Constants.englishCode;
  }
}

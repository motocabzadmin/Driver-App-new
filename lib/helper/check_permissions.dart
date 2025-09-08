import 'package:driver/views/widgets/open_setting_popup.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class CheckPermissions {
  static Future<bool> checkLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  static Future<bool> reqLocationPermission() async {
    bool isLocationEnabled = await checkLocationPermission();
    if (isLocationEnabled) {
      return true;
    } else {
      LocationPermission permission = await Geolocator.requestPermission();
      return permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse;
    }
  }

  static Future<bool> checkNotificationPermission() async {
    return await Permission.notification.isGranted;
  }

  static Future<bool> reqNotificationPermission() async {
    PermissionStatus notificationPermission =
        await Permission.notification.request();
    return notificationPermission.isGranted;
  }

  static gotoSetting({required String description}) {
    openSettingPopup(
        description: description,
        onTap: () {
          Get.back();
          openAppSettings();
        });
  }
}

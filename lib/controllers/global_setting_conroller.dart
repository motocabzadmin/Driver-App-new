import 'dart:developer';

import 'package:driver/controllers/splash_controller.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/models/currency_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/services/localization_service.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/notification_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GlobalSettingController extends GetxController {
  @override
  void onInit() {
    notificationInit();
    getCurrentCurrency();
    super.onInit();
  }

  getCurrentCurrency() async {
    Constants.currentLangCode = await LocalDb.getLanguageValue;
    LocalizationService().changeLocale(Constants.currentLangCode);
    await FireStoreUtils().getGoogleAPIKey();
    await FireStoreUtils.getStripe();
    await FireStoreUtils.getTwilio();

    await FireStoreUtils().getCurrency().then((value) {
      debugPrint("=========>");
      debugPrint("$value");
      if (value != null) {
        Constants.currencyModel = value;
      } else {
        Constants.currencyModel = CurrencyModel(
          id: "",
          code: "USD",
          decimalDigits: 2,
          enable: true,
          name: "US Dollar",
          symbol: "\$",
          symbolAtRight: false,
        );
      }
    });
  }

  NotificationService notificationService = NotificationService();

  notificationInit() {
    notificationService.initInfo().then((value) async {
      String token = await NotificationService.getToken();
      log(":::::::TOKEN:::::: $token");

      if (FirebaseAuth.instance.currentUser != null) {
        String uuidValue = await LocalDb.getUuid ?? '';
        localUserUuid = uuidValue;
        if (localUserUuid != '') {
          await FireStoreUtils.updateDriverFCM(token);
          await FireStoreUtils.getDriverProfile(
            FireStoreUtils.getCurrentUid(),
          ).then((value) {
            if (value != null) {
              MyDriverUserModel driverUserModel = value;
              driverUserModel.fcmToken = token;
              // FireStoreUtils.updateDriverUser(driverUserModel);
            }
          });
        }
      }
    });
  }
}

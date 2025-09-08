import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:driver/views/widgets/no_internet_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

Future<bool> checkInternet(VoidCallback onTap) async {
  var connectivityResult = await (Connectivity().checkConnectivity());
  if (connectivityResult.contains(ConnectivityResult.mobile)) {
    if (await InternetConnectionChecker.instance.hasConnection) {
      debugPrint("Connected with mobile");
      return true;
    } else {
      debugPrint("no connection");
      Future.delayed(Duration.zero, () {
        showNoInternetConnectionBottomSheet(() {
          Get.back();
          onTap();
        });
      });
      return false;
    }
  } else if (connectivityResult.contains(ConnectivityResult.wifi)) {
    if (await InternetConnectionChecker.instance.hasConnection) {
      debugPrint("Connected with wifi");
      return true;
    } else {
      debugPrint("no connection");
      Future.delayed(Duration.zero, () {
        showNoInternetConnectionBottomSheet(() {
          Get.back();
          onTap();
        });
      });
      return false;
    }
  } else {
    debugPrint(" not Connected");
    Future.delayed(Duration.zero, () {
      showNoInternetConnectionBottomSheet(() {
        Get.back();
        onTap();
      });
    });
    return false;
  }
}

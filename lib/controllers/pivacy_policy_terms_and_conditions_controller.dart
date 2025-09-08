import 'package:driver/helper/connection_checker.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PivacyPolicyTermsAndConditionsController extends GetxController {
  @override
  void onInit() {
    getData();
    super.onInit();
  }

  /*==========================================================================>
    Loading
  <===========================================================================*/
  bool? isLoading;
  setLoading(bool value) {
    isLoading = value;
    if (value) {
      loaderDialog();
    } else {
      Get.back();
    }
  }

  /*==========================================================================>
    Firease Functions
  <===========================================================================*/

  getData() {
    Future.delayed(Duration.zero, () async {
      setLoading(true);
      final hasInternet = await checkInternet(() => getData());
      if (!hasInternet) {
        setLoading(false);
        return;
      }

      try {
        await FireStoreUtils.getPrivacyPolicyAndtermsAndConditions();
        setLoading(false);
      } catch (error) {
        setLoading(false);
        debugPrint("error==========>$error");
      }
    });
  }
}

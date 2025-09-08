import 'dart:async';

import 'package:driver/constant/collection_name.dart';
import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/bank_details_model.dart';
import 'package:driver/models/custom_models/live_tracking_screen_navigation_model.dart';
import 'package:driver/models/driver_document_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/models/user_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/date_and_time_formate.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:get/get.dart';

String? localUserUuid;
bool liveTrackingScreen = false;

class SplashController extends GetxController {
  @override
  void onInit() {
    getVolumeValue();
    FireStoreUtils.getRideDistanceAndPoints();
    Timer(const Duration(seconds: 3), () => redirectScreen());
    super.onInit();
  }

  getVolumeValue() async {
    Constants.isVolumeOn = await LocalDb.getVolumeOnOffValue;
    update();
  }

  redirectScreen() async {
    localUserUuid = await LocalDb.getUuid ?? '';
    if (localUserUuid != '') {
      MyDriverUserModel driverUserModel =
          await FireStoreUtils.getCurrentDriver();
      final servicesList = await FireStoreUtils.getService();
      Constants.validServicesList.clear();
      int? driverRank =
          servicesList
              .firstWhereOrNull(
                (service) => service.id == driverUserModel.serviceId,
              )
              ?.rank;

      if (driverRank != null) {
        // Add services to validServicesList based on rank
        Constants.validServicesList.addAll(
          servicesList
              .where((s) => s.rank != null && s.rank! <= driverRank)
              .map((s) => (s.id ?? "")),
        );
      }
      if (driverUserModel.driverSubscription?.id !=
          CollectionName.adminCommission) {
        if (DateAndTimeFormate.hasSubscriptionTimePassed(
          driverUserModel.driverSubscription!.endSubscriptionDate,
        )) {
          await FireStoreUtils.updateDriverSubscription(null).then((value) {
            if (value == true) {
              driverUserModel.driverSubscription = DriverSubscriptionModel(
                id: CollectionName.adminCommission,
              );
              Constants.driverSubscriptionModel =
                  driverUserModel.driverSubscription ??
                  DriverSubscriptionModel();
            }
          });
        }
      }

      NewOrderModel orderModel = await FireStoreUtils.checkDriverActiveRide();
      if (orderModel.driverId != null) {
        UserModel biddingUserModel =
            await FireStoreUtils.getCustomer(orderModel.userId!) ?? UserModel();

        if (Get.currentRoute != RouterHelper.liveLocationTrackingScreen) {
          await FireStoreUtils.updateDriverIsDriving(true);
          Get.offAllNamed(
            RouterHelper.liveLocationTrackingScreen,
            arguments: LiveTrackingScreenNavigationModel(
              orderModel: orderModel,
              driverUserModel: driverUserModel,
              bidingUserModel: biddingUserModel,
            ),
          );
        }
      } else {
        await FireStoreUtils.updateDriverIsDriving(false);
        await navigateToIncompleteProfileScreen(driverUserModel);
      }
    } else {
      Get.offAllNamed(RouterHelper.onBoardoingScreen);
    }
  }

  navigateToIncompleteProfileScreen(MyDriverUserModel userModel) async {
    final myDriverDocumentModel =
        await FireStoreUtils.getDocumentOfDriver() ?? MyDriverDocumentModel();
    final bankDetailModel =
        await FireStoreUtils.getBankDetails() ?? BankDetailsModel();
    final authenticationController = Get.find<AuthenticationController>();

    authenticationController.setUserData(
      userModel,
      myDriverDocumentModel,
      bankDetailModel,
    );

    if (userModel.profilePic == null || userModel.profilePic == "") {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.createProfileScreen);
    } else if (userModel.firstName == null || userModel.firstName == "") {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.createProfileScreen);
    } else if (userModel.lastName == null || userModel.lastName == "") {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.createProfileScreen);
    } else if (userModel.phoneNumber == null || userModel.phoneNumber == "") {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.createProfileScreen);
    } else if (userModel.email == null || userModel.email == "") {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.createProfileScreen);
    } else if (myDriverDocumentModel.driverLicense!.frontSide == null) {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.driverLicense!.backSide == null) {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.licenseVerificationScreen);
    } else if (userModel.myVehicleInformation!.name == null) {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.licenseVerificationScreen);
    } else if (userModel.myVehicleInformation!.vehicleNumber == null) {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.licenseVerificationScreen);
    } else if (userModel.myVehicleInformation!.tinNumber == null) {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.vehicleInsuranceDocument == null) {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.vehicleRegistrationCertificate == null) {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.businessLicense!.frontSide == null) {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.businessLicense!.backSide == null) {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.businessRegistrationCertificate == null) {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.licenseVerificationScreen);
    } else if (bankDetailModel.accountNumber == null) {
      Get.offAllNamed(RouterHelper.signUpScreen);
      Get.toNamed(RouterHelper.licenseVerificationScreen);
    } else {
      Get.offAllNamed(RouterHelper.homeScreen);
    }
  }
}

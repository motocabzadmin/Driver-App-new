import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:driver/constant/collection_name.dart';
import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/controllers/splash_controller.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/custom_models/setting_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/language_model.dart';
import 'package:driver/models/transfer_amount_model.dart';
import 'package:driver/models/withdraw_history_model.dart';
import 'package:driver/services/localization_service.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/screens/setting_screen/components/delete_account_empty_wallet_popup.dart';
import 'package:driver/views/widgets/error_popup.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingController extends GetxController {
  /*=======================================================================
  Scafold Key 
  ========================================================================*/
  GlobalKey<ScaffoldState> settingScaffoldKey = GlobalKey<ScaffoldState>();

  List<SettingModel> settingList = <SettingModel>[
    SettingModel(title: Constants.languageText, icon: Images.iconLanguage),
    SettingModel(
        title: Constants.lightDarkMode, icon: Images.iconLightDarkMode),
    SettingModel(
        title: Constants.paymentSetting, icon: Images.iconPaymentSetting),
    SettingModel(title: Constants.dynamicSound, icon: Images.iconDynamicSound),
    SettingModel(
        title: Constants.deleteAccount, icon: Images.iconDeleteAccount),
  ];

  List<WithDrawHistoryModel> withDrawHistoryModel = [];
  List<TransferAmountModel> transferAmountModel = [];

  // on Side Menu Open
  onSideMenuTap() async {
    if (settingScaffoldKey.currentState!.isDrawerOpen) {
      settingScaffoldKey.currentState!.closeDrawer();
    } else {
      settingScaffoldKey.currentState!.openDrawer();
    }
    debugPrint("Side Menu");
  }

  /*=======================================================================
  Language Selection
  ========================================================================*/
  List<LanguageModel> languageList = <LanguageModel>[
    LanguageModel(
        name: Constants.englishText,
        code: Constants.englishCode,
        enable: false),
    LanguageModel(
        name: Constants.amharicText,
        code: Constants.amharicCode,
        enable: false),
  ];

  setLanguage(LanguageModel value) {
    for (var element in languageList) {
      if (element.code == value.code) {
        element.enable = true;
      } else {
        element.enable = false;
      }
    }
    update();
  }

  setSelectedLanguage() async {
    setLoading(true);
    try {
      LanguageModel selectedLanguage = languageList.firstWhere(
        (element) => element.enable == true,
        orElse: () => LanguageModel(),
      );
      Constants.currentLangCode = selectedLanguage.code!;
      LocalizationService().changeLocale(Constants.currentLangCode);
      await LocalDb.storeLanguageValue(Constants.currentLangCode);
      Get.back();
      setLoading(false);
    } catch (e) {
      setLoading(false);
      debugPrint("Error in setSelectedLanguage: $e");
    }
    update();
  }

  getCurrentLanguage() async {
    Constants.currentLangCode = await LocalDb.getLanguageValue;
    for (var element in languageList) {
      if (element.code == Constants.currentLangCode) {
        element.enable = true;
      } else {
        element.enable = false;
      }
    }
    update();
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

  MyDriverUserModel? myDriverUserModel = MyDriverUserModel();
  @override
  void onInit() {
    super.onInit();
    Future.delayed(Duration.zero, () {
      // getCustomerWallet(customerId);
      getUser();
    });
  }

  getUser() async {
    setLoading(true);
    await getCurrentLanguage();
    await FireStoreUtils.getCurrentDriver().then((value) {
      if (value.email != null) {
        myDriverUserModel = value;
        setLoading(false);
      }
    });
  }

  /*==========================================================================>
    Set Dark Mode
  <===========================================================================*/
  setTheme() {
    AppColors.toggleTheme();
    update();
  }

  FirebaseAuth auth = FirebaseAuth.instance;
  deleteAccountCheck() async {
    setLoading(true);
    transferAmountModel = (await FireStoreUtils.getTransferAmountRequests())!;
    withDrawHistoryModel = (await FireStoreUtils.getWithdrawHistory())!;
    if (transferAmountModel.isNotEmpty &&
        transferAmountModel.any((element) =>
            element.status!.toLowerCase() ==
            StaticStrings.pendingText.toLowerCase())) {
      setLoading(false);
      showErrorPopup(description: Constants.emptyTransferAmountRequest);
      return;
    } else if (withDrawHistoryModel.isNotEmpty &&
        withDrawHistoryModel.any((element) =>
            element.paymentStatus!.toLowerCase() ==
            StaticStrings.pendingText.toLowerCase())) {
      setLoading(false);
      showErrorPopup(description: Constants.emptyWithDrawalAmountRequest);
      return;
    } else {
      setLoading(false);
      deleteAccountEmptyWalletPopup(
        description: Constants.emptyWalletAmount,
        onTap: () {
          deleteAccount();
        },
      );
      return;
    }
  }

  deleteAccount() {
    try {
      setLoading(true);
      deleteStripeAccount().then((value) async {
        if (value) {
          final collectionRef =
              FirebaseFirestore.instance.collection(CollectionName.driverUsers);
          await collectionRef.doc(myDriverUserModel!.id!).delete();

          LocalDb.storeUuid('');
          localUserUuid = null;
          await auth.signOut();
          Constants.validServicesList.clear();
          setLoading(false);
          Get.offAllNamed(RouterHelper.signUpScreen);
          final authController = Get.find<AuthenticationController>();
          authController.clearControllerValues();
          showToast(Constants.accountDeletion.tr);
        } else {
          setLoading(false);
        }
      });
    } catch (e) {
      setLoading(false);
      debugPrint('Error deleting user: $e');
    }
  }

  onVolumeTap() async {
    Constants.isVolumeOn = !Constants.isVolumeOn;
    await LocalDb.storeVolumeOnOffValue(Constants.isVolumeOn);
    update();
  }

  /*=======================================================================
    Delete Stripe Account  
  ========================================================================*/
  Dio dio = Dio();
  Future<bool> deleteStripeAccount() async {
    bool isDeleted = false;

    try {
      final String url =
          "https://api.stripe.com/v1/customers/${myDriverUserModel?.stripeAccountId}";
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
        // Add more headers as needed
      };

      final response = await dio.delete(
        url,
        options: Options(headers: headers),
      );
      debugPrint("Response: ${response.statusCode} - ${response.data}");

      if (response.statusCode == 200) {
        debugPrint("Stripe account deleted successfully.");
        isDeleted = true;
      } else {
        debugPrint("Failed to delete account: ${response.data}");
        isDeleted = false;
      }
    } catch (e) {
      // debugPrint('Error deleting stripe account: $e');
      if (e is DioException) {
        debugPrint('Error: ${e.response?.statusCode} - ${e.response?.data}');
      } else {
        debugPrint('Unexpected error: $e');
      }
      isDeleted = false;
    }
    return isDeleted;
  }
}

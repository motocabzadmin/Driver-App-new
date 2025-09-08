import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/helper/connection_checker.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/custom_models/drawer_model.dart';
import 'package:driver/models/custom_models/live_tracking_screen_navigation_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/models/user_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/home_screen/components/document_verification_popup.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SideMenuController extends GetxController {
  //=================================Drawer Items=========================================>

  int selectedIndex = 0;
  List<DrawerModel> drawerItems = [
    DrawerModel(
      icon: Images.iconHome,
      title: Constants.home,
      screen: RouterHelper.homeScreen,
    ),
    DrawerModel(
      icon: Images.iconWallet,
      title: Constants.myWallet,
      screen: RouterHelper.myWalletScreen,
    ),
    DrawerModel(
        icon: Images.iconRide,
        title: Constants.myRides,
        screen: RouterHelper.myRidesScreen),
    DrawerModel(
      icon: Images.iconIncome,
      title: Constants.myIncomes,
      screen: RouterHelper.myIncomesScreen,
    ),
    DrawerModel(
      icon: Images.iconReward,
      title: Constants.motoRewards,
      screen: RouterHelper.rewardScreen,
    ),
    DrawerModel(
      icon: Images.iconSettings,
      title: Constants.settings,
      screen: RouterHelper.settingScreen,
    ),
    DrawerModel(
      icon: Images.iconSubscription,
      title: Constants.subscriptionText,
      screen: RouterHelper.driverSubscriptionScreen,
    ),
    DrawerModel(
      icon: Images.iconContactus,
      title: Constants.contactUs,
      screen: RouterHelper.contactUsScreen,
    ),
    DrawerModel(
      icon: Images.iconInviteFriend,
      title: Constants.inviteAFriend,
      screen: RouterHelper.inviteAFriendScreen,
    ),
    DrawerModel(
      icon: Images.iconLogout,
      title: Constants.logout,
      screen: '',
    ),
  ];

  @override
  onInit() {
    setDrawerIndex();
    getUserProfile();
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

  setDrawerIndex() {
    selectedIndex =
        drawerItems.indexWhere((element) => element.screen == Get.currentRoute);
  }

  changeSelectedIndexValue(int index) async {
    if (selectedIndex != index) {
      if ((index == 1 || index == 2 || index == 3 || index == 4) &&
          !Constants.isDriverDocumentVerified) {
        documentVerificationPopup();
      } else {
        selectedIndex = index;
        update();
        final item = drawerItems[index];
        switch (index) {
          // Home Screen
          case 0:
            checkActiveOrder(item);
            break;
          // My Wallet
          case 1:
            Get.offAllNamed(item.screen);
            break;
          // My Ride
          case 2:
            Get.offAllNamed(item.screen);
            break;
          // My Income
          case 3:
            Get.offAllNamed(item.screen);
            break;
          // Rewards
          case 4:
            Get.offAllNamed(item.screen);
            break;
          // Settiings
          case 5:
            Get.offAllNamed(item.screen);
            break;
          // Subscription
          case 6:
            Get.offAllNamed(item.screen);
            break;
          // Contact Us
          case 7:
            Get.offAllNamed(item.screen);
            break;
          // Invite a friend
          case 8:
            Get.offAllNamed(item.screen);
            break;
          // LogOut
          case 9:
            logOut();
            break;
          default:
            break;
        }
      }
    } else {
      Get.back();
    }
  }

  checkActiveOrder(DrawerModel item) async {
    setLoading(true);
    final hasInternet = await checkInternet(() => checkActiveOrder(item));
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      NewOrderModel orderModel = await FireStoreUtils.checkDriverActiveRide();
      if (orderModel.driverId != null) {
        MyDriverUserModel driverUserModel =
            await FireStoreUtils.getCurrentDriver();

        UserModel biddingUserModel =
            await FireStoreUtils.getCustomer(orderModel.userId!) ?? UserModel();
        setLoading(false);
        if (Get.currentRoute != RouterHelper.liveLocationTrackingScreen) {
          await FireStoreUtils.updateDriverIsDriving(true);
          Get.offAllNamed(RouterHelper.liveLocationTrackingScreen,
              arguments: LiveTrackingScreenNavigationModel(
                orderModel: orderModel,
                driverUserModel: driverUserModel,
                bidingUserModel: biddingUserModel,
              ));
        } else {
          Get.back();
        }
      } else {
        setLoading(false);
        Get.offAllNamed(item.screen);
      }
    } catch (error) {
      setLoading(false);
      debugPrint("Error Navigating : $error");
    }
  }

  /*==========================================================================>
    Get User Profile
  <===========================================================================*/
  getUserProfile() async {
    final driver = await FireStoreUtils.getCurrentDriver();
    Constants.driverPic = driver.profilePic ?? '';
    Constants.isDriverDocumentVerified = driver.isDocumnetVerified ?? false;
    Constants.driverFirstName = driver.firstName ?? Constants.anonymous.tr;
    Constants.driverFullName = driver.fullName ?? Constants.anonymous.tr;
    Constants.driverReviewsSum = (driver.reviewsSum ?? 0).toString();
    Constants.driverReviewsCount = (driver.reviewsCount ?? 0).toString();
    Constants.driverSubscriptionModel =
        driver.driverSubscription ?? DriverSubscriptionModel();
    Future.delayed(Duration.zero, () => update());
  }

  //==========================================================================>

  logOut() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => logOut());
    if (!hasInternet) {
      return;
    }
    try {
      NewOrderModel orderModel = await FireStoreUtils.checkDriverActiveRide();
      if (orderModel.id != null) {
        setLoading(false);
        Get.back();
        showToast(Constants.cannotLogout.tr);
      } else {
        await FireStoreUtils.logOut().then((value) {
          Constants.validServicesList.clear();
          setLoading(false);
          Get.offAllNamed(RouterHelper.signUpScreen);
          final authController = Get.find<AuthenticationController>();
          authController.clearControllerValues();
        });
      }
    } catch (error) {
      setLoading(false);
      debugPrint("catchError--->$error");
    }
  }
}

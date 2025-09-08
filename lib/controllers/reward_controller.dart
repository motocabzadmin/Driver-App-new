import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver/models/custom_models/reward_package_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/wallet_transaction_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

class RewardController extends GetxController {
  /*=======================================================================
  Scafold Key 
  ========================================================================*/

  GlobalKey<ScaffoldState> rewardScaffoldKey = GlobalKey<ScaffoldState>();

  // on Side Menu Open
  onSideMenuTap() async {
    if (rewardScaffoldKey.currentState!.isDrawerOpen) {
      rewardScaffoldKey.currentState!.closeDrawer();
    } else {
      rewardScaffoldKey.currentState!.openDrawer();
    }
    debugPrint("Side Menu");
  }

  bool isLoading = false;
  @override
  void onInit() async {
    isLoading = true;
    await Future.delayed(Duration.zero).then((_) {
      getCurrentUser();
    });
    super.onInit();
  }

  MyDriverUserModel? currentUser;

  String goldPoint = '';
  String goldPointDescription = '';
  String platinumPoint = '';
  String platinumPointDescription = '';
  String diamondPoint = '';
  String diamondPointDescription = '';

  String selectedPackagePoint = '';
  String selectedPackagePointDescription = '';
  String selectedPackageIcon = '';
  String selectedPackageName = '';
  String diamondPackageAmount = '';

  List<RewardPackageModel> packagesList = [];
  getCurrentUser() async {
    setLoading(true);
    isLoading = true;
    update();
    currentUser = await FireStoreUtils.getCurrentDriver();
    FireStoreUtils.getDriverRewardData().then((value) {
      goldPoint = value['Gold']['points'].toString();
      goldPointDescription = value['Gold']['statement'].toString();

      diamondPoint = value['Diamond']['points'].toString();
      diamondPointDescription = value['Diamond']['statement'].toString();

      platinumPoint = value['Platinum']['points'].toString();
      platinumPointDescription = value['Platinum']['statement'].toString();
      packagesList.clear();
      packagesList.add(
        RewardPackageModel(
          type: Constants.goldText,
          point: goldPoint,
          statement: goldPointDescription,
          description:
              "${Constants.unlockGold.tr} $goldPoint ${Constants.pointsText.tr.toLowerCase()}.",
        ),
      );
      packagesList.add(
        RewardPackageModel(
          type: Constants.platinumText,
          point: platinumPoint,
          statement: platinumPointDescription,
          description:
              "${Constants.unlockPlatinum.tr} $platinumPoint ${Constants.pointsText.tr.toLowerCase()}.",
        ),
      );
      packagesList.add(
        RewardPackageModel(
          type: Constants.diamondText,
          point: diamondPoint,
          statement: diamondPointDescription,
          description:
              "${Constants.unlockDiamond.tr} $diamondPoint ${Constants.pointsText.tr.toLowerCase()}.",
        ),
      );
      diamondPackageAmount = diamondPoint;

      if (double.parse(
            currentUser!.points == null ? '0' : currentUser!.points!,
          ) <
          double.parse(goldPoint)) {
        selectedPackagePoint = goldPoint;
        selectedPackagePointDescription = goldPointDescription;
        selectedPackageIcon = Images.iconGold;
        selectedPackageName = Constants.goldText;
      } else if (double.parse(
            currentUser!.points == null ? '0' : currentUser!.points!,
          ) <
          double.parse(platinumPoint)) {
        selectedPackagePoint = platinumPoint;
        selectedPackagePointDescription = platinumPointDescription;
        selectedPackageIcon = Images.iconPlatinum;
        selectedPackageName = Constants.platinumText;
      } else {
        diamondPackageAmount = diamondPoint;
        selectedPackagePoint = diamondPoint;
        selectedPackagePointDescription = diamondPointDescription;
        selectedPackageIcon = Images.iconDiamond;
        selectedPackageName = Constants.diamondText;
      }
      isLoading = false;
      setLoading(false);
      update();
    });
  }

  createReferralCodeAndUpdateUser() async {
    setLoading(true);
    String referralCode = generateReferralCode();
    currentUser!.referralCode = referralCode;
    FireStoreUtils.updateDriverUser(currentUser!).then((value) {
      if (value) {
        setLoading(false);
        SharePlus.instance.share(
          ShareParams(
            text:
                "${Constants.hiThisIs.tr} ${currentUser!.fullName}. ${Constants.imUsingMotoDriverAppToEarnByDrivingAndItsBeenAGreatExperienceUseMyReferralCode.tr} ${currentUser!.referralCode} ${Constants.toSignUpAndStartEarningWithFlexibleHoursDownloadTheAppHere.tr}: ${Constants.inviteLink}. ${Constants.letsGrowTogether.tr}",
          ),
        );
      } else {
        setLoading(false);
      }
    });
  }

  String generateReferralCode() {
    const String chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final Random random = Random();
    String randomPart =
        List.generate(4, (_) => chars[random.nextInt(chars.length)]).join();
    int timestamp = DateTime.now().millisecondsSinceEpoch;
    String timePart = timestamp.toRadixString(36).toUpperCase().substring(0, 2);
    return randomPart + timePart;
  }

  redeemNow(String redeemPoint, String redeemAmount) async {
    DateTime now = DateTime.now();
    debugPrint(
      "${DateTime.fromMillisecondsSinceEpoch(currentUser!.expiryDateOfPoints!.millisecondsSinceEpoch)}",
    );
    if (now.isBefore(
      DateTime.fromMillisecondsSinceEpoch(
        currentUser!.expiryDateOfPoints!.millisecondsSinceEpoch,
      ),
    )) {
      setLoading(true);
      currentUser!.points =
          "0"; //(double.parse(currentUser!.points!) - double.parse(redeemPoint == '' ? '500' : redeemPoint)).toStringAsFixed(0);
      WalletTransactionModel walletTransactionModel = WalletTransactionModel(
        amount: redeemAmount,
        createdDate: Timestamp.fromDate(DateTime.now()),
        id: Constants.getUuid(),
        paymentType: 'Reward',
        transactionId: "",
        userId: FireStoreUtils.getCurrentUid(),
        userType: "Driver",
        note: "Rewards",
        orderType: StaticStrings.transactionText,
        cardNumber: "",
      );
      await FireStoreUtils.setWalletTransaction(walletTransactionModel).then((
        value,
      ) async {
        if (value == true) {
          currentUser!.walletAmount =
              (double.parse(currentUser!.walletAmount!) +
                      double.parse(redeemAmount))
                  .toString();
          currentUser!.expiryDateOfPoints = null;
          await FireStoreUtils.updateDriverUser(currentUser!).then((value) {
            setLoading(false);
          });
        }
      });
    }
    update();
  }

  formatExpiryDateValue(Timestamp timestamp) {
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(
      timestamp.millisecondsSinceEpoch,
    );
    String formattedDate = DateFormat('MMM dd yyyy').format(dateTime);
    return formattedDate;
  }

  /*==========================================================================>
    Loading
  <===========================================================================*/
  bool? isLoadingData;
  setLoading(bool value) {
    isLoadingData = value;
    if (value) {
      loaderDialog();
    } else {
      Get.back();
    }
  }
}

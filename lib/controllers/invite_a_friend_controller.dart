import 'dart:math';

import 'package:driver/helper/debouncer.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class InviteAFriendController extends GetxController {
  /*=======================================================================
  Scafold Key
  ========================================================================*/
  GlobalKey<ScaffoldState> inviteFriendScaffoldKey = GlobalKey<ScaffoldState>();

  final debouncer = DeBouncer(milliseconds: 1000);

  // on Side Menu Open
  onSideMenuTap() async {
    if (inviteFriendScaffoldKey.currentState!.isDrawerOpen) {
      inviteFriendScaffoldKey.currentState!.closeDrawer();
    } else {
      inviteFriendScaffoldKey.currentState!.openDrawer();
    }
    debugPrint("Side Menu");
  }

  @override
  void onInit() {
    getCurrentUser();
    super.onInit();
  }

  MyDriverUserModel? currentUser;

  getCurrentUser() async {
    Constants.referralPoints = '';
    update();
    currentUser = await FireStoreUtils.getCurrentDriver();
    await FireStoreUtils.getRideDistanceAndPoints();
    update();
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

  shareLink() {
    setLoading(true);
    debouncer.run(() async {
      if (currentUser != null) {
        if (currentUser!.referralCode == null) {
          setLoading(false);
          createReferralCodeAndUpdateUser();
        } else {
          setLoading(false);
          SharePlus.instance.share(
            ShareParams(
              text:
                  "${Constants.hiThisIs.tr} ${currentUser!.fullName}. ${Constants.imUsingMotoDriverAppToEarnByDrivingAndItsBeenAGreatExperienceUseMyReferralCode.tr} ${currentUser!.referralCode} ${Constants.toSignUpAndStartEarningWithFlexibleHoursDownloadTheAppHere.tr}: ${Constants.inviteLink} ${Constants.letsGrowTogether.tr}",
            ),
          );
        }
      }
    });
  }
}

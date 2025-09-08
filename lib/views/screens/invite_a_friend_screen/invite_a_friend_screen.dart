import 'package:driver/controllers/invite_a_friend_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/side_menu/side_menu.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class InviteAFriendScreen extends StatefulWidget {
  const InviteAFriendScreen({super.key});

  @override
  State<InviteAFriendScreen> createState() => _InviteAFriendScreenState();
}

class _InviteAFriendScreenState extends State<InviteAFriendScreen> {
  // final debouncer = DeBouncer(milliseconds: 1000);
  DateTime? _lastPressedAt;
  // Tracks the last time the back button was pressed
  final _exitWarningDuration = const Duration(seconds: 2);
  // Time window for double back press

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<InviteAFriendController>(
        init: InviteAFriendController(),
        builder: (controller) {
          return SafeArea(
            top: false,
            child: PopScope(
              canPop: false,
              onPopInvokedWithResult: (didPop, result) {
                debugPrint("On Did Pop====================> $didPop");
                debugPrint("On Did Pop Result====================> $result");
                debugPrint(
                    "Is Back====================> ${DateTime.now().difference(_lastPressedAt ?? DateTime.now()) < _exitWarningDuration}");
                final now = DateTime.now();
                // Check if the last pressed time is within the exit window
                if (_lastPressedAt == null ||
                    now.difference(_lastPressedAt!) > _exitWarningDuration) {
                  // _lastPressedAt = now;
                  // showExitToast(Constants.doublePressBackToExit.tr);
                  if (Get.currentRoute != RouterHelper.homeScreen) {
                    Get.offAllNamed(RouterHelper.homeScreen);
                  }
                }
                // else {
                //   SystemNavigator.pop();
                // }
              },
              child: Scaffold(
                key: controller.inviteFriendScaffoldKey,
                backgroundColor: AppColors.greenPrimary,
                drawer: const SideMenu(),
                drawerScrimColor: (AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.darkPrimary)
                    .withValues(alpha: 0.08),
                appBar: DrawerAppBar(
                  title: Constants.inviteAFriend,
                  isProfileShown: true,
                  onDrawerTap: () => controller.onSideMenuTap(),
                ),
                body: Container(
                  decoration: BoxDecoration(
                    color: AppColors.isDarkMode()
                        ? AppColors.darkPrimary
                        : AppColors.whitePrimary,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(33),
                      topRight: Radius.circular(33),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      20.height,
                      Container(
                        height: 380.h,
                        padding: EdgeInsets.only(left: 34.w, top: 36.h),
                        alignment: Alignment.topLeft,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          image: DecorationImage(
                              image: AssetImage(Images.rewardImage),
                              fit: BoxFit.cover),
                        ),
                        child: Row(
                          children: [
                            Constants.motoText.tr.toUpperCase().toText(
                                  color: AppColors.whitePrimary,
                                  fontSize: 24,
                                  fontWeight: w600,
                                ),
                            5.width,
                            Constants.rewards.tr.toText(
                              color: AppColors.greenSecondary,
                              fontSize: 24,
                              fontWeight: w600,
                            ),
                          ],
                        ),
                      ),
                      24.height,
                      Constants.inviteFriendDescription.tr
                          .toText(
                              color: AppColors.isDarkMode()
                                  ? AppColors.whitePrimary
                                  : AppColors.darkPrimary,
                              fontSize: 24,
                              maxLine: 2,
                              fontWeight: w700,
                              textAlign: TextAlign.center)
                          .center,
                      12.height,
                      "${Constants.inviteMoreToSignUpUsingYourLink.tr}\n ${Constants.andYoullGet.tr} ${currencyString(Constants.referralPoints)}"
                          .toText(
                              color: (AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                      : AppColors.darkPrimary)
                                  .withValues(alpha: 0.5),
                              fontSize: 16,
                              maxLine: 2,
                              fontWeight: w700,
                              textAlign: TextAlign.center)
                          .center,
                      20.height,
                      Container(
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: AppColors.isDarkMode()
                              ? AppColors.darkQuaternary
                              : AppColors.greySecondary,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Constants.inviteLink.toText(
                              color: AppColors.isDarkMode()
                                  ? AppColors.whitePrimary
                                  : AppColors.darkPrimary,
                              fontSize: 16,
                              fontWeight: w400,
                            ),
                            const Spacer(),
                            Container(
                              height: 45.h,
                              width: 150.w,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 4.w,
                                  vertical: (Constants.currentLangCode == "en"
                                      ? 4.h
                                      : 0.h)),
                              decoration: BoxDecoration(
                                color: AppColors.greenPrimary,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  svgAssetImage(Images.iconCopy,
                                      height: 18.w, width: 18.w),
                                  6.width,
                                  SizedBox(
                                    width: 115.w,
                                    child: Constants.shareAppLink.tr
                                        .toUpperCase()
                                        .toText(
                                          color: AppColors.whitePrimary,
                                          fontSize: 14,
                                          maxLine: 2,
                                          fontWeight: w500,
                                        ),
                                  ),
                                ],
                              ),
                            ).onPress(() => controller.shareLink()),
                          ],
                        ).paddingOnly(left: 12.w, right: 3.w).center,
                      ),
                      const Spacer(),
                      PrimaryButton(
                        buttonName: Constants.referAFriend,
                        onPressed: () => controller.shareLink(),
                        radius: 50.w,
                      ),
                      20.height,
                    ],
                  ).paddingSymmetric(horizontal: 16.w),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

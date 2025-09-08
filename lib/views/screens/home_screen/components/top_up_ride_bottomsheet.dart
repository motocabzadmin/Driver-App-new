import 'package:driver/helper/router_helper.dart';
import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

showTopUpRideBottomSheet() {
  showModalBottomSheet(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(33),
        topRight: Radius.circular(33),
      ),
    ),
    isScrollControlled: true,
    backgroundColor:
        AppColors.isDarkMode() ? AppColors.darkPrimary : AppColors.whitePrimary,
    context: navigatorKey.currentContext!,
    builder: (BuildContext context) {
      return SafeArea(
        child: Wrap(
          children: [
            Stack(
              children: [
                Container(
                  height: 335.h,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      image: DecorationImage(
                          image: AssetImage(Images.iconTopUpPng),
                          fit: BoxFit.cover)),
                ),
                CrossButton(
                  iconColor: AppColors.redPrimary,
                  backgroundColor: Colors.transparent,
                ).paddingOnly(top: 12.h, right: 12.w),
              ],
            ).paddingOnly(top: 24.h),
            Constants
                .topUp50OrMoreToEnableOnlineModeAndStartReceivingRideRequests.tr
                .toText(
                  fontSize: 22,
                  fontWeight: w400,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.visible,
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary,
                )
                .paddingOnly(bottom: 30.h, top: 15.h),
            PrimaryButton(
                buttonName: Constants.topUpText.tr.toUpperCase(),
                onPressed: () {
                  // Get.back();
                  Get.offAllNamed(RouterHelper.myWalletScreen);
                }).paddingOnly(bottom: 40.h)
          ],
        ).paddingSymmetric(horizontal: 16.w).paddingOnly(
              bottom: MediaQuery.viewInsetsOf(context).bottom,
            ),
      );
    },
  );
}

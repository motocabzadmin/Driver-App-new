import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<void> appllicationSentBottomSheet(VoidCallback onPressed) {
  return showModalBottomSheet(
      context: navigatorKey.currentContext!,
      backgroundColor: AppColors.isDarkMode()
          ? AppColors.darkPrimary
          : AppColors.whitePrimary,
      isDismissible: true,
      isScrollControlled: false,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(33),
          topRight: Radius.circular(33),
        ),
      ),
      builder: (context) {
        return Wrap(
          children: [
            Column(
              children: [
                CrossButton().paddingOnly(top: 24.h, bottom: 10.h),
                svgAssetImage(Images.iconSubmitTick).paddingOnly(bottom: 24.h),
                Constants.applicationSent.tr.toText(
                  fontSize: 24,
                  fontWeight: w700,
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary,
                ),
                Constants
                    .verificationProcessWillTake24HourOurSupportTeamWillContactYouShortlyForTheVerificationPurpose
                    .tr
                    .toText(
                      fontSize: 16,
                      fontWeight: w400,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.visible,
                      color: AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.darkPrimary,
                    )
                    .paddingSymmetric(vertical: 16.h, horizontal: 30.w),
                PrimaryButton(
                  buttonName: Constants.doneText.tr.toUpperCase(),
                  onPressed: onPressed,
                ).paddingOnly(bottom: 40.h),
              ],
            ).paddingSymmetric(horizontal: 16.w),
          ],
        ).paddingOnly(bottom: MediaQuery.of(context).viewInsets.bottom);
      });
}

import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

showNoInternetConnectionBottomSheet(VoidCallback onTap) {
  showModalBottomSheet(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(33),
        topRight: Radius.circular(33),
      ),
    ),
    backgroundColor:
        AppColors.isDarkMode() ? AppColors.darkPrimary : AppColors.whitePrimary,
    context: navigatorKey.currentContext!,
    useSafeArea: true,
    isDismissible: false,
    builder: (BuildContext context) {
      return PopScope(
        canPop: false,
        child: Wrap(
          alignment: WrapAlignment.center,
          children: [
            Column(
              children: [
                Image.asset(
                  Images.iconNoInternetPng,
                  height: 180.h,
                ).paddingOnly(top: 40.h, bottom: 20.h),
                Constants.noInternetConnection.tr
                    .toText(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.black,
                    )
                    .paddingOnly(bottom: 10.h),
                Constants.internetConnectionMessage.tr
                    .toText(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      overflow: TextOverflow.visible,
                      textAlign: TextAlign.center,
                      color: (AppColors.isDarkMode()
                              ? AppColors.whitePrimary
                              : AppColors.black)
                          .withValues(alpha: 0.5),
                    )
                    .paddingOnly(bottom: 20.h, left: 20.w, right: 20.w),
                PrimaryButton(
                  buttonName: Constants.tryAgain.tr,
                  onPressed: onTap,
                ).paddingOnly(bottom: 10.h),
              ],
            )
          ],
        ).paddingSymmetric(horizontal: 16.w),
      ).paddingOnly(bottom: MediaQuery.of(context).viewInsets.bottom);
    },
  );
}

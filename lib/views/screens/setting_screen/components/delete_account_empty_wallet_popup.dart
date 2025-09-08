import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

deleteAccountEmptyWalletPopup(
    {required String description, VoidCallback? onTap}) {
  return showModalBottomSheet(
    context: navigatorKey.currentContext!,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(33),
        topRight: Radius.circular(33),
      ),
    ),
    isScrollControlled: true,
    backgroundColor:
        AppColors.isDarkMode() ? AppColors.darkPrimary : AppColors.whitePrimary,
    builder: (context) {
      return Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          SizedBox(
            height: Get.height * 0.26,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                20.height,
                CrossButton(),
                20.height,
                Constants.deleteAccount.tr
                    .toText(
                      fontSize: 20,
                      fontWeight: w700,
                      color: AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.darkPrimary,
                    )
                    .center
                    .paddingOnly(bottom: 10.h),
                description.tr
                    .toText(
                      fontSize: 18,
                      fontWeight: w400,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.visible,
                      color: AppColors.isDarkMode()
                          ? AppColors.darkQuinary
                          : AppColors.darkPrimary,
                    )
                    .center
                    .paddingOnly(bottom: 32.h),
                PrimaryButton(
                  buttonName: Constants.deleteAccount.tr.toUpperCase(),
                  onPressed: onTap!,
                  buttonColor: AppColors.greenPrimary,
                  borderColor: AppColors.greenPrimary,
                ),
              ],
            ).paddingSymmetric(horizontal: 16.w),
          ),
          Positioned(
            top: -50.h,
            child: Container(
              height: 100.h,
              width: 100.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: AppColors.transactionGradient,
                shape: BoxShape.circle,
              ),
              child: svgAssetImage(Images.iconDeleteBackIcon),
            ),
          ),
        ],
      );
    },
  );
}

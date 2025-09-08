import 'package:driver/helper/router_helper.dart';
import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

showToast(String message, {int isError = 1}) {
  ScaffoldMessenger.of(navigatorKey.currentContext!)
      .showSnackBar(customSnackBar(message, isError));
}

SnackBar customSnackBar(String message, int isError) {
  return SnackBar(
    duration: const Duration(seconds: 3),
    dismissDirection: DismissDirection.up,
    elevation: 14,
    behavior: SnackBarBehavior.floating,
    backgroundColor: AppColors.transparent,
    padding: EdgeInsets.zero,
    content: Container(
      decoration: BoxDecoration(
          color: isError == 0 ? AppColors.greenPrimary : AppColors.redPrimary,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: AppColors.transparent,
              spreadRadius: 2,
              blurRadius: 4,
              offset: Offset(-4, 4),
            ),
          ]),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: message.tr.toText(
            textAlign: TextAlign.center,
            overflow: TextOverflow.clip,
            fontSize: 14,
            color: AppColors.whitePrimary,
            fontWeight: w400,
          ),
        ),
      ),
    ),
  );
}

showExitToast(String message) {
  ScaffoldMessenger.of(navigatorKey.currentContext!)
      .showSnackBar(customExitSnackBar(message));
}

SnackBar customExitSnackBar(String message) {
  return SnackBar(
    duration: const Duration(seconds: 2),
    dismissDirection: DismissDirection.horizontal,
    elevation: AppColors.isDarkMode() ? 14 : 0,
    behavior: SnackBarBehavior.floating,
    backgroundColor: AppColors.transparent,
    // padding: EdgeInsets.zero,
    padding: EdgeInsets.only(
      bottom: screenHeight *
          (Get.currentRoute == RouterHelper.myProfileScreen
              ? 0.4
              : Get.currentRoute == RouterHelper.myWalletScreen
                  ? 0.36
                  : 0.5),
    ),
    content: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          decoration: BoxDecoration(
              color: (AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : AppColors.greyPrimary),
              borderRadius: BorderRadius.circular(33),
              boxShadow: [
                BoxShadow(
                  color: AppColors.transparent,
                  spreadRadius: 2,
                  blurRadius: 4,
                  offset: Offset(-4, 4),
                ),
              ]),
          child: message.toText(
            textAlign: TextAlign.center,
            overflow: TextOverflow.clip,
            fontSize: 14,
            color: AppColors.black,
            fontWeight: w400,
          ),
        ),
      ],
    ).center,
  );
}

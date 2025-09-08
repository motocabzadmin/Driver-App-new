import 'package:driver/controllers/home_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RideRequestTopBar extends StatelessWidget {
  const RideRequestTopBar(
      {super.key,
      required this.isOnline,
      required this.onOnlineTap,
      required this.onOfflineTap,
      required this.onDrawerTap,
      required this.onVolumeTap,
      required this.controller});
  final bool isOnline;
  final VoidCallback onOnlineTap;
  final VoidCallback onOfflineTap;
  final VoidCallback onDrawerTap;
  final VoidCallback onVolumeTap;
  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        svgAssetImage(
          Images.iconDrawer,
          height: 36.h,
          width: 36.h,
        ).onPress(onDrawerTap),
        Container(
          height: 36.h,
          width: 200.w,
          decoration: BoxDecoration(
              color: AppColors.isDarkMode()
                  ? AppColors.darkTertiary
                  : AppColors.greySecondary,
              borderRadius: BorderRadius.circular(30.h),
              boxShadow: [
                BoxShadow(
                  color: (AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.darkPrimary)
                      .withValues(alpha: 0.25),
                  spreadRadius: -0.8,
                  blurRadius: 4,
                  offset: Offset(-0.8, 0.8),
                ),
              ]),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 36.h,
                width: 100.w,
                alignment: Alignment.center,
                padding: Constants.currentLangCode == "en"
                    ? EdgeInsets.zero
                    : EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                  color:
                      isOnline ? AppColors.greenPrimary : AppColors.transparent,
                  borderRadius: BorderRadius.circular(30.h),
                ),
                child: FittedBox(
                  child: Text(
                    Constants.onlineText.tr,
                    style: TextStyle(
                      fontSize: 18.fsp(),
                      fontWeight: isOnline ? w700 : w400,
                      color: isOnline
                          ? AppColors.whitePrimary
                          : (AppColors.isDarkMode()
                                  ? AppColors.whitePrimary
                                  : AppColors.darkPrimary)
                              .withValues(alpha: 0.5),
                    ),
                  ),
                ),
              ).onPress(onOnlineTap),
              Container(
                height: 36.h,
                width: 100.w,
                alignment: Alignment.center,
                padding: Constants.currentLangCode == "en"
                    ? EdgeInsets.zero
                    : EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                  color: isOnline
                      ? AppColors.transparent
                      : AppColors.greyQuaternary,
                  borderRadius: BorderRadius.circular(30.h),
                ),
                child: FittedBox(
                  child: Text(
                    Constants.offlineText.tr,
                    style: TextStyle(
                      fontSize: 18.fsp(),
                      fontWeight: isOnline ? w400 : w700,
                      color: isOnline
                          ? (AppColors.isDarkMode()
                                  ? AppColors.whitePrimary
                                  : AppColors.darkPrimary)
                              .withValues(alpha: 0.5)
                          : (AppColors.isDarkMode()
                              ? AppColors.whitePrimary
                              : AppColors.darkPrimary),
                    ),
                  ),
                ),
              ).onPress(onOfflineTap),
            ],
          ),
        ),
        svgAssetImage(
          Constants.isVolumeOn ? Images.iconVolumeOn : Images.iconVolumeOff,
          height: 24.h,
          width: 24.h,
        ).onPress(onVolumeTap),
      ],
    ).paddingOnly(left: 16.w, right: 16.w, top: 35.h);
  }
}

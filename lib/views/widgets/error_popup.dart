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

showErrorPopup({required String description, VoidCallback? onTap}) {
  return showDialog(
    context: navigatorKey.currentContext!,
    barrierDismissible: false,
    barrierColor: (AppColors.isDarkMode()
            ? AppColors.whitePrimary
            : AppColors.darkPrimary)
        .withValues(alpha: 0.1),
    builder: (context) {
      return AlertDialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
        clipBehavior: Clip.antiAlias,
        alignment: Alignment.center,
        shadowColor: (AppColors.isDarkMode()
                ? AppColors.whitePrimary
                : AppColors.darkPrimary)
            .withValues(alpha: 0.1),
        backgroundColor: AppColors.isDarkMode()
            ? AppColors.darkPrimary
            : AppColors.whitePrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        content: Wrap(
          children: [
            CrossButton(),
            Container(
              height: 100.h,
              width: 100.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.isDarkMode()
                    ? AppColors.darkQuaternary
                    : AppColors.black.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: svgAssetImage(Images.iconError),
            ).center.paddingOnly(bottom: 16.h),
            Constants.errorText.tr
                .toText(
                  fontSize: 18,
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
            onTap == null
                ? const SizedBox()
                : PrimaryButton(
                    buttonName: Constants.tryAgain.tr.toUpperCase(),
                    onPressed: onTap,
                  ),
          ],
        ),
      );
    },
  );
}

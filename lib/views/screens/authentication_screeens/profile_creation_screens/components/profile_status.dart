import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileStatus extends StatelessWidget {
  const ProfileStatus({super.key, required this.step});
  final int step;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Step 1
        Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 5.h),
          decoration: BoxDecoration(
              color: AppColors.whitePrimary,
              border: Border.all(width: 3.w, color: AppColors.greenPrimary),
              shape: BoxShape.circle),
          child: "01".toText(
            fontSize: 12,
            fontWeight: w500,
            color: AppColors.isDarkMode()
                ? AppColors.black.withValues(alpha: 0.8)
                : AppColors.darkQuinary,
          ),
        ),
        // Step 2
        Expanded(
          child: Container(
            height: 4.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: step == 1
                  ? (AppColors.isDarkMode()
                      ? AppColors.darkQuaternary
                      : AppColors.greenPrimary.withValues(alpha: 0.25))
                  : AppColors.greenPrimary,
            ),
          ),
        ),
        Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 5.h),
          decoration: BoxDecoration(
              color: AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : (step == 1
                      ? AppColors.greySecondary
                      : AppColors.whitePrimary),
              border: Border.all(
                width: 3.w,
                color: step == 1
                    ? AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.greySecondary
                    : AppColors.greenPrimary,
              ),
              shape: BoxShape.circle),
          child: "02".toText(
            fontSize: 12,
            fontWeight: w500,
            color: step == 1
                ? AppColors.darkQuaternary
                : (AppColors.isDarkMode()
                    ? AppColors.black.withValues(alpha: 0.8)
                    : AppColors.darkQuinary),
          ),
        ),
        // Step 3

        Expanded(
          child: Container(
            height: 4.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: step == 3 || step == 4
                  ? AppColors.greenPrimary
                  : (AppColors.isDarkMode()
                      ? AppColors.darkQuaternary
                      : AppColors.greenPrimary.withValues(alpha: 0.25)),
            ),
          ),
        ),
        Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 5.h),
          decoration: BoxDecoration(
              color: AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : (step == 3 || step == 4
                      ? AppColors.whitePrimary
                      : AppColors.greySecondary),
              border: Border.all(
                width: 3.w,
                color: step == 3 || step == 4
                    ? AppColors.greenPrimary
                    : AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.greySecondary,
              ),
              shape: BoxShape.circle),
          child: "03".toText(
            fontSize: 12,
            fontWeight: w500,
            color: step == 3 || step == 4
                ? (AppColors.isDarkMode()
                    ? AppColors.black.withValues(alpha: 0.8)
                    : AppColors.darkQuinary)
                : AppColors.darkQuaternary,
          ),
        ),
        // Step 4
        Expanded(
          child: Container(
            height: 4.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: step == 4
                  ? AppColors.greenPrimary
                  : (AppColors.isDarkMode()
                      ? AppColors.darkQuaternary
                      : AppColors.greenPrimary.withValues(alpha: 0.25)),
            ),
          ),
        ),
        Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 5.h),
          decoration: BoxDecoration(
              color: AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : (step == 4
                      ? AppColors.whitePrimary
                      : AppColors.greySecondary),
              border: Border.all(
                width: 3.w,
                color: step == 4
                    ? AppColors.greenPrimary
                    : AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.greySecondary,
              ),
              shape: BoxShape.circle),
          child: "04".toText(
            fontSize: 12,
            fontWeight: w500,
            color: step == 4
                ? (AppColors.isDarkMode()
                    ? AppColors.black.withValues(alpha: 0.8)
                    : AppColors.darkQuinary)
                : AppColors.darkQuaternary,
          ),
        ),
      ],
    ).paddingSymmetric(horizontal: 16.w);
  }
}

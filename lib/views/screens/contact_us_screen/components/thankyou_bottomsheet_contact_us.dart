import 'package:driver/controllers/contact_us_controller.dart';
import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

thankYouBottomSheetContactUs(String title, String description) {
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
      return GetBuilder<ContactUsController>(
        init: ContactUsController(),
        builder: (controller) {
          return Stack(
            alignment: Alignment.topCenter,
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                height: Get.height * 0.3,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    60.height,
                    title.tr.toText(
                        color: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.darkPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w700),
                    12.height,
                    description.tr.toText(
                        color: AppColors.isDarkMode()
                            ? AppColors.darkQuinary
                            : AppColors.black.withValues(alpha: 0.5),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        maxLine: 5,
                        textAlign: TextAlign.center),
                    const Spacer(),
                    PrimaryButton(
                        buttonName: Constants.okText,
                        radius: 40.h,
                        onPressed: () {
                          Get.back();
                          Get.back();
                        }),
                    20.height,
                  ],
                ).paddingSymmetric(horizontal: 12.w),
              ),
              Positioned(
                top: -50.h,
                child: Container(
                  height: 100.w,
                  width: 100.w,
                  decoration: BoxDecoration(
                      color: AppColors.greenPrimary,
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: AppColors.isDarkMode()
                              ? AppColors.darkPrimary
                              : AppColors.whitePrimary,
                          width: 2)),
                  child: Icon(
                    Icons.done,
                    size: 42.w,
                    color: AppColors.whitePrimary,
                  ).center,
                ),
              ),
            ],
          );
        },
      );
    },
  );
}

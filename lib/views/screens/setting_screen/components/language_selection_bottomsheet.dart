import 'dart:io';

import 'package:driver/controllers/setting_controller.dart';
import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

languageSelectionBottomSheet() {
  showModalBottomSheet(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(33),
        topRight: Radius.circular(33),
      ),
    ),
    isDismissible: false,
    isScrollControlled: true,
    backgroundColor:
        AppColors.isDarkMode() ? AppColors.darkPrimary : AppColors.whitePrimary,
    context: navigatorKey.currentContext!,
    useSafeArea: true,
    builder: (BuildContext context) {
      return GetBuilder<SettingController>(
        builder: (controller) {
          return SizedBox(
            width: screenWidth,
            child: PopScope(
              canPop: false,
              child: Wrap(
                alignment: WrapAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Constants.changeLanguage.tr.toText(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.black,
                      ),
                      CrossButton(onTap: () {
                        controller.getCurrentLanguage();
                        Get.back();
                      }),
                    ],
                  ).paddingSymmetric(vertical: 24.h),
                  SizedBox(
                    height: 80.h,
                    child: ListView.separated(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: controller.languageList.length,
                      separatorBuilder: (context, index) => 20.height,
                      itemBuilder: (BuildContext context, int index) {
                        final item = controller.languageList[index];
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            (item.name?.tr ?? "").tr.toText(
                                  fontSize: 16,
                                  fontWeight: w400,
                                  color: AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                      : AppColors.black,
                                ),
                            Container(
                              height: 16.h,
                              width: 16.h,
                              padding: EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                border:
                                    Border.all(color: AppColors.greenPrimary),
                                shape: BoxShape.circle,
                              ),
                              child: item.enable == true
                                  ? Container(
                                      decoration: BoxDecoration(
                                          color: AppColors.greenPrimary,
                                          shape: BoxShape.circle),
                                    )
                                  : SizedBox(),
                            ),
                          ],
                        ).onPress(
                          () => controller.setLanguage(item),
                        );
                      },
                    ),
                  ).paddingOnly(bottom: 20.h),
                  PrimaryButton(
                    buttonName: Constants.changeText,
                    onPressed: () => controller.setSelectedLanguage(),
                  ).paddingOnly(bottom: Platform.isIOS? 50.h: 20.h),
                ],
              ).paddingSymmetric(horizontal: 16.w),
            ),
          ).paddingOnly(bottom: MediaQuery.of(context).viewInsets.bottom);
        },
      );
    },
  );
}

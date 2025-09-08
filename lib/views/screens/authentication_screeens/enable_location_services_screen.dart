import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class EnableLocationServicesScreen extends StatelessWidget {
  const EnableLocationServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthenticationController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<AuthenticationController>(
        builder: (_) {
          return SafeArea(
            top: false,
            child: Scaffold(
              backgroundColor: AppColors.darkPrimary,
              body: Column(
                children: [
                  Image.asset(Images.locationImage,
                      width: screenWidth, height: 360.h),
                  Column(
                    children: [
                      54.height,
                      Constants.enableLocationAccess.tr.toText(
                        fontSize: 24,
                        fontWeight: w700,
                        color: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.darkPrimary,
                      ),
                      12.height,
                      Constants
                          .enableLocationToGetAccurateRoutesAndRealTimeUpdatesForASmoothDrivingExperience
                          .tr
                          .toText(
                        fontSize: 16,
                        fontWeight: w400,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.visible,
                        color: (AppColors.isDarkMode()
                                ? AppColors.whitePrimary
                                : AppColors.darkPrimary)
                            .withValues(alpha: 0.5),
                      ),
                      64.height,
                      PrimaryButton(
                        buttonName: Constants.enableLocation.tr.toUpperCase(),
                        onPressed: () => controller.enablePermissions(),
                      ),
                      16.height,
                      Constants.skipText.tr
                          .toUpperCase()
                          .toText(
                            fontSize: 16,
                            fontWeight: w700,
                            color: AppColors.isDarkMode()
                                ? AppColors.whitePrimary
                                : AppColors.darkPrimary,
                          )
                          .onPress(() => controller.gotoAfterLocation()),
                    ],
                  ).paddingSymmetric(horizontal: 16.w),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

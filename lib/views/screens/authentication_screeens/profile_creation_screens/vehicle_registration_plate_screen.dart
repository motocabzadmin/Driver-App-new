import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/views/widgets/bottom_button.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class VehicleRegistrationPlateScreen extends StatelessWidget {
  const VehicleRegistrationPlateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthenticationController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<AuthenticationController>(
        builder: (_) {
          return SafeArea(
            top: false,
            child: PopScope(
              onPopInvokedWithResult: (didPop, result) =>
                  controller.registrationPlateNumberController.clear(),
              child: Form(
                key: controller.registrationPlateNumberFormKey,
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      child: Container(
                        height: screenHeight * 0.35,
                        width: screenWidth,
                        decoration:
                            BoxDecoration(color: AppColors.greenPrimary),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      child: Container(
                        height: screenHeight * 0.6,
                        width: screenWidth,
                        decoration: BoxDecoration(
                            color: AppColors.isDarkMode()
                                ? AppColors.darkPrimary
                                : AppColors.whitePrimary),
                      ),
                    ),
                    Scaffold(
                      appBar: DrawerAppBar(
                        title: Constants.registrationPlate,
                        isBack: true,
                        isProfileShown: false,
                      ),
                      backgroundColor: AppColors.transparent,
                      body: Container(
                        decoration: BoxDecoration(
                          color: AppColors.isDarkMode()
                              ? AppColors.darkPrimary
                              : AppColors.whitePrimary,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(33),
                            topRight: Radius.circular(33),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            20.height,
                            CustomTextField(
                              hintText: Constants.enterPlateNumber.tr,
                              fillColor: AppColors.isDarkMode()
                                  ? AppColors.darkTertiary
                                  : AppColors.whitePrimary,
                              controller:
                                  controller.registrationPlateNumberController,
                              textInputType: TextInputType.name,
                              textInputAction: TextInputAction.done,
                              validator: (value) {
                                return Validation.registrationPlateValidation(
                                    value);
                              },
                            ),
                          ],
                        ).paddingSymmetric(horizontal: 16.w),
                      ),
                      bottomNavigationBar: BottomButton(
                        title: Constants.doneText,
                        borderColor: AppColors.greenPrimary,
                        buttonColor: AppColors.greenPrimary,
                        onTap: () async {
                          // Next button
                          if (controller
                              .registrationPlateNumberFormKey.currentState!
                              .validate()) {
                            await controller.updateRegistrationNumber();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

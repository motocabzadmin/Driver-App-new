import 'dart:io';

import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/helper/image_picker.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/bottom_button.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/document_display.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/profile_status.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/green_top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class LicenseVerificationScreen extends StatelessWidget {
  const LicenseVerificationScreen({super.key});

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
              canPop: true,
              onPopInvokedWithResult: (didPop, result) {
                debugPrint(
                    "Previous Route====================> ${Get.previousRoute}");
                debugPrint("On Did Pop====================> $didPop");
                debugPrint("On Did Pop Result====================> $result");
                if (didPop) {
                  // if (Get.previousRoute == RouterHelper.signUpScreen) {
                  controller.clearControllerValues();
                  // }
                }
              },
              child: Scaffold(
                backgroundColor: AppColors.isDarkMode()
                    ? AppColors.black
                    : AppColors.whitePrimary,
                body: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GreenTopBar(isBack: false, topBarWidgetsinColumn: [
                        Constants.driversLicenseVerification.tr.toText(
                          fontSize: 24,
                          fontWeight: w700,
                          color: AppColors.whitePrimary,
                        ),
                        8.height,
                        Constants.uploadYourDriverLicenseoForVerification.tr
                            .toText(
                          fontSize: 18,
                          fontWeight: w400,
                          color: AppColors.whitePrimary,
                        ),
                      ]),
                      ProfileStatus(step: 2),
                      32.height,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DocumentDisplay(
                            name:
                                "${Constants.licenseText.tr} (${Constants.frontSide.tr})",
                            documentImage: controller.myDriverDocumentModel
                                        .driverLicense!.frontSide !=
                                    null
                                ? Container(
                                    height: 170.h,
                                    width: 280.w,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      image: DecorationImage(
                                          image: NetworkImage(
                                            controller.myDriverDocumentModel
                                                .driverLicense!.frontSide!,
                                          ),
                                          fit: BoxFit.cover),
                                    ),
                                  )
                                : controller.licenseFrontSideImage == null
                                    ? svgAssetImage(
                                        AppColors.isDarkMode()
                                            ? Images.iconLicense
                                            : Images.iconLicenseLight,
                                        height: 170.h,
                                        width: 280.w,
                                      )
                                    : Container(
                                        height: 170.h,
                                        width: 280.w,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          image: DecorationImage(
                                              image: FileImage(
                                                controller
                                                    .licenseFrontSideImage!,
                                              ),
                                              fit: BoxFit.cover),
                                        ),
                                      ),
                            onPressed: () =>
                                // Add Photo
                                PickImage.showPicker((image) async {
                              if (image != null) {
                                // Crop Edit Image
                                File? newImage =
                                    await PickImage.cropImage(image);
                                controller.setLicenseFrontSideImage(newImage);
                              }
                            }),
                          ),
                          DocumentDisplay(
                            name:
                                "${Constants.licenseText.tr} (${Constants.backSide.tr})",
                            documentImage: controller.myDriverDocumentModel
                                        .driverLicense!.backSide !=
                                    null
                                ? Container(
                                    height: 170.h,
                                    width: 280.w,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      image: DecorationImage(
                                          image: NetworkImage(
                                            controller.myDriverDocumentModel
                                                .driverLicense!.backSide!,
                                          ),
                                          fit: BoxFit.cover),
                                    ),
                                  )
                                : controller.licenseBackSideImage == null
                                    ? svgAssetImage(
                                        AppColors.isDarkMode()
                                            ? Images.iconLicense
                                            : Images.iconLicenseLight,
                                        height: 170.h,
                                        width: 280.w,
                                      )
                                    : Container(
                                        height: 170.h,
                                        width: 280.w,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          image: DecorationImage(
                                              image: FileImage(
                                                controller
                                                    .licenseBackSideImage!,
                                              ),
                                              fit: BoxFit.cover),
                                        ),
                                      ),
                            onPressed: () =>
                                // Add Photo
                                PickImage.showPicker((image) async {
                              if (image != null) {
                                // Crop Edit Image
                                File? newImage =
                                    await PickImage.cropImage(image);
                                controller.setLicenseBackSideImage(newImage);
                              }
                            }),
                          ),
                        ],
                      ).paddingSymmetric(horizontal: 16.w),
                    ],
                  ),
                ),
                bottomNavigationBar: BottomButton(
                  title: Constants.nextText,
                  isBackgroundBlack: true,
                  borderColor: AppColors.greenPrimary,
                  buttonColor: AppColors.greenPrimary,
                  onTap: () => controller.uploadDriverLicense(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

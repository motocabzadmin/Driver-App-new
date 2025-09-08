import 'dart:io';

import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/helper/image_picker.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/bottom_button.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/document_display.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class VehicleBusinessLicense extends StatelessWidget {
  const VehicleBusinessLicense({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthenticationController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<AuthenticationController>(
        builder: (_) {
          return SafeArea(
            top: false,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  child: Container(
                    height: screenHeight * 0.35,
                    width: screenWidth,
                    decoration: BoxDecoration(color: AppColors.greenPrimary),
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
                    title: Constants.businessLicense,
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
                        // License Front Side
                        DocumentDisplay(
                          name:
                              "${Constants.licenseText.tr} (${Constants.frontSide.tr})",
                          documentImage:
                              controller.businessLicenseFrontSideImage == null
                                  ? controller.myDriverDocumentModel
                                              .businessLicense!.frontSide ==
                                          null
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
                                                image: NetworkImage(
                                                  controller
                                                      .myDriverDocumentModel
                                                      .businessLicense!
                                                      .frontSide!,
                                                ),
                                                fit: BoxFit.cover),
                                          ),
                                        )
                                  : Container(
                                      height: 170.h,
                                      width: 280.w,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        image: DecorationImage(
                                            image: FileImage(
                                              controller
                                                  .businessLicenseFrontSideImage!,
                                            ),
                                            fit: BoxFit.cover),
                                      ),
                                    ),
                          onPressed: () {
                            // Add Photo
                            PickImage.showPicker((image) async {
                              if (image != null) {
                                // Crop Edit Image
                                File? newImage =
                                    await PickImage.cropImage(image);
                                controller
                                    .setBusinessLicenseFrontSideImage(newImage);
                              }
                            });
                          },
                        ),
                        // License Back Side
                        DocumentDisplay(
                          name:
                              "${Constants.licenseText.tr} (${Constants.backSide.tr})",
                          documentImage:
                              controller.businessLicenseBackSideImage == null
                                  ? controller.myDriverDocumentModel
                                              .businessLicense!.backSide ==
                                          null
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
                                                image: NetworkImage(
                                                  controller
                                                      .myDriverDocumentModel
                                                      .businessLicense!
                                                      .backSide!,
                                                ),
                                                fit: BoxFit.cover),
                                          ),
                                        )
                                  : Container(
                                      height: 170.h,
                                      width: 280.w,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        image: DecorationImage(
                                            image: FileImage(
                                              controller
                                                  .businessLicenseBackSideImage!,
                                            ),
                                            fit: BoxFit.cover),
                                      ),
                                    ),
                          onPressed: () {
                            // Add Photo
                            PickImage.showPicker((image) async {
                              if (image != null) {
                                // Crop Edit Image
                                File? newImage =
                                    await PickImage.cropImage(image);
                                controller
                                    .setBusinessLicenseBackSideImage(newImage);
                              }
                            });
                          },
                        ),
                      ],
                    ).paddingSymmetric(horizontal: 16.w),
                  ),
                  bottomNavigationBar: BottomButton(
                    title: Constants.doneText,
                    borderColor: AppColors.greenPrimary,
                    buttonColor: AppColors.greenPrimary,
                    onTap: () => controller.uploadBusinessLicense(),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

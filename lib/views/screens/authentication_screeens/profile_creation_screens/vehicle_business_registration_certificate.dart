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

class VehicleBusinessRegistrationCertificate extends StatelessWidget {
  const VehicleBusinessRegistrationCertificate({super.key});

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
                    title: Constants.businessRegistrationCertificate,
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
                        DocumentDisplay(
                          name: Constants.uploadInsuranceDocument.tr,
                          documentImage: controller
                                      .businessRegistrationCertificateImage ==
                                  null
                              ? controller
                                          .myDriverDocumentModel
                                          .businessRegistrationCertificate!
                                          .image ==
                                      null
                                  ? svgAssetImage(
                                      AppColors.isDarkMode()
                                          ? Images.iconDocumentation
                                          : Images.iconDocumentationLight,
                                      height: 524.h,
                                      width: 282.w)
                                  : Container(
                                      height: 524.h,
                                      width: 282.w,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        image: DecorationImage(
                                            image: NetworkImage(
                                              controller
                                                  .myDriverDocumentModel
                                                  .businessRegistrationCertificate!
                                                  .image!,
                                            ),
                                            fit: BoxFit.cover),
                                      ),
                                    )
                              : Container(
                                  height: 524.h,
                                  width: 282.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    image: DecorationImage(
                                        image: FileImage(
                                          controller
                                              .businessRegistrationCertificateImage!,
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
                                    .setBusinessRegistrationCertificateImage(
                                        newImage);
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
                    onTap: () =>
                        controller.uploadBusinessRegistrationCertificate(),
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

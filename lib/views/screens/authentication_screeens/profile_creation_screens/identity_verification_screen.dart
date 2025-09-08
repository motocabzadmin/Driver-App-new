import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/helper/image_picker.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/identity_verification_description_widget.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/profile_status.dart';
import 'package:driver/views/widgets/error_popup.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/green_top_bar.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class IdentityVerificationScreen extends StatelessWidget {
  const IdentityVerificationScreen({super.key});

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
              backgroundColor: AppColors.isDarkMode()
                  ? AppColors.black
                  : AppColors.whitePrimary,
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GreenTopBar(topBarWidgetsinColumn: [
                      Constants.identityVerification.tr.toText(
                        fontSize: 24,
                        fontWeight: w700,
                        color: AppColors.whitePrimary,
                      ),
                      8.height,
                      Constants.uploadYourPhotoForIdentityVerification.tr
                          .toText(
                        fontSize: 18,
                        fontWeight: w400,
                        color: AppColors.whitePrimary,
                      ),
                    ]),
                    ProfileStatus(step: 1),
                    32.height,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            controller.userModel.profilePic == null ||
                                    controller.userModel.profilePic == ""
                                ? svgAssetImage(
                                    AppColors.isDarkMode()
                                        ? Images.iconBlankProfile
                                        : Images.iconBlankProfileLight,
                                    height: 155.h,
                                    width: 155.h,
                                  )
                                : Container(
                                    height: 155.h,
                                    width: 155.h,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      image: DecorationImage(
                                          image: NetworkImage(
                                            controller.userModel.profilePic!,
                                          ),
                                          fit: BoxFit.cover),
                                    ),
                                  ),
                            svgAssetImage(
                              Images.iconProfilePicDotted,
                              height: 155.h,
                              width: 155.h,
                            ),
                          ],
                        )
                            .onPress(() => PickImage.showPicker(
                                (image) => controller.setProfileImage(image)))
                            .center,
                        32.height,
                        IdentityVerificationDescriptionWidget(
                            text: Constants
                                .identityVerificationDescriptiionLine1),
                        IdentityVerificationDescriptionWidget(
                            text: Constants
                                .identityVerificationDescriptiionLine2),
                        IdentityVerificationDescriptionWidget(
                            text: Constants
                                .identityVerificationDescriptiionLine3),
                        IdentityVerificationDescriptionWidget(
                            text: Constants
                                .identityVerificationDescriptiionLine4),
                      ],
                    ).paddingSymmetric(horizontal: 16.w),
                  ],
                ),
              ),
              bottomNavigationBar: InnerShadowButton(
                buttonName: Constants.doneText,
                isShadow: controller.userModel.profilePic == null ||
                        controller.userModel.profilePic == ""
                    ? true
                    : false,
                buttonColor: controller.userModel.profilePic == null ||
                        controller.userModel.profilePic == ""
                    ? null
                    : AppColors.greenPrimary,
                borderColor: controller.userModel.profilePic == null ||
                        controller.userModel.profilePic == ""
                    ? null
                    : AppColors.greenPrimary,
                onPressed: () {
                  // Done button
                  if (controller.userModel.profilePic == null ||
                      controller.userModel.profilePic == "") {
                    showErrorPopup(
                        description: Constants.pleaseUploadProfilePicture.tr);
                  } else {
                    Get.back();
                  }
                },
              ).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
            ),
          );
        },
      ),
    );
  }
}

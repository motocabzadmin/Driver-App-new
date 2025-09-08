import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/profile_status.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/green_top_bar.dart';
import 'package:driver/views/widgets/phone_textfield.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CreateProfileScreen extends StatelessWidget {
  const CreateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthenticationController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<AuthenticationController>(
        builder: (_) {
          return SafeArea(
            top: false,
            child: Form(
              key: controller.createProfileFormKey,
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
                        GreenTopBar(topBarWidgetsinColumn: [
                          Constants.profileInformation.tr
                              .toText(
                                fontSize: 24,
                                fontWeight: w700,
                                color: AppColors.whitePrimary,
                              )
                              .paddingOnly(top: 15.h),
                          8.height,
                          Constants.enterYourProfileInformationDetails.tr
                              .toText(
                            fontSize: 18,
                            fontWeight: w400,
                            color: AppColors.whitePrimary,
                          ),
                        ]),
                        ProfileStatus(step: 1),
                        32.height,
                        Column(
                          children: [
                            Column(
                              children: [
                                controller.userModel.profilePic != null
                                    ? ClipOval(
                                        child: Image.network(
                                          controller.userModel.profilePic!,
                                          height: 155.h,
                                          width: 155.h,
                                          fit: BoxFit.cover,
                                          loadingBuilder: (BuildContext context,
                                              Widget child,
                                              ImageChunkEvent?
                                                  loadingProgress) {
                                            if (loadingProgress == null) {
                                              return child;
                                            } else {
                                              return Container(
                                                height: 155.h,
                                                width: 155.h,
                                                alignment: Alignment.center,
                                                child:
                                                    CircularProgressIndicator(
                                                  value: loadingProgress
                                                              .expectedTotalBytes !=
                                                          null
                                                      ? loadingProgress
                                                              .cumulativeBytesLoaded /
                                                          loadingProgress
                                                              .expectedTotalBytes!
                                                      : null,
                                                ),
                                              );
                                            }
                                          },
                                        ),
                                      )
                                    : svgAssetImage(
                                        AppColors.isDarkMode()
                                            ? Images.iconBlankProfile
                                            : Images.iconBlankProfileLight,
                                        height: 155.h,
                                        width: 155.h,
                                      ),
                              ],
                            )
                                .onPress(() => Get.toNamed(
                                    RouterHelper.identityVerificationScreen))
                                .center,
                            24.height,
                            // First Name
                            CustomTextField(
                              hintText: "${Constants.firstName.tr} *",
                              controller: controller.firstNameController,
                              textInputAction: TextInputAction.next,
                              textInputType: TextInputType.name,
                              validator: (value) {
                                return Validation.firstNameValidation(value);
                              },
                            ),
                            16.height,
                            // Last Name
                            CustomTextField(
                              hintText: "${Constants.lastName.tr} *",
                              controller: controller.lastNameController,
                              textInputAction: TextInputAction.next,
                              textInputType: TextInputType.name,
                              validator: (value) {
                                return Validation.lastNameValidation(value);
                              },
                            ),
                            16.height,
                            // Phone Number
                            PhoneTextField(
                              controller: controller.phoneNumberController,
                              initialSelection: controller.countryCode,
                              phonenumberCount:
                                  LengthLimitingTextInputFormatter(
                                      controller.getPhoneNumberCount(
                                          controller.countryCode)),
                              countryList: controller.customCountryList,
                              isReadOnly: controller.isPhoneNumberReadOnly(),
                              suffixIcon: !controller.isPhoneNumberReadOnly()
                                  ? null
                                  : svgAssetImage(Images.iconLock,
                                          color: AppColors.isDarkMode()
                                              ? AppColors.darkQuinary
                                              : AppColors.greyQuaternary)
                                      .paddingSymmetric(
                                          vertical: 13.h, horizontal: 13.w),
                              onChanged: (value) {
                                controller
                                    .setCountryCode(value.dialCode.toString());
                              },
                              validator: (value) {
                                return Validation.phoneValidation(
                                    value, controller.countryCode);
                              },
                            ),
                            16.height,
                            // Email
                            CustomTextField(
                              hintText: "${Constants.emailAddress.tr} *",
                              controller: controller.emailController,
                              textInputAction: TextInputAction.next,
                              textInputType: TextInputType.emailAddress,
                              isReadOnly: controller.isEmailFieldReadOnly(),
                              validator: (value) {
                                return Validation.emailValidation(value);
                              },
                            ),
                            16.height,
                            // Email
                            CustomTextField(
                              hintText: Constants.referralCode.tr,
                              controller: controller.referralCodeController,
                              textInputAction: TextInputAction.done,
                              validator: (value) {
                                return Validation.referralValidation(value);
                              },
                            ),
                          ],
                        ).paddingSymmetric(horizontal: 16.w, vertical: 10.h),
                      ],
                    ),
                  ),
                  bottomNavigationBar: InnerShadowButton(
                      buttonName: Constants.nextText,
                      borderColor: AppColors.greenPrimary,
                      buttonColor: AppColors.greenPrimary,
                      onPressed: () {
                        // Next Button
                        if (controller.userModel.profilePic != null) {
                          if (controller.createProfileFormKey.currentState!
                              .validate()) {
                            debugPrint(
                                "Create Profile Form Validate====================================");
                            if (!controller.isPhoneNumberReadOnly()) {
                              // Verify Phone Number
                              controller.fromGoogleSignIn = true;
                              controller.sendCode(checkRefer: true);
                            } else {
                              controller.setDriverDataOnFirebase();
                            }
                          }
                        } else {
                          showToast(Constants.pleaseUploadProfilePicture.tr);
                        }
                      }).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

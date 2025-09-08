import 'dart:io';

import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/custom_divider.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/phone_textfield.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:driver/views/widgets/round_top_container.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthenticationController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.signupStatusBar(),
      child: GetBuilder<AuthenticationController>(
        builder: (_) {
          return Scaffold(
            backgroundColor:
                AppColors.isDarkMode()
                    ? AppColors.black
                    : AppColors.whitePrimary,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: screenWidth,
                    height: 410.h,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(Images.joinByPhoneImage),
                        filterQuality: FilterQuality.high,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                    child: RoundTopContainer().bottomCenter,
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      Constants.joinByPhone.tr
                          .toText(
                            color:
                                AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.darkPrimary,
                            fontWeight: w600,
                            fontSize: 22,
                          )
                          .center,
                      15.height,
                      Constants.wellTextYouACodeToVerifyYourPhone.tr
                          .toText(
                            fontWeight: w500,
                            fontSize: 14,
                            color: (AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.darkPrimary)
                                .withValues(alpha: 0.7),
                          )
                          .center,
                      37.height,
                      Form(
                        key: controller.loginFormKey,
                        child: PhoneTextField(
                          controller: controller.phoneNumberController,
                          initialSelection: controller.countryCode,
                          phonenumberCount: LengthLimitingTextInputFormatter(
                            controller.getPhoneNumberCount(
                              controller.countryCode,
                            ),
                          ),
                          countryList: controller.customCountryList,
                          onChanged:
                              (value) => controller.setCountryCode(
                                value.dialCode.toString(),
                              ),
                          validator:
                              (value) => Validation.phoneValidation(
                                value,
                                controller.countryCode,
                              ),
                        ),
                      ),
                      20.height,
                      // Next Button
                      PrimaryButton(
                        buttonName: Constants.nextText,
                        radius: 10,
                        onPressed: () async {
                          controller.fromGoogleSignIn = false;
                          // Next Button
                          if (controller.loginFormKey.currentState!
                              .validate()) {
                            await controller.sendCode();
                          }
                        },
                      ),
                      30.height,
                      SizedBox(
                        height: 40.h,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(child: CustomDivider()),
                            Constants.orText.tr
                                .toText(
                                  fontSize: 16,
                                  fontWeight: w400,
                                  color:
                                      AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.darkPrimary,
                                )
                                .paddingSymmetric(horizontal: 8.w),
                            Expanded(child: CustomDivider()),
                          ],
                        ),
                      ),
                      20.height,
                      // Social Signin Button
                      SocialSigninButton(
                        buttonName: Constants.loginWithGoogle,
                        svgIcon: svgAssetImage(
                          Images.iconGoogle,
                          width: 24.w,
                          height: 24.w,
                        ),
                        onPressed: () {
                          controller.fromGoogleSignIn = true;
                          // Login With google
                          controller.signInWithGoogle();
                        },
                      ),
                      Platform.isIOS
                          ? PrimaryButtonWithIcon(
                            buttonName: Constants.signinWithApple,
                            radius: 10,
                            buttonColor:
                                AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.black,
                            buttonTextColor:
                                AppColors.isDarkMode()
                                    ? AppColors.black
                                    : AppColors.whitePrimary,
                            borderColor:
                                AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.black,
                            svgIcon: svgAssetImage(
                              Images.iconApple,
                              width: 24.w,
                              height: 24.w,
                              color:
                                  AppColors.isDarkMode()
                                      ? AppColors.black
                                      : AppColors.whitePrimary,
                            ),
                            onPressed: () {
                              controller.fromGoogleSignIn = true;
                              // Login With Apple
                              controller.signInWithApple();
                            },
                          ).paddingOnly(top: 10.h, bottom: 10.h)
                          : 40.height,
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          text: Constants.byTappingNextYouAgreeTo.tr,
                          style: TextStyle(
                            fontSize: 16.fsp(),
                            fontWeight: w400,
                            color: AppColors.greyQuaternary,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap =
                                        () => Get.toNamed(
                                          RouterHelper.privacyPolicyScreen,
                                        ),
                              text: Constants.termsAndConditions.tr,
                              style: TextStyle(
                                fontSize: 16.fsp(),
                                fontWeight: w400,
                                color: AppColors.greenPrimary,
                              ),
                            ),
                            TextSpan(
                              text: " ${Constants.andText.tr} ",
                              style: TextStyle(
                                fontSize: 16.fsp(),
                                fontWeight: w400,
                                color: AppColors.greyQuaternary,
                              ),
                            ),
                            TextSpan(
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap =
                                        () => Get.toNamed(
                                          RouterHelper.privacyPolicyScreen,
                                        ),
                              text: Constants.privacyPolicy.tr,
                              style: TextStyle(
                                fontSize: 16.fsp(),
                                fontWeight: w400,
                                color: AppColors.greenPrimary,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.greenPrimary,
                              ),
                            ),

                            // can add more TextSpans here...
                          ],
                        ),
                      ).paddingSymmetric(horizontal: 20.w, vertical: 10.h),
                    ],
                  ).paddingSymmetric(horizontal: 20.w),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

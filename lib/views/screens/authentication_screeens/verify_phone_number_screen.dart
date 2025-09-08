import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/authentication_screeens/components/otp_field.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class VerifyPhoneNumberScreen extends StatelessWidget {
  const VerifyPhoneNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthenticationController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: SafeArea(
        top: false,
        child: GetBuilder<AuthenticationController>(
          builder: (_) {
            return Form(
              key: controller.otpFormKey,
              child: PopScope(
                canPop: false,
                child: Scaffold(
                  appBar: BlankAppBar(),
                  backgroundColor: AppColors.isDarkMode()
                      ? AppColors.black
                      : AppColors.whitePrimary,
                  body: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        svgAssetImage(
                          Images.iconSecurity,
                          height: 148.h,
                          width: 148.h,
                        ).center.paddingSymmetric(vertical: 50.h),
                        Constants.verifyPhoneNumber.tr.toText(
                          fontSize: 24,
                          fontWeight: w700,
                          color: AppColors.isDarkMode()
                              ? AppColors.whitePrimary
                              : AppColors.darkPrimary,
                        ),
                        12.height,
                        Constants.weHaveJustSentAVerificationCodeTo.tr.toText(
                          fontSize: 16,
                          fontWeight: w400,
                          color: (AppColors.isDarkMode()
                                  ? AppColors.whitePrimary
                                  : AppColors.darkPrimary)
                              .withValues(alpha: 0.5),
                        ),
                        5.height,
                        "${controller.countryCode} ${controller.phoneNumberController.text}"
                            .toText(
                          fontSize: 16,
                          fontWeight: w400,
                          color: AppColors.greenPrimary,
                        ),
                        32.height,
                        OTPField(
                          pinController: controller.otpController,
                          validator: (value) {
                            return Validation.verificationCodeValidation(value);
                          },
                        ),
                        32.height,
                        controller.start == 0
                            ? Column(
                                children: [
                                  Constants.resendAgain.tr
                                      .toText(
                                        fontSize: 15,
                                        fontWeight: w700,
                                        color: AppColors.greenPrimary,
                                      )
                                      .onPress(() => controller.resendOTP())
                                      .center,
                                  10.height,
                                ],
                              )
                            : RichText(
                                text: TextSpan(
                                    text:
                                        "${Constants.resendAgain.tr} ${Constants.inText.tr} ",
                                    style: TextStyle(
                                      fontSize: 15.fsp(),
                                      fontWeight: w700,
                                      color: AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.darkPrimary,
                                    ),
                                    children: <TextSpan>[
                                      TextSpan(
                                        text:
                                            "${controller.start} ${Constants.secondsText.tr}",
                                        style: TextStyle(
                                          fontSize: 15.fsp(),
                                          fontWeight: w700,
                                          color: AppColors.greenPrimary,
                                        ),
                                      ),
                                    ]),
                              ).center,
                        12.height,
                        Constants.changeNumber.tr
                            .toText(
                          fontSize: 15,
                          fontWeight: w700,
                          color: AppColors.greenPrimary,
                        )
                            .onPress(() {
                          controller.resetFirstPhone();
                          Get.back();
                        }).center,
                      ],
                    ).paddingSymmetric(horizontal: 16.w, vertical: 10.h),
                  ),
                  bottomNavigationBar: Container(
                    color: AppColors.isDarkMode()
                        ? AppColors.black
                        : AppColors.whitePrimary,
                    child: PrimaryButton(
                      buttonName: Constants.verifyText,
                      onPressed: () {
                        // Verify Button
                        if (controller.otpFormKey.currentState!.validate()) {
                          controller.verifyOTP();
                        }
                      },
                    ).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubscriptionBotttomButton extends StatelessWidget {
  const SubscriptionBotttomButton(
      {super.key, required this.title, required this.onTap, this.buttonColor});
  final String title;
  final VoidCallback onTap;
  final Color? buttonColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
      color: AppColors.isDarkMode() ? AppColors.black : AppColors.whitePrimary,
      child: Wrap(
        children: <Widget>[
          PrimaryButton(
            buttonName: title,
            radius: 50,
            height: 44.h,
            borderColor: buttonColor,
            buttonColor: buttonColor,
            onPressed: onTap,
          ).paddingOnly(bottom: 18.h),
          RichText(
            text: TextSpan(
              text: "${Constants.bySubscribingYouAgreeToOur.tr} ",
              style: TextStyle(
                fontSize: 14.fsp(),
                fontWeight: w400,
                color: AppColors.greyQuinary,
              ),
              children: <TextSpan>[
                TextSpan(
                  text: Constants.termsAndConditions.tr,
                  style: TextStyle(
                    fontSize: 14.fsp(),
                    fontWeight: w400,
                    color: AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.darkQuaternary,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () =>
                        Get.toNamed(RouterHelper.termsAndConditionsScreen),
                ),
                TextSpan(
                  text: " ${Constants.andText.tr} ",
                  style: TextStyle(
                    fontSize: 14.fsp(),
                    fontWeight: w400,
                    color: AppColors.greyQuinary,
                  ),
                ),
                TextSpan(
                  text: Constants.privacyPolicy.tr,
                  style: TextStyle(
                    fontSize: 14.fsp(),
                    fontWeight: w400,
                    color: AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.darkQuaternary,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap =
                        () => Get.toNamed(RouterHelper.privacyPolicyScreen),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ).paddingSymmetric(horizontal: 70.w),
        ],
      ),
    );
  }
}

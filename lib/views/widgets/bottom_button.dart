import 'package:driver/themes/app_colors.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomButton extends StatelessWidget {
  const BottomButton(
      {super.key,
      required this.title,
      required this.onTap,
      this.isBackgroundBlack = false,
      this.buttonColor,
      this.buttonTextColor,
      this.borderColor,
      this.radius,
      this.isShadow = false});
  final String title;
  final VoidCallback onTap;
  final bool isBackgroundBlack;
  final Color? buttonColor;
  final Color? buttonTextColor;
  final Color? borderColor;
  final double? radius;
  final bool isShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.isDarkMode()
          ? (isBackgroundBlack ? AppColors.black : AppColors.darkPrimary)
          : AppColors.whitePrimary,
      child: InnerShadowButton(
        buttonName: title,
        borderColor: borderColor,
        buttonTextColor: buttonTextColor,
        buttonColor: buttonColor,
        isShadow: isShadow,
        radius: radius ?? 48,
        onPressed: onTap,
      ).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
    );
  }
}

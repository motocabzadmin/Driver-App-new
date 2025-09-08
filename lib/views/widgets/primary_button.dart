import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/border_extension.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonTextColor,
    this.buttonColor,
    this.borderColor,
    this.height,
    this.width,
    this.fontWeight,
    this.radius = 48,
    this.textSize = 16,
  });

  final String buttonName;
  final VoidCallback onPressed;
  final Color? buttonTextColor;
  final Color? buttonColor;
  final Color? borderColor;
  final double? height;
  final double? width;
  final FontWeight? fontWeight;
  final double radius;
  final int textSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 44.h,
      width: width ?? screenWidth,
      decoration: BoxDecoration(
        borderRadius: borderRadiusCircular(radius),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: AppColors.buttonLinearGradient,
          stops: [0.0, 0.35, 0.70, 1.0],
        ),
      ),
      child: buttonName.tr
          .toText(
            color: (buttonTextColor ?? AppColors.whitePrimary),
            fontSize: textSize.toDouble(),
            fontWeight: fontWeight ?? w400,
          )
          .center,
    ).onPress(onPressed);
  }
}

class FlexButton extends StatelessWidget {
  const FlexButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonTextColor,
    this.buttonColor,
    this.borderColor,
    this.height,
    this.width,
    this.fontWeight,
    this.radius = 48,
    this.textSize = 16,
  });

  final String buttonName;
  final VoidCallback onPressed;
  final Color? buttonTextColor;
  final Color? buttonColor;
  final Color? borderColor;
  final double? height;
  final double? width;
  final FontWeight? fontWeight;
  final double radius;
  final int textSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 44.h,
      width: width ?? screenWidth,
      decoration: BoxDecoration(
        borderRadius: borderRadiusCircular(radius),
        border: Border.all(color: borderColor ?? AppColors.greenPrimary),
        color: (buttonColor ??
            AppColors.flexButtonBackgroundColor
                .withValues(alpha: AppColors.isDarkMode() ? 0.15 : 1)),
      ),
      child: buttonName.tr
          .toText(
            color: (buttonTextColor ?? AppColors.greenPrimary),
            fontSize: textSize.toDouble(),
            fontWeight: fontWeight ?? w400,
          )
          .center,
    ).onPress(onPressed);
  }
}

class GreenPrimaryButton extends StatelessWidget {
  const GreenPrimaryButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonTextColor,
    this.buttonColor,
    this.borderColor,
    this.height,
    this.width,
    this.fontWeight,
    this.radius = 48,
    this.textSize = 16,
  });

  final String buttonName;
  final VoidCallback onPressed;
  final Color? buttonTextColor;
  final Color? buttonColor;
  final Color? borderColor;
  final double? height;
  final double? width;
  final FontWeight? fontWeight;
  final double radius;
  final int textSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 44.h,
      width: width ?? screenWidth,
      decoration: BoxDecoration(
        borderRadius: borderRadiusCircular(radius),
        border: Border.all(color: borderColor ?? AppColors.greenPrimary),
        color: buttonColor ?? AppColors.greenPrimary,
      ),
      child: buttonName.tr
          .toText(
            color: buttonTextColor ?? AppColors.whitePrimary,
            fontSize: textSize.toDouble(),
            fontWeight: fontWeight ?? w400,
          )
          .center,
    ).onPress(onPressed);
  }
}

class PrimaryButtonWithIcon extends StatelessWidget {
  const PrimaryButtonWithIcon({
    super.key,
    required this.buttonName,
    required this.svgIcon,
    required this.onPressed,
    this.buttonTextColor,
    this.buttonColor,
    this.borderColor,
    this.height,
    this.width,
    this.radius = 48,
    this.textSize = 16,
  });

  final String buttonName;
  final VoidCallback onPressed;
  final Color? buttonTextColor;
  final Color? buttonColor;
  final Color? borderColor;
  final double? height;
  final double? width;
  final double radius;
  final double textSize;
  final Widget svgIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 44.h,
      width: width ?? screenWidth,
      decoration: BoxDecoration(
        borderRadius: borderRadiusCircular(radius),
        border: Border.all(color: borderColor ?? AppColors.greenPrimary),
        color: buttonColor ?? AppColors.greenPrimary,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          svgIcon,
          14.width,
          buttonName.tr.toText(
            color: buttonTextColor ?? AppColors.whitePrimary,
            fontSize: textSize,
            fontWeight: w400,
          ),
        ],
      ).center.onPress(onPressed),
    );
  }
}

class SocialSigninButton extends StatelessWidget {
  const SocialSigninButton({
    super.key,
    required this.buttonName,
    required this.svgIcon,
    required this.onPressed,
  });

  final String buttonName;
  final VoidCallback onPressed;
  final Widget svgIcon;

  @override
  Widget build(BuildContext context) {
    return (AppColors.isDarkMode()
            ? Container(
                height: 50.h,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.w),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withValues(alpha: 0.25),
                      offset: Offset(0, 0),
                      blurRadius: 6,
                      spreadRadius: -4,
                    ),
                  ],
                ),
                child: Container(
                    height: 50.h,
                    decoration: BoxDecoration(
                      color: AppColors.darkSecondary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        svgIcon,
                        8.width,
                        buttonName.tr.toText(
                          color: AppColors.whitePrimary,
                          fontSize: 14,
                          fontWeight: w400,
                        ),
                      ],
                    )),
              )
            : Container(
                height: 50.h,
                padding: EdgeInsets.symmetric(vertical: 13.h),
                decoration: BoxDecoration(
                  color: AppColors.greenPrimary.withValues(alpha: 0.1),
                  borderRadius: borderRadiusCircular(10),
                  border: Border.all(
                    color: AppColors.black,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    svgIcon,
                    8.width,
                    buttonName.tr.toText(
                      color: AppColors.greenPrimary,
                      fontSize: 14,
                      fontWeight: w400,
                    ),
                  ],
                ).center,
              ))
        .onPress(onPressed);
  }
}

class InnerShadowButton extends StatelessWidget {
  const InnerShadowButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonTextColor,
    this.buttonColor,
    this.borderColor,
    this.height,
    this.width,
    this.radius = 48,
    this.textSize,
    this.isShadow = false,
  });

  final String buttonName;
  final VoidCallback onPressed;
  final Color? buttonTextColor;
  final Color? buttonColor;
  final Color? borderColor;
  final double? height;
  final double? width;
  final double radius;
  final double? textSize;
  final bool isShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 50.h,
      width: width ?? screenWidth,
      decoration: BoxDecoration(
        borderRadius: borderRadiusCircular(radius),
        border: Border.all(
            color: borderColor ??
                (AppColors.isDarkMode()
                    ? AppColors.darkSecondary
                    : AppColors.black.withValues(alpha: 0.1))),
        color: buttonColor ??
            (AppColors.isDarkMode()
                ? AppColors.darkSecondary
                : AppColors.black.withValues(alpha: 0.1)),
      ),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: buttonColor ??
              (AppColors.isDarkMode() ? AppColors.darkSecondary : null),
          borderRadius: borderRadiusCircular(radius),
          border: Border.all(
              color: borderColor ??
                  (AppColors.isDarkMode()
                      ? AppColors.darkSecondary
                      : AppColors.black.withValues(alpha: 0.1))),
          boxShadow: isShadow
              ? [
                  BoxShadow(
                    color: (AppColors.isDarkMode()
                        ? AppColors.whitePrimary.withValues(alpha: 0.25)
                        : AppColors.black.withValues(alpha: 0.04)),
                    spreadRadius: -0.8,
                    blurRadius: 4,
                    offset: Offset(-0.8, 0.8),
                  ),
                ]
              : [],
        ),
        child: buttonName.tr.toText(
          color: buttonTextColor ?? AppColors.whitePrimary,
          fontSize: textSize ?? 16,
          fontWeight: w400,
        ),
      ).onPress(onPressed),
    );
  }
}

class ShareButton extends StatelessWidget {
  const ShareButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120.w,
      height: 38.h,
      decoration: BoxDecoration(
        borderRadius: borderRadiusCircular(60),
        border: Border.all(
            color: (AppColors.isDarkMode()
                    ? AppColors.whitePrimary
                    : AppColors.darkPrimary)
                .withValues(alpha: 0.01)),
        color: AppColors.transparent,
      ),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.darkSecondary.withValues(alpha: 0.23),
          borderRadius: borderRadiusCircular(60),
          boxShadow: [
            BoxShadow(
              color: (AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary)
                  .withValues(alpha: 0.25),
              blurRadius: 2,
              spreadRadius: 2,
              offset: Offset(0.1, 0.1),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            svgAssetImage(Images.iconShare),
            8.width,
            Constants.shareText.tr.toText(
              color: AppColors.whitePrimary,
              fontSize: 16,
              fontWeight: w400,
            ),
          ],
        ),
      ),
    );
  }
}


class FlexAcceptButton extends StatelessWidget {
  const FlexAcceptButton({
    super.key,
    required this.buttonNameWidget,
    required this.onPressed,
    this.buttonColor,
    this.borderColor,
    this.height,
    this.width,
    this.fontWeight,
    this.radius = 50,
  });

  final Widget buttonNameWidget;
  final VoidCallback onPressed;
  final Color? buttonColor;
  final Color? borderColor;
  final double? height;
  final double? width;
  final FontWeight? fontWeight;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 65.h,
      width: width ?? screenWidth,
      decoration: BoxDecoration(
        borderRadius: borderRadiusCircular(radius),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: AppColors.buttonLinearGradient,
          stops: [0.0, 0.35, 0.70, 1.0],
        ),
      ),
      child: buttonNameWidget,
    ).onPress(onPressed);
  }
}
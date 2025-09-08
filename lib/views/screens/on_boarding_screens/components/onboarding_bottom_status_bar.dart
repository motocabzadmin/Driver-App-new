import 'package:driver/models/custom_models/onboarding_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';

class OnboardingBottomStatusBar extends StatelessWidget {
  const OnboardingBottomStatusBar(
      {super.key,
      required this.onboardingModel,
      required this.page,
      required this.onTap});
  final OnBoardingModel onboardingModel;
  final int page;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: <Widget>[
            Container(
              width: page == 0 ? 40.w : 20.w,
              height: 5.h,
              color: page == 0
                  ? AppColors.greenPrimary
                  : (AppColors.isDarkMode()
                      ? AppColors.darkQuinary
                      : AppColors.black.withValues(alpha: 0.3)),
            ),
            4.width,
            Container(
              width: page == 1 ? 40.w : 20.w,
              height: 5.h,
              color: page == 1
                  ? AppColors.greenPrimary
                  : (AppColors.isDarkMode()
                      ? AppColors.darkQuinary
                      : AppColors.black.withValues(alpha: 0.3)),
            ),
            4.width,
            Container(
              width: page == 2 ? 40.w : 20.w,
              height: 5.h,
              color: page == 2
                  ? AppColors.greenPrimary
                  : (AppColors.isDarkMode()
                      ? AppColors.darkQuinary
                      : AppColors.black.withValues(alpha: 0.3)),
            ),
          ],
        ),
        _NextButton(page: page).onPress(onTap),
      ],
    );
  }
}

class _NextButton extends StatelessWidget {
  const _NextButton({required this.page});
  final int page;

  @override
  Widget build(BuildContext context) {
    return page == 0
        ? svgAssetImage(AppColors.isDarkMode()
            ? Images.iconOnboardNext1
            : Images.iconOnboardNext1Light)
        : page == 1
            ? svgAssetImage(AppColors.isDarkMode()
                ? Images.iconOnboardNext2
                : Images.iconOnboardNext2Light)
            : svgAssetImage(Images.iconOnboardNext3);
  }
}

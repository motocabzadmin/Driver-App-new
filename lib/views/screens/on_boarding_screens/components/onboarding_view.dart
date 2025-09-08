import 'package:driver/models/custom_models/onboarding_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({
    super.key,
    required this.onboardingModel,
  });
  final OnBoardingModel onboardingModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 447.h,
          width: screenWidth,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            image: DecorationImage(
              image: AssetImage(onboardingModel.image),
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),
          ),
        ),
        onboardingModel.title.tr
            .toText(
              color: AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : AppColors.darkPrimary,
              fontSize: 28,
              fontWeight: w700,
            )
            .paddingOnly(top: 22.h, bottom: 16.h)
            .centerLeft,
        onboardingModel.description.tr.toText(
            color: AppColors.isDarkMode()
                ? AppColors.greyQuaternary
                : AppColors.black.withValues(alpha: 0.8),
            fontSize: 16,
            fontWeight: w400,
            textAlign: TextAlign.start,
            overflow: TextOverflow.clip),
      ],
    );
  }
}

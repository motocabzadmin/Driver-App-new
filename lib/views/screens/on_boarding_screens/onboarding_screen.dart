import 'package:driver/controllers/on_boarding_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/on_boarding_screens/components/onboarding_bottom_status_bar.dart';
import 'package:driver/views/screens/on_boarding_screens/components/onboarding_view.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnBoardingController>(
      init: OnBoardingController(),
      builder: (controller) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: AppColors.onBoardingStatusBar(),
          child: SafeArea(
            top: false,
            child: Container(
              decoration: BoxDecoration(
                color:
                    AppColors.isDarkMode()
                        ? AppColors.black
                        : AppColors.whitePrimary,
                image: DecorationImage(
                  image: AssetImage(Images.backgroundImage),
                  fit: BoxFit.cover,
                ),
              ),
              child: Scaffold(
                backgroundColor: AppColors.transparent,
                body: Column(
                  children: [
                    24.height,
                    Expanded(
                      child: PageView(
                        controller: controller.pageController,
                        onPageChanged: (int page) {
                          controller.nextPageBySlide(page);
                        },
                        children: [
                          OnBoardingView(
                            onboardingModel:
                                controller.onBoardingModel[controller
                                    .currentPage],
                          ),
                          OnBoardingView(
                            onboardingModel:
                                controller.onBoardingModel[controller
                                    .currentPage],
                          ),
                          OnBoardingView(
                            onboardingModel:
                                controller.onBoardingModel[controller
                                    .currentPage],
                          ),
                        ],
                      ),
                    ),
                    OnboardingBottomStatusBar(
                      onboardingModel:
                          controller.onBoardingModel[controller.currentPage],
                      page: controller.currentPage,
                      onTap: () => controller.nextPageByButton(),
                    ).paddingOnly(bottom: 9.h),
                  ],
                ).paddingSymmetric(horizontal: 16.w, vertical: 30.h),
              ),
            ),
          ),
        );
      },
    );
  }
}

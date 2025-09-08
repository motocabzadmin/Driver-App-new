import 'package:driver/controllers/side_menu_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/screens/side_menu/components/profile_card.dart';
import 'package:driver/views/widgets/custom_divider.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class SideMenu extends StatefulWidget {
  const SideMenu({super.key});

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<SideMenuController>(
        init: SideMenuController(),
        builder: (controller) {
          return Drawer(
            width: screenWidth * 0.8,
            backgroundColor: AppColors.isDarkMode()
                ? AppColors.black
                : AppColors.whitePrimary,
            // shadowColor: (AppColors.isDarkMode()
            //         ? AppColors.whitePrimary
            //         : AppColors.black)
            //     .withValues(alpha:0.03),
            child: Column(
              children: [
                60.height,
                ProfileCard(
                  imageString: Constants.driverPic,
                  fullName: Constants.driverFullName,
                  rating: double.tryParse(Constants.driverReviewsSum) ??
                      0.0, // It Must be 0-5 in between
                  ratingCount: int.tryParse(Constants.driverReviewsCount) ?? 0,
                ).paddingSymmetric(horizontal: 16.w, vertical: 16.h).onPress(
                      () => Get.currentRoute == RouterHelper.myProfileScreen
                          ? Get.back()
                          : Get.offAllNamed(RouterHelper.myProfileScreen,
                              arguments: false),
                    ),
                ListDivider(),
                10.height,
                ListView.separated(
                  shrinkWrap: true,
                  itemCount: controller.drawerItems.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final item = controller.drawerItems[index];
                    return Container(
                      height: 50.h,
                      decoration: BoxDecoration(
                          color: controller.selectedIndex == index
                              ? AppColors.greenPrimary
                              : AppColors.transparent,
                          borderRadius: BorderRadius.circular(7)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          svgAssetImage(
                            item.icon,
                            height: 20.w,
                            width: 20.w,
                            color: controller.selectedIndex == index
                                ? AppColors.whitePrimary
                                : (AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.black),
                          ),
                          12.width,
                          item.title.tr.toText(
                            fontSize: 16,
                            fontWeight: w300,
                            color: controller.selectedIndex == index
                                ? AppColors.whitePrimary
                                : (AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.black),
                          ),
                        ],
                      ).paddingSymmetric(horizontal: 12.w),
                    ).onPress(() {
                      controller.changeSelectedIndexValue(index);
                    });
                  },
                  separatorBuilder: (context, index) {
                    return 10.height;
                  },
                ).paddingSymmetric(horizontal: 15.w),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                        text: TextSpan(
                            text: Constants.termsAndConditions.tr,
                            style: TextStyle(
                              fontSize: 16.fsp(),
                              fontWeight: w400,
                              color: AppColors.greenPrimary,
                              decoration: TextDecoration.underline,
                            ))).onPress(() =>
                        Get.toNamed(RouterHelper.termsAndConditionsScreen)),
                    RichText(
                      text: TextSpan(
                        text: " ${Constants.andText.tr} ",
                        style: TextStyle(
                          fontSize: 16.fsp(),
                          fontWeight: w400,
                          color: AppColors.isDarkMode()
                              ? AppColors.greyQuaternary
                              : AppColors.darkQuinary,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: Constants.privacyPolicy.tr,
                            style: TextStyle(
                              fontSize: 16.fsp(),
                              fontWeight: w400,
                              color: AppColors.greenPrimary,
                              decoration: TextDecoration.underline,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () =>
                                  Get.toNamed(RouterHelper.privacyPolicyScreen),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ).paddingSymmetric(horizontal: 16.w),
                30.height,
              ],
            ),
          );
        },
      ),
    );
  }
}

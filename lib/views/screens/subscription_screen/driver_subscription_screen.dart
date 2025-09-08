import 'package:driver/controllers/subscription_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/date_and_time_formate.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/side_menu/side_menu.dart';
import 'package:driver/views/screens/subscription_screen/components/features_list_widgets.dart';
import 'package:driver/views/screens/subscription_screen/components/subscription_botttom_button.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class DriverSubscriptionScreen extends StatefulWidget {
  const DriverSubscriptionScreen({super.key});

  @override
  State<DriverSubscriptionScreen> createState() =>
      _DriverSubscriptionScreenState();
}

class _DriverSubscriptionScreenState extends State<DriverSubscriptionScreen> {
  DateTime? _lastPressedAt;
  // Tracks the last time the back button was pressed
  final _exitWarningDuration = const Duration(seconds: 2);
  @override
  Widget build(BuildContext context) {
    // Time window for double back press
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<SubscriptionController>(
        init: SubscriptionController(),
        builder: (controller) {
          Get.put(controller);
          return SafeArea(
            top: false,
            child: PopScope(
              canPop: false,
              onPopInvokedWithResult: (didPop, result) {
                debugPrint("On Did Pop====================> $didPop");
                debugPrint("On Did Pop Result====================> $result");
                debugPrint(
                    "Is Back====================> ${DateTime.now().difference(_lastPressedAt ?? DateTime.now()) < _exitWarningDuration}");
                final now = DateTime.now();
                // Check if the last pressed time is within the exit window
                if (_lastPressedAt == null ||
                    now.difference(_lastPressedAt!) > _exitWarningDuration) {
                  // _lastPressedAt = now;
                  // showExitToast(Constants.doublePressBackToExit.tr);
                  if (Get.currentRoute != RouterHelper.homeScreen) {
                    Get.offAllNamed(RouterHelper.homeScreen);
                  }
                }
              },
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    child: Container(
                      height: screenHeight * 0.2,
                      width: screenWidth,
                      decoration: BoxDecoration(color: AppColors.greenPrimary),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    child: Container(
                      height: screenHeight * 0.8,
                      width: screenWidth,
                      decoration: BoxDecoration(
                          color: AppColors.isDarkMode()
                              ? AppColors.black
                              : AppColors.whitePrimary),
                    ),
                  ),
                  Scaffold(
                    key: controller.subscriptionScaffoldKey,
                    backgroundColor: AppColors.transparent,
                    appBar: DrawerAppBar(
                      title: Constants.driverSubscription.tr,
                      onDrawerTap: () => controller.onSideMenuTap(),
                    ),
                    drawer: const SideMenu(),
                    drawerScrimColor: (AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.darkPrimary)
                        .withValues(alpha: 0.08),
                    body: SingleChildScrollView(
                      child: controller.adminCommission.amount == null
                          ? SizedBox()
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 20.w, vertical: 15.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.isDarkMode()
                                        ? AppColors.darkTertiary
                                        : AppColors.whitePrimary,
                                    border: AppColors.isDarkMode()
                                        ? null
                                        : Border.all(
                                            color: AppColors.greyPrimary),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: controller.isAdminCommission()
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: <Widget>[
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Constants.planType.tr
                                                        .toText(
                                                      fontSize: 14,
                                                      fontWeight: w400,
                                                      color:
                                                          AppColors.greyQuinary,
                                                    ),
                                                    10.height,
                                                    Constants.commissionText.tr
                                                        .toText(
                                                      fontSize: 18,
                                                      fontWeight: w600,
                                                      color: AppColors
                                                              .isDarkMode()
                                                          ? AppColors
                                                              .whitePrimary
                                                          : AppColors
                                                              .darkQuaternary,
                                                    )
                                                  ],
                                                ),
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 12.w,
                                                      horizontal: 12.w),
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors.black
                                                            : AppColors
                                                                .greyTertiary,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  child: svgAssetImage(
                                                    Images.iconCommission,
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors
                                                                .whitePrimary
                                                            : AppColors
                                                                .greenPrimary,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            15.height,
                                            Container(
                                              height: 50.h,
                                              width: screenWidth,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                                border: AppColors.isDarkMode()
                                                    ? Border.all(
                                                        color: AppColors
                                                            .darkSecondary,
                                                      )
                                                    : null,
                                              ),
                                              child: Container(
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.black
                                                      : AppColors.greyTertiary,
                                                  borderRadius:
                                                      BorderRadius.circular(50),
                                                  border: AppColors.isDarkMode()
                                                      ? Border.all(
                                                          color: AppColors
                                                              .darkSecondary,
                                                        )
                                                      : null,
                                                  boxShadow:
                                                      AppColors.isDarkMode()
                                                          ? [
                                                              BoxShadow(
                                                                color: AppColors
                                                                    .whitePrimary
                                                                    .withValues(
                                                                        alpha:
                                                                            0.25),
                                                                spreadRadius:
                                                                    -0.8,
                                                                blurRadius: 4,
                                                                offset: Offset(
                                                                    -0.8, 0.8),
                                                              ),
                                                            ]
                                                          : null,
                                                ),
                                                child:
                                                    "${Constants.commissionRate.tr} ${controller.adminCommission.type == 'fix' ? currencyStringInInteger(controller.adminCommission.amount ?? '') : "${controller.adminCommission.amount}%"}"
                                                        .toText(
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.whitePrimary
                                                      : AppColors.greenPrimary,
                                                  fontSize: 16,
                                                  fontWeight: w400,
                                                ),
                                              ),
                                            )
                                          ],
                                        )
                                      : Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: <Widget>[
                                                Constants.currentPlan.tr.toText(
                                                  fontSize: 14,
                                                  fontWeight: w400,
                                                  color: AppColors.greyQuinary,
                                                ),
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 10.w,
                                                      vertical: 5.w),
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                      color: AppColors
                                                          .greenPrimary,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              50)),
                                                  child: Constants.activeText.tr
                                                      .toText(
                                                    fontSize: 12,
                                                    fontWeight: w400,
                                                    color:
                                                        AppColors.whitePrimary,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            12.height,
                                            (controller.currentSubscribedPlan
                                                        .title?.tr ??
                                                    "")
                                                .toText(
                                              fontSize: 18,
                                              fontWeight: w600,
                                              color: AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors.darkQuaternary,
                                            ),
                                            10.height,
                                            "${Constants.validUntil.tr} ${DateAndTimeFormate.formatTimestampMMMDDYYY(controller.driverUserModel.driverSubscription!.endSubscriptionDate)}"
                                                .toText(
                                              fontSize: 14,
                                              fontWeight: w400,
                                              color: AppColors.greyQuinary,
                                            ),
                                            10.height,
                                            LinearProgressIndicator(
                                              color: AppColors.greenPrimary,
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              backgroundColor:
                                                  AppColors.isDarkMode()
                                                      ? AppColors.whitePrimary
                                                      : AppColors.greyPrimary,
                                              value: DateAndTimeFormate
                                                  .getTimeDifference(
                                                      controller
                                                          .driverUserModel
                                                          .driverSubscription!
                                                          .subscriptionDate!,
                                                      controller
                                                          .driverUserModel
                                                          .driverSubscription!
                                                          .endSubscriptionDate!),
                                            ).paddingSymmetric(vertical: 12.h),
                                            DateAndTimeFormate
                                                    .formatTimestampToDaysRemaining(
                                                        controller
                                                            .driverUserModel
                                                            .driverSubscription!
                                                            .endSubscriptionDate)!
                                                .toText(
                                              fontSize: 14,
                                              fontWeight: w400,
                                              color: AppColors.greyQuinary,
                                            ),
                                          ],
                                        ),
                                ),
                                20.height,
                                // Features/Benifits
                                FeaturesListWidgets(
                                  title: Constants.benefits.tr,
                                  pointsList: (controller.isAdminCommission()
                                          ? controller.adminCommisionListModel
                                              .planFeatures
                                          : controller
                                              .getSubscribedPlan()
                                              ?.planFeatures) ??
                                      [],
                                ),
                              ],
                            ).paddingSymmetric(horizontal: 20.w),
                    ),
                    bottomNavigationBar: SubscriptionBotttomButton(
                      title: Constants.changePlan,
                      onTap: () {
                        controller.checkSelectedSubscriptionPlan();
                        Get.toNamed(RouterHelper.subscriptionPlanScreen);
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

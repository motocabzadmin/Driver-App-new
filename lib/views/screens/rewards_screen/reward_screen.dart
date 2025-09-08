import 'package:driver/controllers/reward_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/side_menu/side_menu.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class RewardScreen extends StatefulWidget {
  const RewardScreen({super.key});

  @override
  State<RewardScreen> createState() => _RewardScreenState();
}

class _RewardScreenState extends State<RewardScreen> {
  int pageIndex = 0;
  DateTime? _lastPressedAt;
  // Tracks the last time the back button was pressed
  final _exitWarningDuration = const Duration(seconds: 2);
  // Time window for double back press
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<RewardController>(
        init: RewardController(),
        builder: (controller) {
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
                // else {
                //   SystemNavigator.pop();
                // }
              },
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    child: Container(
                      height: screenHeight * 0.35,
                      width: screenWidth,
                      decoration: BoxDecoration(color: AppColors.greenPrimary),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    child: Container(
                      height: screenHeight * 0.6,
                      width: screenWidth,
                      decoration: BoxDecoration(
                          color: AppColors.isDarkMode()
                              ? AppColors.black
                              : AppColors.whitePrimary),
                    ),
                  ),
                  Scaffold(
                    key: controller.rewardScaffoldKey,
                    backgroundColor: AppColors.transparent,
                    drawer: const SideMenu(),
                    drawerScrimColor: (AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.black)
                        .withValues(alpha: 0.08),
                    appBar: DrawerAppBar(
                      title: Constants.motoRewards,
                      onDrawerTap: () => controller.onSideMenuTap(),
                    ),
                    body: controller.isLoading
                        ? Container(
                            height: screenHeight,
                            decoration: BoxDecoration(
                              color: AppColors.isDarkMode()
                                  ? AppColors.black
                                  : AppColors.whitePrimary,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(33),
                                topRight: Radius.circular(33),
                              ),
                            ),
                          )
                        : SingleChildScrollView(
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.isDarkMode()
                                    ? AppColors.black
                                    : AppColors.whitePrimary,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(33),
                                  topRight: Radius.circular(33),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  20.height,
                                  Container(
                                    height: 380.h,
                                    padding:
                                        EdgeInsets.only(left: 34.w, top: 36.h),
                                    alignment: Alignment.topLeft,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(24),
                                      image: DecorationImage(
                                          image: AssetImage(Images.rewardImage),
                                          fit: BoxFit.cover),
                                    ),
                                    child: Row(
                                      children: [
                                        Constants.motoText.tr
                                            .toUpperCase()
                                            .toText(
                                              color: AppColors.whitePrimary,
                                              fontSize: 24,
                                              fontWeight: w600,
                                            ),
                                        5.width,
                                        Constants.rewards.tr.toText(
                                          color: AppColors.greenSecondary,
                                          fontSize: 24,
                                          fontWeight: w600,
                                        ),
                                      ],
                                    ),
                                  ),
                                  15.height,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: screenWidth * 0.56,
                                        child:
                                            "${Constants.welcomeText.tr}, ${Constants.driverFirstName}!"
                                                .toText(
                                          color: AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                              : AppColors.darkPrimary,
                                          fontSize: 18,
                                          fontWeight: w700,
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10.w, vertical: 6.h),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(48),
                                          gradient: LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors:
                                                AppColors.buttonLinearGradient,
                                            stops: [0.0, 0.35, 0.70, 1.0],
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            svgAssetImage(
                                                controller
                                                            .packagesList[
                                                                pageIndex]
                                                            .type
                                                            .toString()
                                                            .toLowerCase() ==
                                                        Constants.goldText
                                                            .toLowerCase()
                                                    ? Images.iconGold
                                                    : controller
                                                                .packagesList[
                                                                    pageIndex]
                                                                .type
                                                                .toString()
                                                                .toLowerCase() ==
                                                            Constants
                                                                .diamondText
                                                                .toLowerCase()
                                                        ? Images.iconDiamond
                                                        : Images.iconPlatinum,
                                                height: 18.w,
                                                width: 18.w),
                                            5.width,
                                            "${controller.packagesList[pageIndex].type.toString().tr} ${Constants.levelText.tr}"
                                                .toText(
                                              color: AppColors.black,
                                              fontSize: 14,
                                              fontWeight: w400,
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  25.height,
                                  SizedBox(
                                    height: 260.h,
                                    width: screenWidth,
                                    child: PageView.builder(
                                      onPageChanged: (value) {
                                        pageIndex = value;
                                        controller.update();
                                      },
                                      itemCount: controller.packagesList.length,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) {
                                        final rewardPackage =
                                            controller.packagesList[index];
                                        return SizedBox(
                                          width: screenWidth,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  double.parse(controller
                                                                      .currentUser!
                                                                      .points ==
                                                                  ''
                                                              ? '0'
                                                              : controller
                                                                      .currentUser!
                                                                      .points ??
                                                                  '0') >=
                                                          double.parse(rewardPackage
                                                                      .point ==
                                                                  ''
                                                              ? '500'
                                                              : rewardPackage
                                                                  .point
                                                                  .toString())
                                                      ? Container(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      20.w,
                                                                  vertical:
                                                                      8.h),
                                                          decoration:
                                                              BoxDecoration(
                                                            border: Border.all(
                                                                color: AppColors
                                                                    .greenPrimary),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                          ),
                                                          child: Constants
                                                              .redeem.tr
                                                              .toText(
                                                            color: AppColors
                                                                .greenPrimary,
                                                            fontSize: 16,
                                                            fontWeight: w400,
                                                          ),
                                                        ).onPress(() {
                                                          controller.redeemNow(
                                                              rewardPackage
                                                                  .point
                                                                  .toString(),
                                                              rewardPackage
                                                                  .statement
                                                                  .toString());
                                                        })
                                                      : Container(),
                                                ],
                                              ),
                                              12.height,
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 16.w,
                                                    vertical: 16.h),
                                                decoration: BoxDecoration(
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.darkTertiary
                                                      : AppColors
                                                          .whiteSecondary,
                                                  border: AppColors.isDarkMode()
                                                      ? null
                                                      : Border.all(
                                                          color: AppColors
                                                              .greyPrimary),
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          alignment:
                                                              Alignment.center,
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      5.w,
                                                                  vertical:
                                                                      5.w),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: AppColors
                                                                    .isDarkMode()
                                                                ? AppColors
                                                                    .newRewardBadgeBackgroundDark
                                                                : AppColors
                                                                    .newRewardBadgeBackgroundLight,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                          ),
                                                          child: Image.asset(
                                                            Images
                                                                .iconGoldMadel,
                                                            height: 45.w,
                                                            width: 45.w,
                                                          ),
                                                        ),
                                                        10.width,
                                                        Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Constants
                                                                .availablePoints
                                                                .tr
                                                                .toText(
                                                              color: (AppColors
                                                                          .isDarkMode()
                                                                      ? AppColors
                                                                          .whitePrimary
                                                                      : AppColors
                                                                          .newRewardTextColorInLight)
                                                                  .withValues(
                                                                      alpha:
                                                                          0.7),
                                                              fontSize: 14,
                                                              fontWeight: w400,
                                                            ),
                                                            5.height,
                                                            double.parse(controller
                                                                            .currentUser!
                                                                            .points ==
                                                                        ''
                                                                    ? '0'
                                                                    : controller
                                                                            .currentUser!
                                                                            .points ??
                                                                        '0')
                                                                .toStringAsFixed(
                                                                    0)
                                                                .toText(
                                                                  color: AppColors
                                                                          .isDarkMode()
                                                                      ? AppColors
                                                                          .whitePrimary
                                                                      : AppColors
                                                                          .black,
                                                                  fontSize: 18,
                                                                  fontWeight:
                                                                      w600,
                                                                ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    controller.currentUser!
                                                                .expiryDateOfPoints ==
                                                            null
                                                        ? SizedBox()
                                                        : Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .end,
                                                            children: <Widget>[
                                                              "${Constants.expiresText.tr}:"
                                                                  .toText(
                                                                color: (AppColors
                                                                            .isDarkMode()
                                                                        ? AppColors
                                                                            .whitePrimary
                                                                        : AppColors
                                                                            .newRewardTextColorInLight)
                                                                    .withValues(
                                                                        alpha:
                                                                            0.7),
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    w400,
                                                              ),
                                                              5.height,
                                                              "${controller.formatExpiryDateValue(controller.currentUser!.expiryDateOfPoints!)}"
                                                                  .toText(
                                                                color: AppColors
                                                                        .isDarkMode()
                                                                    ? AppColors
                                                                        .whitePrimary
                                                                    : AppColors
                                                                        .darkQuaternary,
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    w400,
                                                              ),
                                                            ],
                                                          ),
                                                  ],
                                                ).center,
                                              ),
                                              16.height,
                                              Container(
                                                alignment: Alignment.center,
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 16.w,
                                                    vertical: 16.h),
                                                decoration: BoxDecoration(
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.darkTertiary
                                                      : AppColors
                                                          .whiteSecondary,
                                                  border: AppColors.isDarkMode()
                                                      ? null
                                                      : Border.all(
                                                          color: AppColors
                                                              .greyPrimary),
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      alignment:
                                                          Alignment.center,
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 5.w,
                                                              vertical: 5.w),
                                                      decoration: BoxDecoration(
                                                        color: AppColors
                                                                .isDarkMode()
                                                            ? AppColors
                                                                .newRewardBadgeBackgroundDark
                                                            : AppColors
                                                                .newRewardBadgeBackgroundLight,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: svgAssetImage(
                                                        Images.iconRewardStatus,
                                                        height: 45.w,
                                                        width: 45.w,
                                                      ),
                                                    ),
                                                    10.width,
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        Constants
                                                            .rewardStatus.tr
                                                            .toText(
                                                          color: AppColors
                                                                  .isDarkMode()
                                                              ? AppColors
                                                                  .whitePrimary
                                                              : AppColors.black,
                                                          fontSize: 18,
                                                          fontWeight: w600,
                                                        ),
                                                        5.height,
                                                        SizedBox(
                                                          width: screenWidth *
                                                              0.65,
                                                          child:
                                                              "${Constants.youWillEarn.tr} ${currencyString(rewardPackage.statement.toString())} ${Constants.uponCompleting.tr} ${rewardPackage.point.toString()} ${Constants.pointsText.tr.toLowerCase()}"
                                                                  .toText(
                                                            color: AppColors
                                                                    .isDarkMode()
                                                                ? AppColors
                                                                    .whitePrimary
                                                                : AppColors
                                                                    .darkQuinary,
                                                            fontSize: 12,
                                                            maxLine: 2,
                                                            fontWeight: w400,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ).paddingSymmetric(horizontal: 5.w);
                                      },
                                    ),
                                  ),
                                  10.height,
                                  SizedBox(
                                    height: 5.h,
                                    child: ListView.separated(
                                      itemCount: controller.packagesList.length,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      padding: EdgeInsets.zero,
                                      itemBuilder: (context, index) {
                                        return Container(
                                          height: 5.h,
                                          width:
                                              pageIndex == index ? 16.w : 10.h,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(3),
                                            color: pageIndex == index
                                                ? null
                                                : AppColors.greyPrimary,
                                            gradient: pageIndex == index
                                                ? LinearGradient(
                                                    begin: Alignment.topCenter,
                                                    end: Alignment.bottomCenter,
                                                    colors: AppColors
                                                        .buttonLinearGradient,
                                                    stops: [
                                                      0.0,
                                                      0.35,
                                                      0.70,
                                                      1.0
                                                    ],
                                                  )
                                                : null,
                                          ),
                                        );
                                      },
                                      separatorBuilder: (context, index) {
                                        return 3.width;
                                      },
                                    ),
                                  ).center,
                                  20.height,
                                  Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 15.w, vertical: 15.w),
                                    decoration: BoxDecoration(
                                      color: AppColors.isDarkMode()
                                          ? AppColors.darkTertiary
                                          : AppColors.whiteSecondary,
                                      border: AppColors.isDarkMode()
                                          ? null
                                          : Border.all(
                                              color: AppColors.greyPrimary),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Constants.levelProgress.tr.toText(
                                          color: AppColors.greyEnd,
                                          fontSize: 14,
                                          fontWeight: w400,
                                        ),
                                        30.height,
                                        Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            CustomPaint(
                                              size: Size(screenWidth, 5.h),
                                              painter: RewardProgressBarPainter(
                                                double.parse(controller.currentUser!
                                                                        .points ==
                                                                    ''
                                                                ? '0'
                                                                : controller
                                                                        .currentUser!
                                                                        .points ??
                                                                    '0') /
                                                            double.parse(
                                                              controller.diamondPackageAmount ==
                                                                      ''
                                                                  ? '0'
                                                                  : controller
                                                                      .diamondPackageAmount,
                                                            ) >
                                                        1
                                                    ? 1
                                                    : double.parse(controller
                                                                    .currentUser!
                                                                    .points ==
                                                                ''
                                                            ? '0'
                                                            : controller
                                                                    .currentUser!
                                                                    .points ??
                                                                '0') /
                                                        double.parse(
                                                          controller.diamondPackageAmount ==
                                                                  ''
                                                              ? '0'
                                                              : controller
                                                                  .diamondPackageAmount,
                                                        ),
                                              ),
                                            ).paddingSymmetric(
                                                horizontal: 10.h),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Container(
                                                  height: 30.w,
                                                  width: 30.w,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      begin:
                                                          Alignment.topCenter,
                                                      end: Alignment
                                                          .bottomCenter,
                                                      colors: AppColors
                                                          .buttonLinearGradient,
                                                      stops: [
                                                        0.0,
                                                        0.35,
                                                        0.70,
                                                        1.0
                                                      ],
                                                    ),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Container(
                                                    height: 15.w,
                                                    width: 15.w,
                                                    decoration: BoxDecoration(
                                                      color: AppColors
                                                          .whitePrimary,
                                                      shape: BoxShape.circle,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  height: 30.w,
                                                  width: 30.w,
                                                  alignment: Alignment.center,
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 5.w,
                                                      vertical: 6.w),
                                                  decoration: BoxDecoration(
                                                    color: AppColors
                                                            .isDarkMode()
                                                        ? AppColors
                                                            .newRewardIconBackgroundDark
                                                        : AppColors
                                                            .flexButtonBackgroundColor,
                                                    border: Border.all(
                                                      color:
                                                          AppColors.isDarkMode()
                                                              ? AppColors
                                                                  .whitePrimary
                                                              : AppColors
                                                                  .greyPrimary
                                                                  .withValues(
                                                                      alpha:
                                                                          0.5),
                                                    ),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: svgAssetImage(
                                                    Images.iconGold,
                                                  ),
                                                ),
                                                Container(
                                                  height: 30.w,
                                                  width: 30.w,
                                                  alignment: Alignment.center,
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 5.w,
                                                      vertical: 6.w),
                                                  decoration: BoxDecoration(
                                                    color: AppColors
                                                            .isDarkMode()
                                                        ? AppColors
                                                            .newRewardIconBackgroundDark
                                                        : AppColors
                                                            .flexButtonBackgroundColor,
                                                    border: Border.all(
                                                      color:
                                                          AppColors.isDarkMode()
                                                              ? AppColors
                                                                  .whitePrimary
                                                              : AppColors
                                                                  .greyPrimary
                                                                  .withValues(
                                                                      alpha:
                                                                          0.5),
                                                    ),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: svgAssetImage(
                                                    Images.iconPlatinum,
                                                  ),
                                                ),
                                                Container(
                                                  height: 30.w,
                                                  width: 30.w,
                                                  alignment: Alignment.center,
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 5.w,
                                                      vertical: 6.w),
                                                  decoration: BoxDecoration(
                                                    color: AppColors
                                                            .isDarkMode()
                                                        ? AppColors
                                                            .newRewardIconBackgroundDark
                                                        : AppColors
                                                            .flexButtonBackgroundColor,
                                                    border: Border.all(
                                                      color:
                                                          AppColors.isDarkMode()
                                                              ? AppColors
                                                                  .whitePrimary
                                                              : AppColors
                                                                  .greyPrimary
                                                                  .withValues(
                                                                      alpha:
                                                                          0.5),
                                                    ),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: svgAssetImage(
                                                    Images.iconDiamond,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        5.height,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Constants.levelText.tr.toText(
                                              color: AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors
                                                      .newRewardTextColorInLight,
                                              fontSize: 10,
                                              fontWeight: w400,
                                            ),
                                            Constants.goldText.tr
                                                .toText(
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.whitePrimary
                                                      : AppColors
                                                          .newRewardTextColorInLight,
                                                  fontSize: 10,
                                                  fontWeight: w400,
                                                )
                                                .paddingOnly(
                                                    left: 25.w, right: 12.w),
                                            Constants.platinumText.tr.toText(
                                              color: AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors
                                                      .newRewardTextColorInLight,
                                              fontSize: 10,
                                              fontWeight: w400,
                                            ),
                                            Constants.diamondText.tr.toText(
                                              color: AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors
                                                      .newRewardTextColorInLight,
                                              fontSize: 10,
                                              fontWeight: w400,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  20.height,
                                ],
                              ).paddingSymmetric(horizontal: 16.w),
                            ),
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

class RewardProgressBarPainter extends CustomPainter {
  final double progress;

  RewardProgressBarPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    // Background paint
    final Paint backgroundPaint = Paint()
      ..color = AppColors.isDarkMode()
          ? AppColors.black
          : AppColors.flexButtonBackgroundColor
      ..style = PaintingStyle.fill;

    // Draw the background of the progress bar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(10),
      ),
      backgroundPaint,
    );

    // Create a gradient shader
    final gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: AppColors.buttonLinearGradient,
      stops: [0.0, 0.35, 0.70, 1.0],
    ).createShader(Rect.fromLTWH(0, 0, size.width * progress, size.height));

    // Gradient progress paint
    final Paint progressPaint = Paint()
      ..shader = gradient
      ..style = PaintingStyle.fill;

    // Draw the progress bar with gradient
    double progressWidth = size.width * progress;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, progressWidth, size.height),
        const Radius.circular(10),
      ),
      progressPaint,
    );

    // Ensure the progress indicator stays within bounds
    if (progress > 0) {
      double indicatorSize = 10; // Size of the indicator circle
      double indicatorX = progressWidth; // Position at end of progress
      double indicatorY = size.height / 2; // Center vertically

      // Paint for white circle
      final Paint circleFillPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;

      // Paint for green border
      final Paint circleBorderPaint = Paint()
        ..color = Colors.green
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;

      // Draw white circle
      canvas.drawCircle(
          Offset(indicatorX, indicatorY), indicatorSize / 2, circleFillPaint);

      // Draw green border around the circle
      canvas.drawCircle(
          Offset(indicatorX, indicatorY), indicatorSize / 2, circleBorderPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true; // Repaint whenever the progress value changes
  }
}

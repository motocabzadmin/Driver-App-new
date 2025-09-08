import 'dart:async';

import 'package:driver/constant/collection_name.dart';
import 'package:driver/controllers/bidding_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/order_model/sub_model/driver_bid_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/screens/bidding_screen/components/bidding_screen_timer_widget.dart';
import 'package:driver/views/screens/home_screen/components/recent_bid_card.dart';
import 'package:driver/views/widgets/bottom_button.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/play_notifications.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class BiddingScreen extends StatefulWidget {
  const BiddingScreen({super.key});

  @override
  State<BiddingScreen> createState() => _BiddingScreenState();
}

class _BiddingScreenState extends State<BiddingScreen>
    with WidgetsBindingObserver {
  BiddingController? biddingController;
  Timer? timer;
  startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (newTimer) {
      setState(() {});
      if (biddingController != null) {
        if ((biddingController!.timeCountInSeconds() <= 0) &&
            (biddingController!.orderModel.leastCurrentBid!.driverId !=
                biddingController!.driverUserModel.id) &&
            biddingController!.isLoading != true) {
          Future.delayed(Duration(seconds: 3), () {
            if (Get.currentRoute != RouterHelper.homeScreen) {
              debugPrint("Back Route Bidding Screen: ${Get.currentRoute}");
              NotificationSound.stopNotificationSound();
              Get.offAllNamed(RouterHelper.homeScreen);
            }
          });
        }
        debugPrint(
          "Bidding Screen Timer: ${biddingController!.timeCountInSeconds()}",
        );
        startAudio();
      }

      // update();
    });
  }

  startAudio() async {
    if (biddingController!.orderModel.leastCurrentBid!.driverId !=
            biddingController!.driverUserModel.id! &&
        (biddingController!.timeCountInSeconds() <= Constants.totalTimer &&
            biddingController!.timeCountInSeconds() >
                Constants.biddingStartTimer) &&
        biddingController!.isBiddedNow &&
        biddingController!.isOutBidSoundStarted == false) {
      // Play OutBid Sound
      await NotificationSound.playOutBidSound();
      biddingController!.is30SecondTimerStarted = false;
      biddingController!.is5SecondTimerStarted = false;
      biddingController!.isOutBidSoundStarted = true;
      Future.delayed(Duration(seconds: 3), () async {
        if (biddingController!.timeCountInSeconds() > 0 &&
            biddingController!.is30SecondTimerStarted == false) {
          // Play 30 Second Sound
          await NotificationSound.play30SecondSound();
          biddingController!.is30SecondTimerStarted = true;
        }
      });
    } else if (biddingController!.timeCountInSeconds() <= 5 &&
        biddingController!.timeCountInSeconds() > 0 &&
        biddingController!.is5SecondTimerStarted == false) {
      // Play 5 Second Sound
      await NotificationSound.play5SecondSound();
      biddingController!.is5SecondTimerStarted = true;
    } else if (biddingController!.timeCountInSeconds() > 0 &&
        biddingController!.is30SecondTimerStarted == false) {
      // Play 30 Second Sound
      await NotificationSound.play30SecondSound();
      biddingController!.is30SecondTimerStarted = true;
    }
  }

  @override
  void dispose() {
    timer!.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    FireStoreUtils.getRideDistanceAndPoints();
    startTimer();
    super.initState();
  }

  disposeScreen() {
    biddingController!.disposeScreen();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      // The app has resumed from the background
      debugPrint("App : has resumed");
      // Perform actions like refreshing data
    } else if (state == AppLifecycleState.paused) {
      disposeScreen();
      debugPrint("App : is paused");
      NotificationSound.stopNotificationSound();
      Get.offAllNamed(RouterHelper.homeScreen);
    } else if (state == AppLifecycleState.inactive) {
      // disposeScreen();
      debugPrint("App : is inactive");
    } else if (state == AppLifecycleState.detached) {
      disposeScreen();
      debugPrint("App : is detached");
      NotificationSound.stopNotificationSound();
      Get.offAllNamed(RouterHelper.homeScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<BiddingController>(
        init: BiddingController(),
        builder: (controller) {
          biddingController = controller;
          Get.put(controller);
          return SafeArea(
            top: false,
            child: PopScope(
              canPop: false,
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
                        color:
                            AppColors.isDarkMode()
                                ? AppColors.darkPrimary
                                : AppColors.whitePrimary,
                      ),
                    ),
                  ),
                  Scaffold(
                    backgroundColor: AppColors.transparent,
                    appBar: AppBar(
                      title: Constants.rideBidding.tr.toText(
                        fontSize: 18,
                        fontWeight: w400,
                        color: AppColors.whitePrimary,
                      ),
                      automaticallyImplyLeading: false,
                      backgroundColor: AppColors.greenPrimary,
                      elevation: 0,
                      toolbarHeight: 90.h,
                      centerTitle: false,
                      leading: SvgPicture.asset(
                            Images.iconBackArrowLeft,
                            width: 24.w,
                            height: 24.w,
                          )
                          .paddingOnly(
                            left: 20.w,
                            top: 10.h,
                            bottom: 10.h,
                            right: 20.w,
                          )
                          .onPress(() {
                            controller.closeOrder();
                          }),
                      actions: [
                        svgAssetImage(
                              Constants.isVolumeOn
                                  ? Images.iconVolumeOn
                                  : Images.iconVolumeOff,
                              height: 24.h,
                              width: 24.h,
                            )
                            .onPress(controller.onVolumeTap)
                            .paddingSymmetric(horizontal: 20.w),
                      ],
                    ),
                    body: SingleChildScrollView(
                      child: Container(
                        decoration: BoxDecoration(
                          color:
                              AppColors.isDarkMode()
                                  ? AppColors.black
                                  : AppColors.whitePrimary,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(40),
                            topLeft: Radius.circular(40),
                          ),
                        ),
                        child: Column(
                          children: [
                            20.height,
                            // Timer Widget
                            Container(
                              width: 390.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border:
                                    AppColors.isDarkMode()
                                        ? null
                                        : Border.all(
                                          color: AppColors.black.withValues(
                                            alpha: 0.1,
                                          ),
                                        ),
                                color:
                                    AppColors.isDarkMode()
                                        ? AppColors.darkTertiary
                                        : AppColors.whitePrimary,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  20.height,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      controller.currentUserBided ||
                                              controller.timeCountInSeconds() >=
                                                      0 &&
                                                  controller
                                                          .timeCountInSeconds() <=
                                                      12 &&
                                                  (controller
                                                          .orderModel
                                                          .leastCurrentBid!
                                                          .driverId ==
                                                      controller
                                                          .driverUserModel
                                                          .id)
                                          ? Constants.youAreWinning.tr.toText(
                                            fontSize: 16,
                                            fontWeight: w400,
                                            color:
                                                AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                    : AppColors.darkPrimary,
                                          )
                                          : controller.timeCountInSeconds() >=
                                                  0 &&
                                              controller
                                                      .existingDriverInListIndex
                                                      .driverId ==
                                                  null
                                          ? Constants.submitYourBidToWin.tr
                                              .toText(
                                                fontSize: 16,
                                                fontWeight: w400,
                                                color:
                                                    AppColors.isDarkMode()
                                                        ? AppColors.whitePrimary
                                                        : AppColors.darkPrimary,
                                              )
                                          : (controller.timeCountInSeconds() <
                                                  0) &&
                                              (controller
                                                      .orderModel
                                                      .leastCurrentBid!
                                                      .driverId ==
                                                  controller.driverUserModel.id)
                                          ? Constants.rideAssigningInProgress.tr
                                              .toText(
                                                fontSize: 16,
                                                fontWeight: w400,
                                                color:
                                                    AppColors.isDarkMode()
                                                        ? AppColors.whitePrimary
                                                        : AppColors.darkPrimary,
                                              )
                                          : (controller.timeCountInSeconds() <
                                                  0) &&
                                              (controller
                                                      .orderModel
                                                      .leastCurrentBid!
                                                      .driverId !=
                                                  controller.driverUserModel.id)
                                          ? SizedBox()
                                          : (controller
                                                  .orderModel
                                                  .leastCurrentBid!
                                                  .driverId ==
                                              controller.driverUserModel.id)
                                          ? Constants.youAreWinning.tr.toText(
                                            fontSize: 16,
                                            fontWeight: w400,
                                            color:
                                                AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                    : AppColors.darkPrimary,
                                          )
                                          : Constants
                                              .submitAnotherBidToGetAChanceToWin
                                              .tr
                                              .toText(
                                                fontSize: 16,
                                                fontWeight: w400,
                                                color:
                                                    AppColors.isDarkMode()
                                                        ? AppColors.whitePrimary
                                                        : AppColors.darkPrimary,
                                              ),
                                    ],
                                  ),
                                  BiddingScreenTimerWidget().center,
                                  45.height,
                                  controller.timeCountInSeconds() >= 0 &&
                                          controller.timeCountInSeconds() <=
                                              Constants.biddingStartTimer
                                      ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          // Minus Bid
                                          Container(
                                            width: 44.w,
                                            height: 40.h,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(8),
                                                bottomLeft: Radius.circular(8),
                                              ),
                                              color: AppColors.greenPrimary,
                                            ),
                                            child: svgAssetImage(
                                              Images.iconMinus,
                                            ),
                                          ).onPress(() {
                                            controller.minusBidAmount();
                                          }),
                                          GreenPrimaryButton(
                                            height: 40.h,
                                            width: 250.w,
                                            radius: 0,
                                            buttonName:
                                                "${Constants.bidText.tr.toUpperCase()} (${controller.getBidAmountBiddingScreen()} )",
                                            onPressed:
                                                () => controller.onPlaceBid(),
                                          ).paddingSymmetric(horizontal: 4.w),
                                          // Plus Bid
                                          Container(
                                            width: 44.w,
                                            height: 40.h,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                topRight: Radius.circular(8),
                                                bottomRight: Radius.circular(8),
                                              ),
                                              color: AppColors.greenPrimary,
                                            ),
                                            child: svgAssetImage(
                                              Images.iconPlus,
                                            ),
                                          ).onPress(() {
                                            controller.addBidAmount();
                                          }),
                                        ],
                                      ).paddingOnly(bottom: 15.h)
                                      : SizedBox(),
                                ],
                              ),
                            ),
                            10.height,
                            // Drivers Bid Details
                            Container(
                              height: 110.h,
                              width: 390.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border:
                                    AppColors.isDarkMode()
                                        ? null
                                        : Border.all(
                                          color: AppColors.black.withValues(
                                            alpha: 0.1,
                                          ),
                                        ),
                                color:
                                    AppColors.isDarkMode()
                                        ? AppColors.darkTertiary
                                        : AppColors.greyPrimary.withValues(
                                          alpha: 0.5,
                                        ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Constants.recentBids.tr.toText(
                                    fontSize: 14,
                                    fontWeight: w400,
                                    color:
                                        AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.darkPrimary,
                                  ),
                                  8.height,
                                  SizedBox(
                                    height: 64.h,
                                    child: StreamBuilder<List<DriverBidsModel>>(
                                      stream: controller.getDriversBidsList(),
                                      builder: (context, snapshot) {
                                        // Check for stream state
                                        if (snapshot.hasError) {
                                          return showToast(
                                            "Error: ${snapshot.error}",
                                          );
                                        } else if (snapshot.hasData) {
                                          if (controller.driversList.isEmpty) {
                                            controller.setDriversBidList(
                                              snapshot.data ?? [],
                                            );
                                          } else {
                                            for (var snap in snapshot.data!) {
                                              DriverBidsModel
                                              matchingDriver = controller
                                                  .driversList
                                                  .firstWhere(
                                                    (element) =>
                                                        element.driverId ==
                                                        snap.driverId,
                                                    orElse:
                                                        () =>
                                                            DriverBidsModel(), // Return null if no match is found
                                                  );
                                              if (matchingDriver.driverId !=
                                                  null) {
                                                if (matchingDriver.bidAmount !=
                                                    snap.bidAmount) {
                                                  controller.driversList.remove(
                                                    matchingDriver,
                                                  );
                                                  controller.driversList.add(
                                                    snap,
                                                  );
                                                }
                                              } else {
                                                if (controller.driversList.any(
                                                  (element) =>
                                                      element.driverId !=
                                                      snap.driverId,
                                                )) {
                                                  controller.driversList.add(
                                                    snap,
                                                  );
                                                }
                                              }
                                            }
                                            controller.driversList.reversed;
                                          }
                                          return controller.driversList.isEmpty
                                              ? Constants.noDriverBiddedYet.tr
                                                  .toText(
                                                    fontSize: 16,
                                                    fontWeight: w400,
                                                    textAlign: TextAlign.center,
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors
                                                                .whitePrimary
                                                            : AppColors
                                                                .darkPrimary,
                                                  )
                                                  .center
                                              : ListView.builder(
                                                key: const PageStorageKey(
                                                  CollectionName.driverBidsList,
                                                ),
                                                shrinkWrap: true,
                                                physics:
                                                    AlwaysScrollableScrollPhysics(),
                                                padding: EdgeInsets.zero,
                                                scrollDirection:
                                                    Axis.horizontal,
                                                itemCount:
                                                    controller
                                                        .driversList
                                                        .length,
                                                itemBuilder: (
                                                  BuildContext context,
                                                  int index,
                                                ) {
                                                  final bid =
                                                      controller
                                                          .driversList[index];
                                                  return RecentBidCard(
                                                    key: ValueKey(
                                                      bid.driverId,
                                                    ), // Use driverId as a unique key
                                                    driver: bid,
                                                    distance:
                                                        controller
                                                            .orderModel
                                                            .distance!,
                                                    distanceType:
                                                        controller
                                                            .orderModel
                                                            .distanceType!,
                                                  ).paddingOnly(left: 6.w);
                                                },
                                              );
                                        } else {
                                          return Constants.noResultfound.tr
                                              .toText(
                                                fontSize: 22,
                                                fontWeight: w400,
                                                textAlign: TextAlign.center,
                                                color:
                                                    AppColors.isDarkMode()
                                                        ? AppColors.whitePrimary
                                                        : AppColors.darkPrimary,
                                              );
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ).paddingSymmetric(horizontal: 10.w),
                            ),
                            // Current Trip
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Constants.currentTrip.tr.toText(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color:
                                      AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.darkPrimary,
                                ),
                                "${controller.orderModel.distance} ${controller.orderModel.distanceType}"
                                    .toText(
                                      fontSize: 16,
                                      fontWeight: w400,
                                      color: AppColors.greenPrimary,
                                    ),
                              ],
                            ).paddingSymmetric(
                              horizontal: 22.w,
                              vertical: 10.h,
                            ),
                            // Location Details
                            Container(
                              height: 138.h,
                              width: 390.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border:
                                    AppColors.isDarkMode()
                                        ? null
                                        : Border.all(
                                          color: AppColors.black.withValues(
                                            alpha: 0.1,
                                          ),
                                        ),
                                color:
                                    AppColors.isDarkMode()
                                        ? AppColors.darkSecondary
                                        : AppColors.greyPrimary.withValues(
                                          alpha: 0.2,
                                        ),
                              ),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 16.h,
                                  horizontal: 14.w,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    svgAssetImage(
                                      AppColors.isDarkMode()
                                          ? Images.iconDistanceLocation
                                          : Images.iconDistanceLocationLight,
                                    ).paddingOnly(top: 4.h),
                                    12.width,
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Constants.pickUp.tr.toText(
                                          fontSize: 10,
                                          fontWeight: w400,
                                          color:
                                              AppColors.isDarkMode()
                                                  ? AppColors.darkQuinary
                                                  : AppColors.black.withValues(
                                                    alpha: 0.5,
                                                  ),
                                        ),
                                        4.height,
                                        // Pickup Location
                                        SizedBox(
                                          width: 300.w,
                                          child: controller
                                              .orderModel
                                              .sourceLocationName
                                              ?.toText(
                                                fontSize: 14,
                                                fontWeight: w400,
                                                overflow: TextOverflow.ellipsis,
                                                color:
                                                    AppColors.isDarkMode()
                                                        ? AppColors.whitePrimary
                                                        : AppColors.darkPrimary,
                                              ),
                                        ),
                                        20.height,
                                        Constants.dropOff.tr.toText(
                                          fontSize: 10,
                                          fontWeight: w400,
                                          color:
                                              AppColors.isDarkMode()
                                                  ? AppColors.darkQuinary
                                                  : AppColors.black.withValues(
                                                    alpha: 0.5,
                                                  ),
                                        ),
                                        4.height,
                                        // Drop Off Location
                                        SizedBox(
                                          width: 300.w,
                                          child: controller
                                              .orderModel
                                              .destinationLocationName
                                              ?.toText(
                                                fontSize: 14,
                                                fontWeight: w400,
                                                overflow: TextOverflow.ellipsis,
                                                color:
                                                    AppColors.isDarkMode()
                                                        ? AppColors.whitePrimary
                                                        : AppColors.darkPrimary,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ).paddingSymmetric(horizontal: 10.w),
                            ),
                            // payment method
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Constants.paymentMethod.tr.toText(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color:
                                      AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.darkPrimary,
                                ),
                              ],
                            ).paddingSymmetric(
                              horizontal: 22.w,
                              vertical: 10.h,
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 16.h,
                                horizontal: 20.w,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.h),
                                border:
                                    AppColors.isDarkMode()
                                        ? null
                                        : Border.all(
                                          color: AppColors.black.withValues(
                                            alpha: 0.1,
                                          ),
                                        ),
                                color:
                                    AppColors.isDarkMode()
                                        ? AppColors.darkSecondary
                                        : AppColors.greyPrimary.withValues(
                                          alpha: 0.2,
                                        ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  svgAssetImage(
                                    controller.orderModel.paymentType ==
                                            StaticStrings.cashText
                                        ? Images.iconCashPayment
                                        : controller.orderModel.paymentType ==
                                            StaticStrings.applePay
                                        ? Images.iconApplePay
                                        : controller.orderModel.paymentType ==
                                            StaticStrings.googlePay
                                        ? Images.iconGooglePay
                                        : controller.orderModel.paymentType ==
                                            StaticStrings.cardText
                                        ? Images.iconCardPayment
                                        : Images.iconWalletPayment,
                                    height: 24.h,
                                    width: 24.h,
                                    color:
                                        AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.black,
                                  ),
                                  5.width,
                                  controller.orderModel.paymentType!.tr.toText(
                                    fontSize: 14,
                                    color:
                                        AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.darkPrimary,
                                    fontWeight: w400,
                                  ),
                                ],
                              ),
                            ).paddingSymmetric(horizontal: 16.w),
                            controller.orderModel.riderNote == null ||
                                    controller.orderModel.riderNote == ""
                                ? SizedBox()
                                : Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Constants.noteText.tr.toText(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color:
                                          AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                              : AppColors.darkPrimary,
                                    ),
                                  ],
                                ).paddingSymmetric(
                                  horizontal: 22.w,
                                  vertical: 10.h,
                                ),
                            controller.orderModel.riderNote == null ||
                                    controller.orderModel.riderNote == ""
                                ? SizedBox()
                                : SizedBox(
                                  width: screenWidth,
                                  child: controller.orderModel.riderNote
                                      ?.toText(
                                        fontSize: 12,
                                        fontWeight: w700,
                                        overflow: TextOverflow.visible,
                                        color:
                                            (AppColors.isDarkMode()
                                                ? AppColors.whitePrimary
                                                : AppColors.black),
                                      ),
                                ).paddingSymmetric(horizontal: 22.w),
                            20.height,
                          ],
                        ),
                      ),
                    ),
                    bottomNavigationBar: Container(
                      color:
                          AppColors.isDarkMode()
                              ? AppColors.black
                              : AppColors.whitePrimary,
                      child: BottomButton(
                        title: Constants.closeText,
                        buttonColor:
                            AppColors.isDarkMode()
                                ? AppColors.darkTertiary
                                : AppColors.greySecondary,
                        buttonTextColor:
                            AppColors.isDarkMode()
                                ? AppColors.whitePrimary
                                : AppColors.black,
                        borderColor:
                            (AppColors.isDarkMode()
                                ? AppColors.whitePrimary.withValues(alpha: 0.1)
                                : AppColors.black.withValues(alpha: 0.3)),
                        isShadow: true,
                        onTap: () => controller.closeOrder(),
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

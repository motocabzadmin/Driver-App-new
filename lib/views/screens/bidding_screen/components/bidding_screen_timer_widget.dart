import 'dart:async';

import 'package:driver/controllers/bidding_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/smooth_circular_progress.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BiddingScreenTimerWidget extends StatefulWidget {
  const BiddingScreenTimerWidget({super.key});

  @override
  State<BiddingScreenTimerWidget> createState() =>
      _BiddingScreenTimerWidgetState();
}

class _BiddingScreenTimerWidgetState extends State<BiddingScreenTimerWidget>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  final biddingController = Get.find<BiddingController>();

  @override
  void initState() {
    _startTimer();
    _initializeAnimationController();
    super.initState();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  void _initializeAnimationController() {
    biddingController.timerController = AnimationController(
      vsync: this,
      duration: Duration(seconds: Constants.totalTimer),
    )..addListener(() {
        setState(() {});
        debugPrint(
            "timerControllerValue : ${biddingController.timerController?.value}");
      });
    if (biddingController.inBiddingScreen) {
      biddingController.timerController?.forward();
    }
  }

  @override
  void dispose() {
    _timer!.cancel();
    biddingController.timerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BiddingController>(
      id: 'timer',
      builder: (controller) {
        return
            // controller.currentUserBided == false &&
            //         controller.alreadyUserBided &&
            //         controller.bidingUserModel.id != null &&
            // controller.orderModel.leastCurrentBid!.driverId != null &&
            controller.orderModel.leastCurrentBid!.driverId !=
                        controller.driverUserModel.id! &&
                    (controller.timeCountInSeconds() <= Constants.totalTimer &&
                        controller.timeCountInSeconds() >
                            Constants.biddingStartTimer) &&
                    controller.isBiddedNow
                ? Stack(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            height: 170.h,
                            width: 170.h,
                            decoration: BoxDecoration(
                              color: AppColors.redPrimary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(
                            height: 170.h,
                            width: 170.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 32.h,
                              color: AppColors.redPrimary,
                              backgroundColor:
                                  AppColors.redPrimary.withValues(alpha: 0.5),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.redPrimary),
                              value: 0,
                            ),
                          ),
                          Constants.outBid.tr.toText(
                            fontSize: 24,
                            fontWeight: w400,
                            color: AppColors.whitePrimary,
                          ),
                        ],
                      ).paddingOnly(top: 54.h),
                    ],
                  )
                : controller.timeCountInSeconds() > 0
                    ? Stack(
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                height: 180.h,
                                width: 180.h,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                              ),
                              SmoothCircularProgress(
                                // duration: Constants.totalTimer,
                                height: 180.h,
                                width: 180.h,
                              ),
                              Wrap(
                                direction: Axis.vertical,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 120.w,
                                    child:
                                        (controller.bidingUserModel.fullName ??
                                                "")
                                            .toText(
                                      fontSize: 16,
                                      fontWeight: w400,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      color: AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.black
                                              .withValues(alpha: 0.7),
                                    ),
                                  ),
                                  10.height,
                                  Container(
                                    width: 100.w,
                                    height: 1.h,
                                    color: (AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.black)
                                        .withValues(alpha: 0.1),
                                  ).paddingSymmetric(horizontal: 40.w),
                                  // Current Bid Value
                                  currencyString(
                                          "${controller.orderModel.currentBiddingAmount?.toStringAsFixed(0)}")
                                      .toText(
                                        fontSize: 28,
                                        fontWeight: w700,
                                        color: AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.black,
                                      )
                                      .paddingSymmetric(vertical: 10.h),
                                  // Timer Seconds
                                  Row(
                                    children: [
                                      "${controller.timeCountInSeconds()}"
                                          .toText(
                                        fontSize: 16,
                                        fontWeight: w400,
                                        color: AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.black,
                                      ),
                                      "s".toText(
                                        fontSize: 12,
                                        fontWeight: w400,
                                        color: AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.black,
                                      ),
                                    ],
                                  ).paddingOnly(bottom: 10.h),
                                ],
                              ),
                            ],
                          ).paddingOnly(top: 54.h),
                        ],
                      )
                    : (controller.orderModel.leastCurrentBid!.driverId ==
                                controller.driverUserModel.id) &&
                            controller.isLoading == false
                        ? Stack(
                            children: [
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    height: 170.h,
                                    width: 170.h,
                                    decoration: BoxDecoration(
                                      color: AppColors.greenPrimary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 170.h,
                                    width: 170.h,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 32.h,
                                      color: AppColors.greenPrimary,
                                      backgroundColor: AppColors.greenPrimary,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          AppColors.greenPrimary),
                                      value: 0,
                                    ),
                                  ),
                                  Constants.congratulationsText.tr.toText(
                                    fontSize: 24,
                                    fontWeight: w400,
                                    color: AppColors.whitePrimary,
                                  ),
                                ],
                              ).paddingOnly(top: 54.h)
                            ],
                          )
                        : controller.isLoading == false
                            ? SizedBox(
                                height: 170.h,
                                width: 170.h,
                                child: Constants.anotherDriverWonTheBid.tr
                                    .toText(
                                      fontSize: 24,
                                      fontWeight: w700,
                                      overflow: TextOverflow.visible,
                                      textAlign: TextAlign.center,
                                      color: AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.black,
                                    )
                                    .center,
                              )
                            : Stack(
                                children: [
                                  Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Container(
                                        height: 170.h,
                                        width: 170.h,
                                        decoration: BoxDecoration(
                                          color: AppColors.greenPrimary,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      SizedBox(
                                        height: 170.h,
                                        width: 170.h,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 32.h,
                                          color: AppColors.greenPrimary,
                                          backgroundColor:
                                              AppColors.greenPrimary,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  AppColors.greenPrimary),
                                          value: 0,
                                        ),
                                      ),
                                      Constants.bidProcessing.tr.toText(
                                        fontSize: 24,
                                        fontWeight: w400,
                                        color: AppColors.whitePrimary,
                                      ),
                                    ],
                                  ).paddingOnly(top: 54.h)
                                ],
                              );
      },
    );
  }
}

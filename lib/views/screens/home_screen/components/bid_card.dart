import 'dart:async';

import 'package:driver/controllers/home_controller.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/widgets/custom_divider.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BidCard extends StatefulWidget {
  const BidCard({
    super.key,
    required this.order,
    required this.onTimerComplete,
    required this.addAmount,
    required this.minusAmount,
    required this.bid,
  });
  final NewOrderModel order;
  final VoidCallback onTimerComplete;
  final VoidCallback addAmount;
  final VoidCallback minusAmount;
  final VoidCallback bid;

  @override
  State<BidCard> createState() => _BidCardState();
}

class _BidCardState extends State<BidCard> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // _startTimer();
  }

  // ignore: unused_element
  void _startTimer() {
    final controller = Get.find<HomeController>();
    Get.put(controller);
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (mounted) {
        if (widget.order.totalTime! > 0) {
          widget.order.totalTime = widget.order.totalTime! - 1;
        } else {
          _timer?.cancel();
          widget.onTimerComplete();
        }
        controller.update(['order_${widget.order.id}']);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      id: 'order_${widget.order.id}', // Bind to specific ID
      builder: (controller) {
        Get.put(controller);
        return Container(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          decoration: BoxDecoration(
              color: AppColors.isDarkMode()
                  ? AppColors.darkTertiary
                  : AppColors.whitePrimary,
              borderRadius: BorderRadius.circular(20.w),
              border: Border.all(
                  color: AppColors.isDarkMode()
                      ? AppColors.greyQuaternary.withValues(alpha: 0.4)
                      : AppColors.black.withValues(alpha: 0.1))),
          child: Column(
            children: [
              // Bid type Widget
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  ((widget.order.orderType == StaticStrings.flexText &&
                              widget.order.isDriverOffer == true)
                          ? Constants.placeYourOffer.tr
                          : currencyString("${widget.order.offerRate}"))
                      .toText(
                    color: AppColors.isDarkMode()
                        ? AppColors.greyQuaternary
                        : AppColors.darkQuaternary,
                    fontSize: 22,
                    fontWeight: w700,
                  ),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(33),
                      color: AppColors.greenPrimary,
                    ),
                    child: (widget.order.orderType == StaticStrings.instantText
                            ? Constants.instantText.tr
                            : widget.order.orderType ==
                                    StaticStrings.automaticText
                                ? Constants.automaticText.tr
                                : widget.order.orderType ==
                                        StaticStrings.flexText
                                    ? Constants.flexText.tr
                                    : '')
                        .toText(
                      color: AppColors.whitePrimary,
                      fontSize: 16,
                      fontWeight: w400,
                    ),
                  ),
                ],
              ).paddingSymmetric(horizontal: 16.w),
              CustomDivider().paddingSymmetric(vertical: 16.h),
              // Location Currrency Distance Widget
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Location Widget
                  SizedBox(
                    height: 90.h,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        svgAssetImage(AppColors.isDarkMode()
                            ? Images.iconDistanceLocation
                            : Images.iconDistanceLocationLight),
                        10.width,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Pickup Location
                            SizedBox(
                              width: 250.w,
                              child: widget.order.sourceLocationName?.toText(
                                fontSize: 15,
                                fontWeight: w400,
                                overflow: TextOverflow.ellipsis,
                                color: AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.darkPrimary,
                              ),
                            ),
                            // Drop Off Location
                            SizedBox(
                              width: 250.w,
                              child:
                                  widget.order.destinationLocationName?.toText(
                                fontSize: 15,
                                fontWeight: w400,
                                overflow: TextOverflow.ellipsis,
                                color: AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.darkPrimary,
                              ),
                            ),
                          ],
                        ).paddingSymmetric(vertical: 4.h)
                      ],
                    ),
                  ),
                  const Spacer(),
                  // Currrency & Distance Widget
                  SizedBox(
                    height: 95.h,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // (widget.order.orderType == StaticStrings.flexText
                            //         ? Constants.ridersOffer
                            //         : widget.order.orderType ==
                            //                 StaticStrings.instantText
                            //             ? Constants.fareText
                            //             : Constants.currentBid)
                            Constants.pickUp.tr.toText(
                                color: (AppColors.isDarkMode()
                                        ? AppColors.whitePrimary
                                        : AppColors.darkPrimary)
                                    .withValues(alpha: 0.6)),
                            2.height,
                            Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30.w),
                                  color: AppColors.greenPrimary.withValues(
                                      alpha:
                                          AppColors.isDarkMode() ? 0.4 : 0.1),
                                  border: Border.all(
                                      color: (AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                              .withValues(alpha: 0.6)
                                          : AppColors.black
                                              .withValues(alpha: 0.1)))),
                              child: controller
                                  .getUserDistanceFromDriver(
                                      widget.order.sourceLocationLAtLng!,
                                      widget.order.distanceType ?? "Km")
                                  // ((widget.order.orderType ==
                                  //                 StaticStrings.flexText &&
                                  //             widget.order.isDriverOffer == true)
                                  //         ? Constants.openText.tr
                                  //         : currencyString(
                                  //             "${widget.order.offerRate}"))
                                  .toText(
                                    fontSize: 14,
                                    fontWeight: w600,
                                    color: AppColors.isDarkMode()
                                        ? AppColors.whitePrimary
                                        : AppColors.darkPrimary,
                                  )
                                  .center
                                  .paddingSymmetric(
                                      horizontal: 10.w, vertical: 2.h),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Constants.distance.tr.toText(
                                color: (AppColors.isDarkMode()
                                        ? AppColors.whitePrimary
                                        : AppColors.darkPrimary)
                                    .withValues(alpha: 0.6)),
                            2.height,
                            Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30.w),
                                  color: AppColors.greenPrimary.withValues(
                                      alpha:
                                          AppColors.isDarkMode() ? 0.4 : 0.1),
                                  border: Border.all(
                                      color: (AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                              .withValues(alpha: 0.6)
                                          : AppColors.black
                                              .withValues(alpha: 0.1)))),
                              child:
                                  "${widget.order.distance} ${widget.order.distanceType}"
                                      .toText(
                                        fontSize: 14,
                                        fontWeight: w600,
                                        color: AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.darkPrimary,
                                      )
                                      .center
                                      .paddingSymmetric(
                                          horizontal: 10.w, vertical: 2.h),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ).paddingSymmetric(horizontal: 16.w),
              // Payment type wiidget
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      svgAssetImage(
                        widget.order.paymentType == StaticStrings.cashText
                            ? Images.iconCardPayment
                            : widget.order.paymentType == StaticStrings.applePay
                                ? Images.iconApplePay
                                : widget.order.paymentType ==
                                        StaticStrings.googlePay
                                    ? Images.iconGooglePay
                                    : widget.order.paymentType ==
                                            StaticStrings.cardText
                                        ? Images.iconCardPayment
                                        : Images.iconWalletPayment,
                        height: 24.h,
                        width: 24.h,
                        color: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.black,
                      ),
                      5.width,
                      widget.order.paymentType!.tr.toText(
                        fontSize: 14,
                        color: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.darkPrimary,
                        fontWeight: w400,
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 150.w,
                    child: widget.order.riderNote?.toText(
                      fontSize: 12,
                      fontWeight: w400,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                      color: (AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.black),
                    ),
                  ),
                ],
              ).paddingSymmetric(horizontal: 16.w, vertical: 12.h),
              // Buttons
              Row(
                children: [
                  widget.order.orderType == StaticStrings.instantText
                      ? GreenPrimaryButton(
                          height: 40.h,
                          buttonName:
                              "${Constants.acceptText.tr} ${currencyString(widget.order.offerRate ?? '')}",
                          onPressed: () => controller
                              .acceptInstantBid(widget.order)).expanded
                      : widget.order.orderType == StaticStrings.flexText
                          ? (widget.order.isDriverOffer == true
                              ? FlexButton(
                                  buttonName: Constants.makeAnOffer.tr,
                                  height: 40.h,
                                  onPressed: () =>
                                      controller.goToDriverNegotiationScreen(
                                          widget.order)).expanded
                              : FlexButton(
                                  buttonName:
                                      "${Constants.acceptText.tr} ${currencyString(widget.order.offerRate ?? '')} ${Constants.orCounter.tr}",
                                  height: 40.h,
                                  onPressed: () =>
                                      controller.goToDriverNegotiationScreen(
                                          widget.order)).expanded)
                          :
                          // Bidding Button
                          Container(
                              height: 40.h,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 3.w, vertical: 5.h),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50.h),
                                color: AppColors.isDarkMode()
                                    ? AppColors.darkQuaternary
                                    : AppColors.greenPrimary
                                        .withValues(alpha: 0.1),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                          height: 30.w,
                                          width: 30.w,
                                          decoration: BoxDecoration(
                                              color: AppColors.isDarkMode()
                                                  ? AppColors.black
                                                  : AppColors.transparent,
                                              border: Border.all(
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.greySecondary
                                                        .withValues(alpha: 0.6)
                                                    : AppColors.greenPrimary,
                                              ),
                                              shape: BoxShape.circle),
                                          child: svgAssetImage(
                                            Images.iconMinus,
                                            color: AppColors.isDarkMode()
                                                ? AppColors.whitePrimary
                                                : AppColors.greenPrimary,
                                          ).center.paddingAll(8.h))
                                      .onPress(widget.minusAmount),
                                  "${Constants.bidText.tr.toUpperCase()} (${controller.getBidAmount(widget.order)} )"
                                      .toText(
                                        color: AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.darkPrimary,
                                        fontSize: 14,
                                      )
                                      .center
                                      .onPress(widget.bid)
                                      .expanded,
                                  Container(
                                    height: 30.w,
                                    width: 30.w,
                                    decoration: BoxDecoration(
                                        color: AppColors.isDarkMode()
                                            ? AppColors.black
                                            : AppColors.transparent,
                                        border: Border.all(
                                          color: AppColors.isDarkMode()
                                              ? AppColors.greySecondary
                                                  .withValues(alpha: 0.6)
                                              : AppColors.greenPrimary,
                                        ),
                                        shape: BoxShape.circle),
                                    child: svgAssetImage(
                                      Images.iconPlus,
                                      color: AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.greenPrimary,
                                    ).center.paddingAll(8.h),
                                  ).onPress(widget.addAmount),
                                ],
                              ),
                            ).expanded,
                  10.width,
                  Container(
                    height: 44.h,
                    width: 44.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.isDarkMode()
                          ? AppColors.black
                          : AppColors.greenPrimary,
                    ),
                    child:
                        "${(Constants.totalTimer - DateTime.now().difference(widget.order.leastCurrentBid!.updatedAt!.toDate()).inSeconds)}s"
                            .toText(
                              fontSize: 20,
                              fontWeight: w400,
                              color: AppColors.isDarkMode()
                                  ? AppColors.greenPrimary
                                  : AppColors.whitePrimary,
                            )
                            .paddingAll(2)
                            .center,
                  ),
                ],
              ).paddingSymmetric(horizontal: 16.w),
            ],
          ),
        ).paddingSymmetric(horizontal: 16.w);
      },
    );
  }
}

import 'dart:async';

import 'package:driver/controllers/driver_negotiation_controller.dart';
import 'package:driver/helper/debouncer.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/screens/driver_negotiation_screen/components/customer_card.dart';
import 'package:driver/views/widgets/bottom_button.dart';
import 'package:driver/views/widgets/custom_divider.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:driver/views/widgets/smooth_linear_progress.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class DriverNegotiationScreen extends StatefulWidget {
  const DriverNegotiationScreen({super.key});

  @override
  State<DriverNegotiationScreen> createState() =>
      _DriverNegotiationScreenState();
}

class _DriverNegotiationScreenState extends State<DriverNegotiationScreen>
    with WidgetsBindingObserver {
  DriverNegotiationController? driverNegotiationController;
  Timer? timer;
  DeBouncer debouncer = DeBouncer(milliseconds: 500);
  startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (newTimer) {
      setState(() {});
      if (driverNegotiationController != null) {
        if ((driverNegotiationController!.timeCountInSeconds() <= 0)) {
          debouncer.run(() {
            if (((driverNegotiationController!.orderModel.driverId != null &&
                    driverNegotiationController!.orderModel.driverId !=
                        driverNegotiationController!.driverUserModel.id)) &&
                driverNegotiationController!.isLoading != true) {
              Future.delayed(
                  Duration.zero,
                  () =>
                      driverNegotiationController!.closeOrder(isDecline: true));
            } else {
              Future.delayed(
                  Duration.zero,
                  () =>
                      driverNegotiationController!.closeOrder(isDecline: true));
            }
          });
        }
      }
      // update();
    });
  }

  @override
  void dispose() {
    timer!.cancel();
    if (driverNegotiationController?.timerController != null) {
      driverNegotiationController!.isOrderClosed = null;
      if (driverNegotiationController!.timerController!.isAnimating ||
          driverNegotiationController!.timerController!.status !=
              AnimationStatus.dismissed) {
        driverNegotiationController!.timerController?.stop();
      }
      driverNegotiationController!.timerController?.dispose();
      driverNegotiationController!.timerController =
          null; // Set to null after disposing
    }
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
    // driverNegotiationController!.disposeScreen();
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
      Get.offAllNamed(RouterHelper.homeScreen);
    } else if (state == AppLifecycleState.inactive) {
      // disposeScreen();
      debugPrint("App : is inactive");
    } else if (state == AppLifecycleState.detached) {
      disposeScreen();
      debugPrint("App : is detached");
      Get.offAllNamed(RouterHelper.homeScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<DriverNegotiationController>(
        init: DriverNegotiationController(),
        builder: (controller) {
          driverNegotiationController = controller;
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
                      height: screenHeight * 0.2,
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
                    backgroundColor: AppColors.transparent,
                    appBar: AppBar(
                      title: Constants.driverNegotiation.tr.toText(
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
                              left: 20.w, top: 10.h, bottom: 10.h, right: 20.w)
                          .onPress(() => controller.closeOrder()),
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
                        width: screenWidth,
                        decoration: BoxDecoration(
                          color: AppColors.isDarkMode()
                              ? AppColors.black
                              : AppColors.whitePrimary,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(40),
                            topLeft: Radius.circular(40),
                          ),
                        ),
                        child: Stack(
                          children: [
                            Column(
                              children: [
                                20.height,
                                // Timer widget
                                Container(
                                  width: screenWidth,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 20.w, vertical: 20.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.isDarkMode()
                                        ? AppColors.darkTertiary
                                        : null,
                                    border: AppColors.isDarkMode()
                                        ? null
                                        : Border.all(
                                            color: AppColors.greyPrimary),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    children: <Widget>[
                                      controller.orderModel.isDriverOffer ==
                                                  false ||
                                              controller.driverBid
                                                      .isCustomerBidding ==
                                                  true
                                          ? FlexAcceptButton(
                                              buttonNameWidget: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: <Widget>[
                                                  Constants.acceptText.tr
                                                      .toText(
                                                    fontSize: 24,
                                                    fontWeight: w400,
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors
                                                                .whitePrimary
                                                            : AppColors.black,
                                                  ),
                                                  " ${currencyStringInInteger(controller.getAcceptRideAmount())} "
                                                      .toText(
                                                    fontSize: 24,
                                                    fontWeight: w600,
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors
                                                                .whitePrimary
                                                            : AppColors.black,
                                                  ),
                                                  Constants.offer.tr.toText(
                                                    fontSize: 24,
                                                    fontWeight: w400,
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors
                                                                .whitePrimary
                                                            : AppColors.black,
                                                  ),
                                                ],
                                              ),
                                              onPressed: () => controller
                                                  .acceptCustomerOffer())
                                          : Container(
                                              height: 65.h,
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 8.h),
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.black
                                                    : AppColors.greyTertiary,
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                              ),
                                              child: Column(
                                                children: <Widget>[
                                                  Constants.ridersOffer.tr
                                                      .toText(
                                                    fontSize: 10,
                                                    fontWeight: w400,
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors
                                                                .greyQuaternary
                                                            : AppColors
                                                                .darkQuinary,
                                                  ),
                                                  Constants.openText.tr.toText(
                                                    fontSize: 22,
                                                    fontWeight: w400,
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors
                                                                .whitePrimary
                                                            : AppColors.black,
                                                  ),
                                                ],
                                              ),
                                            ),
                                      40.height,
                                      SmoothLinearProgress(),
                                      10.height,
                                      controller.orderModel.driverBidsList?.any(
                                                  (element) =>
                                                      element.driverId ==
                                                      controller.driverBid
                                                          .driverId) ??
                                              false
                                          ? Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: <Widget>[
                                                Constants.yourOffer.tr.toText(
                                                  fontSize: 16,
                                                  fontWeight: w400,
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.whitePrimary
                                                      : AppColors
                                                          .darkQuaternary,
                                                ),
                                                currencyStringInInteger(
                                                        controller
                                                            .driverBid.bidAmount
                                                            .toString())
                                                    .toText(
                                                  fontSize: 16,
                                                  fontWeight: w600,
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.whitePrimary
                                                      : AppColors
                                                          .darkQuaternary,
                                                ),
                                              ],
                                            ).paddingOnly(top: 20.h)
                                          : SizedBox(),
                                    ],
                                  ),
                                ),
                                20.height,
                                // place your offer
                                Container(
                                  width: screenWidth,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 20.w, vertical: 20.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.isDarkMode()
                                        ? AppColors.darkTertiary
                                        : null,
                                    border: AppColors.isDarkMode()
                                        ? null
                                        : Border.all(
                                            color: AppColors.greyPrimary),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    children: <Widget>[
                                      (controller.orderModel.isDriverOffer ==
                                                      false ||
                                                  controller.driverBid
                                                          .isCustomerBidding ==
                                                      true
                                              ? Constants.makeCounterOffer
                                              : Constants.placeYourOffer)
                                          .tr
                                          .toText(
                                            fontSize: 14,
                                            fontWeight: w400,
                                            color: AppColors.isDarkMode()
                                                ? AppColors.greyQuaternary
                                                : AppColors.darkQuinary,
                                          ),
                                      20.height,
                                      SizedBox(
                                        width: screenWidth * 0.8,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            // Minus
                                            Container(
                                              height: 44.h,
                                              width: 44.h,
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                        .withValues(alpha: 0.1)
                                                    : AppColors.greyPrimary,
                                                border: Border.all(
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors
                                                                .whitePrimary
                                                                .withValues(
                                                                    alpha: 0.1)
                                                            : AppColors
                                                                .greyPrimary),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: svgAssetImage(
                                                Images.iconMinus,
                                                height: 18.w,
                                                width: 18.w,
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                    : AppColors.black,
                                              ),
                                            ).onPress(
                                                () => controller.minusAmount()),
                                            20.width,
                                            // Aomount
                                            SizedBox(
                                              width: screenWidth * 0.5,
                                              child: currencyStringInInteger(
                                                      controller.selectedAmount)
                                                  .toText(
                                                fontSize: 40,
                                                fontWeight: w600,
                                                textAlign: TextAlign.center,
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                    : AppColors.black,
                                              ),
                                            ).onPress(() =>
                                                controller.openAmountDialog()),
                                            20.width,
                                            // Plus
                                            Container(
                                              height: 44.h,
                                              width: 44.h,
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                        .withValues(alpha: 0.1)
                                                    : AppColors.greyPrimary,
                                                border: Border.all(
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors
                                                                .whitePrimary
                                                                .withValues(
                                                                    alpha: 0.1)
                                                            : AppColors
                                                                .greyPrimary),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: svgAssetImage(
                                                Images.iconPlus,
                                                height: 18.w,
                                                width: 18.w,
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                    : AppColors.black,
                                              ),
                                            ).onPress(
                                                () => controller.addAmount()),
                                          ],
                                        ),
                                      ),
                                      ListDivider()
                                          .paddingSymmetric(vertical: 10.h),
                                      GreenPrimaryButton(
                                          buttonName: (controller.orderModel
                                                          .isDriverOffer ==
                                                      false ||
                                                  controller.driverBid
                                                          .isCustomerBidding ==
                                                      true)
                                              ? Constants.counterText.tr
                                              : Constants.submit.tr,
                                          radius: 20,
                                          height: 40.h,
                                          borderColor: AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                                  .withValues(alpha: 0.3)
                                              : AppColors.black
                                                  .withValues(alpha: 0.2),
                                          buttonColor: AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                                  .withValues(alpha: 0.1)
                                              : AppColors
                                                  .quickSelectButtonBackgroundColor,
                                          buttonTextColor:
                                              AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors.black,
                                          onPressed: () {
                                            // Submit Request
                                            controller.submitOffer();
                                          }),
                                    ],
                                  ),
                                ),
                                20.height,
                                // Customer & Location Detail Widgets
                                Container(
                                  width: screenWidth,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 20.w, vertical: 20.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.isDarkMode()
                                        ? AppColors.darkTertiary
                                        : null,
                                    border: AppColors.isDarkMode()
                                        ? null
                                        : Border.all(
                                            color: AppColors.greyPrimary),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    children: <Widget>[
                                      CustomerCard(
                                        imageString: controller
                                                .bidingUserModel.profilePic ??
                                            "",
                                        fullName: controller
                                                .bidingUserModel.fullName ??
                                            Constants.anonymous.tr,
                                        rating: controller
                                                .bidingUserModel.reviewsSum ??
                                            0.0,
                                        // It Must be 0-5 in between
                                        rideCount: controller
                                                .bidingUserModel.reviewsCount ??
                                            0,
                                      ),
                                      ListDivider()
                                          .paddingSymmetric(vertical: 10.h),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Constants.estDuration.tr.toText(
                                                fontSize: 14,
                                                fontWeight: w400,
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.greyQuaternary
                                                    : AppColors.greyQuaternary,
                                              ),
                                              5.height,
                                              // Estimated Duration
                                              "${controller.orderModel.estRideDuration}"
                                                  .toText(
                                                fontSize: 18,
                                                fontWeight: w600,
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                    : AppColors.black,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Constants.distance.tr.toText(
                                                fontSize: 14,
                                                fontWeight: w400,
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.greyQuaternary
                                                    : AppColors.greyQuaternary,
                                              ),
                                              5.height,
                                              // Distance
                                              "${controller.orderModel.distance} ${controller.orderModel.distanceType}"
                                                  .toText(
                                                fontSize: 18,
                                                fontWeight: w600,
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                    : AppColors.black,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      20.height,
                                      // Location Widget
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          svgAssetImage(AppColors.isDarkMode()
                                                  ? Images.iconDistanceLocation
                                                  : Images
                                                      .iconDistanceLocationLight)
                                              .paddingOnly(top: 4.h),
                                          12.width,
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Constants.pickUp.tr.toText(
                                                fontSize: 10,
                                                fontWeight: w400,
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                        .withValues(alpha: 0.7)
                                                    : AppColors.darkQuinary,
                                              ),
                                              4.height,
                                              // Pickup Location
                                              SizedBox(
                                                width: screenWidth * 0.7,
                                                child: (controller.orderModel
                                                            .sourceLocationName ??
                                                        "-")
                                                    .toText(
                                                  fontSize: 14,
                                                  fontWeight: w400,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.whitePrimary
                                                      : AppColors.darkPrimary,
                                                ),
                                              ),
                                              25.height,
                                              Constants.dropOff.tr.toText(
                                                fontSize: 10,
                                                fontWeight: w400,
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                        .withValues(alpha: 0.7)
                                                    : AppColors.darkQuinary,
                                              ),
                                              4.height,
                                              // Drop Off Location
                                              SizedBox(
                                                width: screenWidth * 0.7,
                                                child: (controller.orderModel
                                                            .destinationLocationName ??
                                                        "-")
                                                    .toText(
                                                  fontSize: 14,
                                                  fontWeight: w400,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.whitePrimary
                                                      : AppColors.darkPrimary,
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                      10.height,
                                      // payment method
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Constants.paymentMethod.tr.toText(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors.darkPrimary),
                                        ],
                                      ).paddingSymmetric(vertical: 10.h),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          svgAssetImage(
                                              controller.orderModel
                                                          .paymentType ==
                                                      StaticStrings.cashText
                                                  ? Images.iconCashPayment
                                                  : controller.orderModel
                                                              .paymentType ==
                                                          StaticStrings.applePay
                                                      ? Images.iconApplePay
                                                      : controller.orderModel
                                                                  .paymentType ==
                                                              StaticStrings
                                                                  .googlePay
                                                          ? Images.iconGooglePay
                                                          : controller.orderModel
                                                                      .paymentType ==
                                                                  StaticStrings
                                                                      .cardText
                                                              ? Images
                                                                  .iconCardPayment
                                                              : Images
                                                                  .iconWalletPayment,
                                              height: 24.h,
                                              width: 24.h,
                                              color: AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors.black),
                                          5.width,
                                          (controller.orderModel.paymentType
                                                      ?.tr ??
                                                  "")
                                              .toText(
                                            fontSize: 14,
                                            color: AppColors.isDarkMode()
                                                ? AppColors.whitePrimary
                                                : AppColors.darkPrimary,
                                            fontWeight: w400,
                                          ),
                                        ],
                                      ),
                                      10.height,
                                      controller.orderModel.riderNote == null ||
                                              controller.orderModel.riderNote ==
                                                  ""
                                          ? SizedBox()
                                          : Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Constants.noteText.tr.toText(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w400,
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors
                                                                .whitePrimary
                                                            : AppColors
                                                                .darkPrimary),
                                              ],
                                            ).paddingSymmetric(vertical: 10.h),
                                      controller.orderModel.riderNote == null ||
                                              controller.orderModel.riderNote ==
                                                  ""
                                          ? SizedBox()
                                          : SizedBox(
                                              width: screenWidth,
                                              child: controller
                                                  .orderModel.riderNote
                                                  ?.toText(
                                                fontSize: 12,
                                                fontWeight: w700,
                                                overflow: TextOverflow.visible,
                                                color: (AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                    : AppColors.black),
                                              ),
                                            ),
                                    ],
                                  ),
                                ),
                                20.height,
                              ],
                            ).paddingSymmetric(horizontal: 20.w),
                            controller.driverBid.isCustomerBidding == true
                                ? Positioned(
                                    left: 15,
                                    top: 15,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 10.w, vertical: 6.h),
                                      decoration: BoxDecoration(
                                        color: AppColors.isDarkMode()
                                            ? AppColors.green
                                            : AppColors.greenQuaternary,
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color: AppColors.whitePrimary
                                              .withValues(alpha: 0.1),
                                        ),
                                        boxShadow: <BoxShadow>[
                                          BoxShadow(
                                            // blurRadius: 107,
                                            blurStyle: BlurStyle.solid,
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        children: <Widget>[
                                          svgAssetImage(
                                              Images.iconCounterRider),
                                          4.width,
                                          Constants.riderHasCountered.tr.toText(
                                            fontSize: 12,
                                            color: AppColors.whitePrimary,
                                            fontWeight: w400,
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                : SizedBox()
                          ],
                        ),
                      ),
                    ),
                    bottomNavigationBar: Container(
                      color: AppColors.isDarkMode()
                          ? AppColors.black
                          : AppColors.whitePrimary,
                      child: BottomButton(
                        title: Constants.closeText,
                        buttonColor: AppColors.isDarkMode()
                            ? AppColors.darkTertiary
                            : AppColors.greySecondary,
                        buttonTextColor: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.black,
                        borderColor: (AppColors.isDarkMode()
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

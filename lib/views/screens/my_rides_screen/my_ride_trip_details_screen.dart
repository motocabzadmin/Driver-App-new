import 'package:driver/controllers/my_ride_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/date_and_time_formate.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/screens/my_rides_screen/components/ride_detail_history_tile.dart';
import 'package:driver/views/screens/my_rides_screen/components/trip_detail_map_widget.dart';
import 'package:driver/views/widgets/add_rating_widget.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:driver/views/widgets/rating_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class MyRideTripDetailsScreen extends StatelessWidget {
  const MyRideTripDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MyRideController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<MyRideController>(
        builder: (_) {
          return SafeArea(
            top: false,
            child: PopScope(
              onPopInvokedWithResult: (didPop, result) =>
                  controller.resetSelectedOrder(),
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
                              ? AppColors.darkPrimary
                              : AppColors.whitePrimary),
                    ),
                  ),
                  Scaffold(
                    backgroundColor: AppColors.transparent,
                    appBar: DrawerAppBar(
                      title: Constants.tripDetails,
                      isBack: true,
                    ),
                    // NameAppBar(name: ),
                    body: SingleChildScrollView(
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.isDarkMode()
                              ? AppColors.darkPrimary
                              : AppColors.whitePrimary,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(33),
                            topRight: Radius.circular(33),
                          ),
                        ),
                        child: Column(
                          children: [
                            20.height,
                            ClipRRect(
                              borderRadius: BorderRadius.circular(
                                8,
                              ),
                              child: SizedBox(
                                height: 173.h,
                                child: TripDetailMapWidget(
                                    myRideController: controller),
                              ),
                            ),
                            8.height,
                            // Location
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 16.h, horizontal: 14.w),
                              decoration: BoxDecoration(
                                color: AppColors.isDarkMode()
                                    ? AppColors.darkSecondary
                                    : AppColors.whitePrimary,
                                border: AppColors.isDarkMode()
                                    ? null
                                    : Border.all(
                                        color: AppColors.black
                                            .withValues(alpha: 0.1)),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  svgAssetImage(AppColors.isDarkMode()
                                          ? Images.iconDistanceLocation
                                          : Images.iconDistanceLocationLight)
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
                                            ? AppColors.darkQuinary
                                            : AppColors.black
                                                .withValues(alpha: 0.5),
                                      ),
                                      4.height,
                                      // Pickup Location
                                      SizedBox(
                                        width: 270.w,
                                        child: controller
                                            .selectedOrder.sourceLocationName
                                            ?.toText(
                                          fontSize: 14,
                                          fontWeight: w400,
                                          overflow: TextOverflow.ellipsis,
                                          color: AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                              : AppColors.darkPrimary,
                                        ),
                                      ),
                                      20.height,
                                      Constants.dropOff.tr.toText(
                                        fontSize: 10,
                                        fontWeight: w400,
                                        color: AppColors.isDarkMode()
                                            ? AppColors.darkQuinary
                                            : AppColors.black
                                                .withValues(alpha: 0.5),
                                      ),
                                      4.height,
                                      // Drop Off Location
                                      SizedBox(
                                        width: 270.w,
                                        child: controller.selectedOrder
                                            .destinationLocationName
                                            ?.toText(
                                          fontSize: 14,
                                          fontWeight: w400,
                                          overflow: TextOverflow.ellipsis,
                                          color: AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                              : AppColors.darkPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 5.w, vertical: 2.h),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: controller
                                                    .selectedOrder.status ==
                                                StaticStrings.completedText
                                            ? AppColors.greyQuaternary
                                            : controller.selectedOrder.status ==
                                                    StaticStrings.inProgress
                                                ? AppColors.greenPrimary
                                                : AppColors.redPrimary,
                                        borderRadius: BorderRadius.circular(5)),
                                    child: (controller.selectedOrder.status ==
                                                StaticStrings.inProgress
                                            ? Constants.activeText.tr
                                            : controller.selectedOrder.status ==
                                                    StaticStrings.completedText
                                                ? Constants.completedText.tr
                                                : controller.selectedOrder
                                                            .status ==
                                                        StaticStrings
                                                            .cancelledText
                                                    ? Constants.cancelledText.tr
                                                    : controller.selectedOrder
                                                            .status ??
                                                        "-")
                                        .tr
                                        .toText(
                                          fontSize: 10,
                                          color: controller
                                                      .selectedOrder.status ==
                                                  StaticStrings.completedText
                                              ? AppColors.darkPrimary
                                              : AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors.darkPrimary,
                                          fontWeight: w400,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            5.height,
                            // User
                            Container(
                              height: 100.h,
                              decoration: BoxDecoration(
                                border: AppColors.isDarkMode()
                                    ? null
                                    : Border.all(
                                        color: AppColors.black
                                            .withValues(alpha: 0.1)),
                                color: AppColors.isDarkMode()
                                    ? AppColors.darkSecondary
                                    : AppColors.whitePrimary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Stack(
                                children: [
                                  Align(
                                    alignment: Alignment.topRight,
                                    child: Container(
                                      height: 130.h,
                                      width: 160.w,
                                      decoration: BoxDecoration(
                                          image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: AssetImage(AppColors.isDarkMode()
                                            ? Images.topUpBackgroundimage
                                            : Images.topUpBackgroundLightimage),
                                      )),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.topLeft,
                                    child: Row(
                                      children: [
                                        controller.orderUser.profilePic != null
                                            ? Container(
                                                width: 80.h,
                                                height: 80.h,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    width: 2.h,
                                                    color:
                                                        AppColors.isDarkMode()
                                                            ? AppColors
                                                                .whitePrimary
                                                            : AppColors.black
                                                                .withValues(
                                                                    alpha: 0.1),
                                                  ),
                                                  image: DecorationImage(
                                                    image: NetworkImage(
                                                      controller.orderUser
                                                          .profilePic!,
                                                    ),
                                                    fit: BoxFit.fill,
                                                  ),
                                                  shape: BoxShape.circle,
                                                ),
                                              )
                                            : svgAssetImage(
                                                AppColors.isDarkMode()
                                                    ? Images.iconBlankProfile
                                                    : Images
                                                        .iconBlankProfileLight,
                                                height: 80.h,
                                                width: 80.h,
                                              ),
                                        12.width,
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              width: 240.w,
                                              child: (controller
                                                          .orderUser.fullName ??
                                                      "-")
                                                  .toText(
                                                fontSize: 16,
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                    : AppColors.darkPrimary,
                                                fontWeight: w600,
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                svgAssetImage(
                                                  Images.iconStar,
                                                ),
                                                3.width,
                                                "${controller.orderUser.reviewsSum} (${controller.orderUser.reviewsCount})"
                                                    .toText(
                                                  fontSize: 10,
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.whitePrimary
                                                      : AppColors.darkPrimary,
                                                  fontWeight: w400,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ).paddingSymmetric(
                                        horizontal: 16.w, vertical: 16.h),
                                  ),
                                ],
                              ),
                            ),
                            12.height,
                            // this is Greeen Container with car image
                            Container(
                              height: 65.h,
                              width: screenWidth,
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 5.h,
                              ),
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                    image:
                                        AssetImage(Images.carDetailBackground),
                                    fit: BoxFit.cover),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.darkPrimary,
                                      borderRadius: BorderRadius.circular(
                                        3,
                                      ),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        vertical: 2.h, horizontal: 6.w),
                                    child: (controller
                                                .selectedOrder
                                                .selectedDriver
                                                ?.carDetail
                                                ?.registrationNumber ??
                                            "-")
                                        .toText(
                                      fontSize: 16,
                                      color: AppColors.whitePrimary,
                                      fontWeight: w700,
                                    ),
                                  ),
                                  8.height,
                                  SizedBox(
                                    width: 220.w,
                                    child: (controller
                                                .selectedOrder
                                                .selectedDriver
                                                ?.carDetail
                                                ?.name ??
                                            "-")
                                        .toText(
                                      fontSize: 12,
                                      textAlign: TextAlign.start,
                                      color: AppColors.darkPrimary,
                                      fontWeight: w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            8.height,
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              decoration: BoxDecoration(
                                border: AppColors.isDarkMode()
                                    ? null
                                    : Border.all(
                                        color: AppColors.black
                                            .withValues(alpha: 0.1)),
                                color: AppColors.isDarkMode()
                                    ? AppColors.darkSecondary
                                    : AppColors.whitePrimary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                children: [
                                  16.height,
                                  RideDetailHistoryTile(
                                      title: Constants.fareText.tr,
                                      value: currencyString(
                                          (controller.selectedOrder.finalRate ??
                                              "-"))),
                                  RideDetailHistoryTile(
                                      title: Constants.durationText.tr,
                                      value: controller
                                              .selectedOrder.totalRideTime ??
                                          "-"),
                                  RideDetailHistoryTile(
                                      title: Constants.timeRequested.tr,
                                      value: DateAndTimeFormate
                                          .formatTimeFromTimestampHHMMA(
                                              controller
                                                  .selectedOrder.createdDate)),
                                  RideDetailHistoryTile(
                                      title: Constants.totalDistance.tr,
                                      value:
                                          (controller.selectedOrder.distance ??
                                                  "-") +
                                              (controller.selectedOrder
                                                      .distanceType ??
                                                  "")),
                                  RideDetailHistoryTile(
                                      title: Constants.dateRequested.tr,
                                      value: DateAndTimeFormate
                                          .formatDateToDayMonthYear(controller
                                              .selectedOrder.createdDate)),
                                  RideDetailHistoryTile(
                                    title: Constants.payBy.tr,
                                    value:
                                        controller.selectedOrder.paymentType ==
                                                ""
                                            ? "-"
                                            : (controller.selectedOrder
                                                    .paymentType ??
                                                "-"),
                                  ),
                                  controller.selectedOrder.status ==
                                          StaticStrings.completedText
                                      ? RideDetailHistoryTile(
                                          title: Constants.pointsText.tr,
                                          value: controller.selectedOrder
                                                      .ridePoints ==
                                                  ""
                                              ? "0"
                                              : (controller.selectedOrder
                                                      .ridePoints ??
                                                  "0"),
                                        )
                                      : SizedBox(),
                                ],
                              ),
                            ),
                            controller.selectedOrder.status ==
                                    StaticStrings.completedText
                                ? Column(
                                    children: [
                                      controller.reviewCustomerModel.rating ==
                                              null
                                          ? Column(
                                              children: [
                                                (controller.passengerRating == 1
                                                        ? Constants.awfulText.tr
                                                        : controller.passengerRating ==
                                                                2
                                                            ? Constants
                                                                .badText.tr
                                                            : controller.passengerRating ==
                                                                    3
                                                                ? Constants
                                                                    .fineText.tr
                                                                : controller.passengerRating ==
                                                                        4
                                                                    ? Constants
                                                                        .goodText
                                                                        .tr
                                                                    : controller.passengerRating ==
                                                                            5
                                                                        ? Constants
                                                                            .excellentText
                                                                            .tr
                                                                        : Constants
                                                                            .howWasTheTrip
                                                                            .tr)
                                                    .toText(
                                                      fontSize: 22,
                                                      fontWeight: w400,
                                                      textAlign:
                                                          TextAlign.center,
                                                      overflow:
                                                          TextOverflow.visible,
                                                      color:
                                                          AppColors.isDarkMode()
                                                              ? AppColors
                                                                  .whitePrimary
                                                              : AppColors
                                                                  .darkPrimary,
                                                    )
                                                    .paddingOnly(
                                                        top: 36.h,
                                                        bottom: 10.h),
                                                AddRatingWidget(
                                                  initialRating: controller
                                                      .passengerRating,
                                                  onRatingUpdate: (value) =>
                                                      controller
                                                          .setPassengerRating(
                                                              value),
                                                ).paddingOnly(bottom: 40.h),
                                                CustomTextField(
                                                  hintText: Constants
                                                      .reviewOptional.tr,
                                                  maxLine: 5,
                                                  textInputAction:
                                                      TextInputAction.done,
                                                  controller: controller
                                                      .commentController,
                                                ).paddingOnly(
                                                    bottom: controller
                                                                .passengerRating ==
                                                            0
                                                        ? 100.h
                                                        : 40.h),
                                                controller.passengerRating == 0
                                                    ? SizedBox()
                                                    : PrimaryButton(
                                                        buttonName: Constants
                                                            .submitText.tr
                                                            .toUpperCase(),
                                                        onPressed: () => controller
                                                            .onRatingComplete(),
                                                      ).paddingOnly(
                                                        bottom: 48.h),
                                              ],
                                            )
                                          : Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                16.height,
                                                Constants.ratingAndReview.tr
                                                    .toText(
                                                  fontSize: 18,
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.whitePrimary
                                                      : AppColors.darkPrimary,
                                                  fontWeight: w600,
                                                ),
                                                12.height,
                                                RatingWidget(
                                                    rating: controller
                                                            .reviewCustomerModel
                                                            .rating ??
                                                        0.0),
                                                8.height,
                                                controller.reviewCustomerModel
                                                            .comment ==
                                                        null
                                                    ? 12.height
                                                    : (controller
                                                                .reviewCustomerModel
                                                                .comment ??
                                                            '')
                                                        .toText(
                                                          fontSize: 18,
                                                          color: AppColors
                                                                  .isDarkMode()
                                                              ? AppColors
                                                                  .whitePrimary
                                                              : AppColors
                                                                  .darkPrimary,
                                                          fontWeight: w400,
                                                        )
                                                        .paddingOnly(
                                                            bottom: 20.h),
                                              ],
                                            ).centerLeft,
                                    ],
                                  )
                                : 16.height,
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

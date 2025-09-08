import 'package:driver/controllers/live_tracking_controller.dart';
import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/live_location_tracking_screen/components/cancel_reason_bottomsheet.dart';
import 'package:driver/views/screens/live_location_tracking_screen/components/rider_ratings_bottomsheet.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

showCancelOrderBottomSheet(LiveTrackingController controller) {
  showModalBottomSheet(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(33),
        topRight: Radius.circular(33),
      ),
    ),
    isDismissible: true,
    backgroundColor:
        AppColors.isDarkMode() ? AppColors.darkPrimary : AppColors.whitePrimary,
    context: navigatorKey.currentContext!,
    useSafeArea: true,
    builder: (BuildContext context) {
      return Wrap(
        alignment: WrapAlignment.center,
        children: [
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  "${Constants.cancelOrder.tr}?".toText(
                    color: AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.darkPrimary,
                    fontSize: 18,
                    fontWeight: w700,
                  ),
                  CrossButton(),
                ],
              ),
              20.height,
              // Bidding user Card
              Container(
                height: 110.h,
                decoration: BoxDecoration(
                  border: AppColors.isDarkMode()
                      ? null
                      : Border.all(
                          color: AppColors.black.withValues(alpha: 0.1)),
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
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Row(
                        children: [
                          controller.bidingUserModel.profilePic != null
                              ? Container(
                                  width: 80.h,
                                  height: 80.h,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      width: 2.h,
                                      color: AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.black
                                              .withValues(alpha: 0.1),
                                    ),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        controller.bidingUserModel.profilePic!,
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                )
                              : svgAssetImage(
                                  AppColors.isDarkMode()
                                      ? Images.iconBlankProfile
                                      : Images.iconBlankProfileLight,
                                  height: 80.h,
                                  width: 80.h,
                                ),
                          12.width,
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 240.w,
                                child:
                                    (controller.bidingUserModel.fullName ?? "-")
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
                                  "${controller.bidingUserModel.reviewsSum} (${controller.bidingUserModel.reviewsCount})"
                                      .toText(
                                    fontSize: 10,
                                    color: AppColors.isDarkMode()
                                        ? AppColors.whitePrimary
                                        : AppColors.darkPrimary,
                                    fontWeight: w400,
                                  ),
                                ],
                              ),
                              (controller.bidingUserModel.reviewsCount ?? 0) > 0
                                  ? Constants.tapToViewRiderDetail.tr
                                      .toText(
                                        fontSize: 14,
                                        color: AppColors.greenPrimary,
                                        fontWeight: w400,
                                      )
                                      .paddingOnly(top: 5.h)
                                  : SizedBox(),
                            ],
                          ).expanded,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              (currencyString(
                                      controller.orderModel.finalRate ?? ""))
                                  .toString()
                                  .toText(
                                    fontSize: 16,
                                    fontWeight: w700,
                                    color: AppColors.isDarkMode()
                                        ? AppColors.whitePrimary
                                        : AppColors.darkPrimary,
                                  ),
                              4.height,
                              "~${controller.orderModel.distance} ${controller.orderModel.distanceType}"
                                  .toText(
                                fontSize: 16,
                                fontWeight: w700,
                                color: (AppColors.isDarkMode()
                                        ? AppColors.whitePrimary
                                        : AppColors.darkPrimary)
                                    .withValues(alpha: 0.5),
                              ),
                            ],
                          ),
                        ],
                      ).onPress(() async {
                        if ((controller.bidingUserModel.reviewsCount ?? 0) >
                            0) {
                          await controller.getRiderRating();
                          Get.back();
                          riderRatingBottomsheet();
                        }
                      }).paddingSymmetric(horizontal: 16.w, vertical: 16.h),
                    ),
                  ],
                ),
              ),
              20.height,
              // Contact Button
              Row(
                children: [
                  _renderBox(
                      Images.iconPhone,
                      Constants.contactPassenger.tr,
                      () => controller.openDialer(controller
                              .bidingUserModel.countryCode! +
                          controller.bidingUserModel.phoneNumber!)).expanded,
                  7.width,
                  _renderBox(Images.iconCancelOrder, Constants.cancelOrder.tr,
                      () {
                    Get.back();
                    showCancelReasonBottomsheet();
                  }).expanded,
                ],
              ),
              12.height,
              PrimaryButton(
                  buttonName: Constants.waitForRider.tr.toUpperCase(),
                  onPressed: () => Get.back()),
            ],
          ).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
        ],
      ).paddingOnly(bottom: MediaQuery.of(context).viewInsets.bottom);
    },
  );
}

Widget _renderBox(String icon, String title, VoidCallback onTap) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 42.w, vertical: 10.h),
    alignment: Alignment.center,
    decoration: BoxDecoration(
        color: AppColors.isDarkMode()
            ? AppColors.darkSecondary
            : AppColors.greyPrimary,
        borderRadius: BorderRadius.circular(8)),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.topRight,
          children: [
            Container(
              height: 42.h,
              width: 42.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  gradient: AppColors.transactionGradient,
                  shape: BoxShape.circle),
              child: svgAssetImage(icon),
            ),
            Container(
              height: 8.h,
              width: 8.h,
              margin: EdgeInsets.only(top: 3.h, right: 3.w),
              decoration: BoxDecoration(
                  color: AppColors.redSecondary,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.darkPrimary,
                    width: 1.w,
                  )),
            ),
          ],
        ),
        8.height,
        title.toText(
            color: AppColors.isDarkMode()
                ? AppColors.whitePrimary
                : AppColors.darkPrimary,
            fontSize: 12,
            fontWeight: w400)
      ],
    ),
  ).onPress(onTap);
}

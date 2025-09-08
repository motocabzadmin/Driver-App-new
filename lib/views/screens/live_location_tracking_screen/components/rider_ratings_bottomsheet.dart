import 'package:driver/controllers/live_tracking_controller.dart';
import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/date_and_time_formate.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/custom_divider.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/rating_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

riderRatingBottomsheet() {
  showModalBottomSheet(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(33),
        topRight: Radius.circular(33),
      ),
    ),
    isDismissible: true,
    isScrollControlled: true,
    backgroundColor:
        AppColors.isDarkMode() ? AppColors.darkPrimary : AppColors.whitePrimary,
    context: navigatorKey.currentContext!,
    useSafeArea: true,
    builder: (BuildContext context) {
      return GetBuilder<LiveTrackingController>(builder: (controller) {
        return PopScope(
          onPopInvokedWithResult: (didPop, result) =>
              controller.setSelectedReason(Constants.selectReason),
          child: Stack(
            alignment: Alignment.topCenter,
            clipBehavior: Clip.none,
            children: <Widget>[
              SizedBox(
                height: screenHeight * 0.6,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    20.height,
                    CrossButton().paddingSymmetric(horizontal: 16.w),
                    60.height,
                    (controller.bidingUserModel.fullName ?? "").toText(
                      fontSize: 20,
                      color: AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.black,
                      fontWeight: w600,
                    ),
                    20.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Container(
                          height: 67.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: AppColors.isDarkMode()
                                  ? AppColors.darkSecondary
                                  : AppColors.greyPrimary,
                              borderRadius: BorderRadius.circular(8)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              "${controller.totalRides}".toText(
                                fontSize: 16,
                                color: AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.black,
                                fontWeight: w500,
                              ),
                              5.height,
                              Constants.totalRides.tr.toText(
                                color: AppColors.isDarkMode()
                                    ? AppColors.darkQuinary
                                    : AppColors.black.withValues(alpha: 0.5),
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                        ).expanded,
                        20.width,
                        Container(
                          height: 67.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: AppColors.isDarkMode()
                                  ? AppColors.darkSecondary
                                  : AppColors.greyPrimary,
                              borderRadius: BorderRadius.circular(8)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  svgAssetImage(Images.iconStar,
                                      height: 16.h, width: 16.h),
                                  5.width,
                                  "${controller.bidingUserModel.reviewsSum}"
                                      .toText(
                                    fontSize: 16,
                                    color: AppColors.isDarkMode()
                                        ? AppColors.whitePrimary
                                        : AppColors.black,
                                    fontWeight: w500,
                                  ),
                                ],
                              ),
                              5.height,
                              Constants.totalRating.tr.toText(
                                color: AppColors.isDarkMode()
                                    ? AppColors.darkQuinary
                                    : AppColors.black.withValues(alpha: 0.5),
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                        ).expanded,
                      ],
                    ).paddingSymmetric(horizontal: 16.w),
                    20.height,
                    Container(
                      width: screenWidth,
                      decoration: BoxDecoration(
                        color: AppColors.isDarkMode()
                            ? AppColors.darkSecondary
                            : AppColors.greyPrimary,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Constants.ratingAndReview.tr
                              .toText(
                                color: AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.black,
                                fontSize: 18,
                                fontWeight: w600,
                              )
                              .paddingSymmetric(
                                  horizontal: 16.w, vertical: 16.h),
                          6.height,
                          ListView.separated(
                              physics: AlwaysScrollableScrollPhysics(),
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              itemCount:
                                  controller.reviewCustomerModelList.length,
                              separatorBuilder: (context, index) {
                                return ListDivider();
                              },
                              itemBuilder: (context, index) {
                                final reviewCustomerModel =
                                    controller.reviewCustomerModelList[index];
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    RatingWidget(
                                        rating:
                                            reviewCustomerModel.rating ?? 0.0),
                                    8.height,
                                    reviewCustomerModel.comment == null ||
                                            reviewCustomerModel.comment == ""
                                        ? SizedBox()
                                        : reviewCustomerModel.comment!
                                            .toText(
                                              color: AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors.black,
                                              fontSize: 14,
                                              fontWeight: w500,
                                            )
                                            .paddingOnly(bottom: 8.h),
                                    "${reviewCustomerModel.reviewerName ?? Constants.anonymous.tr} . ${DateAndTimeFormate.timeAgo(reviewCustomerModel.date)}"
                                        .toText(
                                      fontSize: 10,
                                      fontWeight: w400,
                                      color: AppColors.isDarkMode()
                                          ? AppColors.darkQuinary
                                          : AppColors.darkPrimary,
                                    )
                                  ],
                                ).paddingSymmetric(
                                    horizontal: 16.w, vertical: 6.h);
                              }).expanded,
                          20.height,
                        ],
                      ),
                    ).expanded,
                  ],
                ),
              ),
              Positioned(
                top: 0,
                child: Container(
                  alignment: Alignment.topRight,
                  height: screenHeight * 0.4,
                  // width: screenWidth,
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
              Positioned(
                top: -50.h,
                child: controller.bidingUserModel.profilePic != null
                    ? Container(
                        width: 140.h,
                        height: 140.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 2.h,
                            color: AppColors.isDarkMode()
                                ? AppColors.whitePrimary
                                : AppColors.black.withValues(alpha: 0.1),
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
                    : Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 2.h,
                            color: AppColors.isDarkMode()
                                ? AppColors.whitePrimary
                                : AppColors.black.withValues(alpha: 0.1),
                          ),
                          color: AppColors.isDarkMode()
                              ? AppColors.darkPrimary
                              : AppColors.whitePrimary,
                          shape: BoxShape.circle,
                        ),
                        child: svgAssetImage(
                          AppColors.isDarkMode()
                              ? Images.iconBlankProfile
                              : Images.iconBlankProfileLight,
                          height: 140.h,
                          width: 140.h,
                        ),
                      ),
              ),
            ],
          ),
        );
      });
    },
  );
}

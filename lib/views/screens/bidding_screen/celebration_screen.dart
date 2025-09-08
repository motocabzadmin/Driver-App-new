import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/custom_models/live_tracking_screen_navigation_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/screens/home_screen/components/bidding_customer_card.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/play_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class CelebrationScreen extends StatefulWidget {
  const CelebrationScreen({super.key});

  @override
  State<CelebrationScreen> createState() => _CelebrationScreenState();
}

class _CelebrationScreenState extends State<CelebrationScreen> {
  @override
  void initState() {
    route();
    super.initState();
  }

  route() async {
    NotificationSound.playCongratulationSound();
    await Future.delayed(Duration(seconds: 7), () {
      if (Get.currentRoute != RouterHelper.liveLocationTrackingScreen) {
        LiveTrackingScreenNavigationModel args =
            Get.arguments as LiveTrackingScreenNavigationModel;
        Get.offAllNamed(RouterHelper.liveLocationTrackingScreen,
            arguments: args);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    LiveTrackingScreenNavigationModel args =
        Get.arguments as LiveTrackingScreenNavigationModel;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: SafeArea(
        child: PopScope(
          canPop: false,
          child: Scaffold(
            backgroundColor: AppColors.isDarkMode()
                ? AppColors.darkTertiary
                : AppColors.celebrationBackgroundColor,
            body: Stack(
              children: [
                LottieBuilder.asset(
                  Images.iconCelebration,
                  fit: BoxFit.cover,
                  height: screenHeight * 0.8,
                  width: screenWidth,
                ),
                SizedBox(
                  height: screenHeight,
                  child: Column(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Constants.rideAssigned.tr
                                .toText(
                                  fontSize: 18,
                                  fontWeight: w400,
                                  textAlign: TextAlign.center,
                                  color: AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                      : AppColors.darkPrimary,
                                )
                                .paddingOnly(top: 50.h),
                            114.height,
                            Container(
                              height: 215.h,
                              width: 215.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.greenPrimary,
                                shape: BoxShape.circle,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 190.h,
                                    child: FittedBox(
                                      child: (args.orderModel.orderType ==
                                                  StaticStrings.instantText
                                              ? Constants
                                                  .youHaveSecuredTheRide.tr
                                              : Constants.youHaveWonTheBid.tr)
                                          .toText(
                                        fontSize: 16,
                                        fontWeight: w700,
                                        color: AppColors.whitePrimary,
                                      ),
                                    ),
                                  ),
                                  16.height,
                                  // Accepted Bid Value
                                  currencyString("${args.orderModel.finalRate}")
                                      .toText(
                                    fontSize: 28,
                                    fontWeight: w700,
                                    color: AppColors.whitePrimary,
                                  ),
                                ],
                              ),
                            ),
                            16.height,
                            Constants.congratulationsText.tr.toText(
                              fontSize: 20,
                              fontWeight: w700,
                              color: AppColors.isDarkMode()
                                  ? AppColors.whitePrimary
                                  : AppColors.darkPrimary,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: screenHeight * 0.28,
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 24.h),
                        decoration: BoxDecoration(
                          color: AppColors.isDarkMode()
                              ? AppColors.darkPrimary
                              : AppColors.whitePrimary,
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(33),
                            topLeft: Radius.circular(33),
                          ),
                        ),
                        child: Column(
                          children: [
                            BiddingCustomerCard(
                              imageString:
                                  args.bidingUserModel.profilePic ?? '',
                              fullName: args.bidingUserModel.fullName ?? '-',
                              rating: args.bidingUserModel.reviewsSum ??
                                  0.0, // It Must be 0-5 in between
                              ratingCount:
                                  args.bidingUserModel.reviewsCount ?? 0,
                              currentBid: args.orderModel.finalRate!,
                              distance:
                                  "${args.orderModel.distance} ${args.orderModel.distanceType}",
                            ),
                            20.height,
                            // Location Widget
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 20.h, horizontal: 14.w),
                              decoration: BoxDecoration(
                                border: AppColors.isDarkMode()
                                    ? null
                                    : Border.all(
                                        color: AppColors.black
                                            .withValues(alpha: 0.1)),
                                color: AppColors.isDarkMode()
                                    ? AppColors.darkSecondary
                                    : AppColors.greyPrimary
                                        .withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  svgAssetImage(AppColors.isDarkMode()
                                      ? Images.iconDistanceLocation
                                      : Images.iconDistanceLocationLight),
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
                                        width: 330.w,
                                        child: (args.orderModel
                                                    .sourceLocationName ??
                                                '-')
                                            .toText(
                                          fontSize: 14,
                                          fontWeight: w400,
                                          overflow: TextOverflow.ellipsis,
                                          color: AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                              : AppColors.darkPrimary,
                                        ),
                                      ),
                                      16.height,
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
                                        width: 330.w,
                                        child: (args.orderModel
                                                    .destinationLocationName ??
                                                '-')
                                            .toText(
                                          fontSize: 14,
                                          fontWeight: w400,
                                          overflow: TextOverflow.ellipsis,
                                          color: AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                              : AppColors.darkPrimary,
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

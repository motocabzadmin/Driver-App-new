import 'dart:io';

import 'package:driver/helper/debouncer.dart';
import 'package:driver/models/my_income_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/my_income_screens/components/trip_detail_row.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/border_extension.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';

class TripDetailScreen extends StatefulWidget {
  const TripDetailScreen({super.key});

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen> {
  final ScreenshotController _screenshotController = ScreenshotController();
  final debouncer = DeBouncer(milliseconds: 1000);
  Transactions transaction = Transactions();
  bool? isLoading;

  @override
  void initState() {
    super.initState();
    transaction = Get.arguments as Transactions;
  }

  @override
  void dispose() {
    debouncer.dispose();
    super.dispose();
  }

  void _shareRideDetails() {
    _setLoading(true);
    debouncer.run(() async {
      try {
        final image = await _screenshotController.capture();
        if (image != null) {
          final directory = await getTemporaryDirectory();
          final imagePath = File('${directory.path}/ride_details.png');
          await imagePath.writeAsBytes(image);

          // Convert the file to an XFile
          final xFile = XFile(imagePath.path);
          _setLoading(false);

          // Share the image
          final params = ShareParams(files: [xFile],
              text: Constants.checkOutMyRideDetails.tr);
          await SharePlus.instance.share(params);
        }
      } catch (e) {
        _setLoading(false);
        debugPrint("Error capturing or sharing image: $e");
      }
    });
  }

  _setLoading(bool value) {
    setState(() {
      isLoading = value;
      if (value == false) {
        Get.back();
      } else if (value == true) {
        loaderDialog();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // final controller = Get.find<MyIncomesController>();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: transaction.orderAmount == null
          ? SizedBox()
          : SafeArea(
              top: false,
              child: Scaffold(
                backgroundColor: AppColors.isDarkMode()
                    ? AppColors.black
                    : AppColors.whitePrimary.withValues(alpha: 0.9),
                appBar: PreferredSize(
                  preferredSize: Size.fromHeight(0), // here the desired height
                  child: BlankAppBar(
                    isBackgroundTransparent: true,
                  ),
                ),
                body: Column(
                  children: [
                    30.height,
                    ShareButton().onPress(() => _shareRideDetails()).center,
                    20.height,
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.only(bottom: 20.h),
                          child: Screenshot(
                            controller: _screenshotController,
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16.w, vertical: 50.h),
                                decoration: BoxDecoration(
                                  color: AppColors.isDarkMode()
                                      ? AppColors.darkSecondary
                                      : AppColors.whitePrimary,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    // 50.height,
                                    Container(
                                      height: 100.h,
                                      width: 100.h,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.greenPrimary,
                                      ),
                                      child:
                                          svgAssetImage(Images.iconTripRecipt),
                                    ),
                                    10.height,
                                    Constants.tripDetails.tr.toText(
                                      fontSize: 18,
                                      fontWeight: w400,
                                      color: (AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                              : AppColors.darkPrimary)
                                          .withValues(alpha: 0.8),
                                    ),
                                    30.height,
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 15.w, vertical: 15.h),
                                      decoration: BoxDecoration(
                                        borderRadius: borderRadiusCircular(10),
                                        border: Border.all(
                                          color: AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                                  .withValues(alpha: 0.15)
                                              : AppColors.black
                                                  .withValues(alpha: 0.1),
                                        ),
                                      ),
                                      child: Column(
                                        children: [
                                          TripDetailRow(
                                              title: Constants.fareText.tr,
                                              value: currencyString(
                                                  "${transaction.orderAmount}")),
                                          TripDetailRow(
                                              title: Constants.serviceFee.tr,
                                              value: currencyString(
                                                  "${transaction.serviceFee}")),
                                          TripDetailRow(
                                              title: Constants.yourEarnings.tr,
                                              value: currencyString(
                                                  "${transaction.yourEarnings}")),
                                          TripDetailRow(
                                              title: Constants.durationText.tr,
                                              value: '${transaction.duration}'),
                                          TripDetailRow(
                                              title: Constants.totalDistance.tr,
                                              value:
                                                  '${transaction.totalDistance}${Constants.distanceType.toUpperCase()}'),
                                          TripDetailRow(
                                              title: Constants.timeRequested.tr,
                                              value:
                                                  '${transaction.timeRequested}'),
                                          TripDetailRow(
                                              title: Constants.dateRequested.tr,
                                              value:
                                                  '${transaction.dateRequested}'),
                                          TripDetailRow(
                                              title: Constants.pointsEarned.tr,
                                              value:
                                                  '${transaction.points ?? 0} ${Constants.pointsText.tr}'),
                                        ],
                                      ),
                                    ),
                                    66.height,
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          child: Container(
                            height: 42.h,
                            width: 138.w,
                            // alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: borderRadiusCircular(50),
                              color: AppColors.greenPrimary,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                svgAssetImage(Images.iconBackTripDetail,
                                    height: 24.h, width: 24.h),
                                5.width,
                                Constants.goBack.tr.toText(
                                  fontSize: 16,
                                  color: AppColors.whitePrimary,
                                  fontWeight: w400,
                                )
                              ],
                            ),
                          ).onPress(() => Get.back()),
                        ),
                      ],
                    ),
                  ],
                ).paddingSymmetric(horizontal: 16.w),
              ),
            ),
    );
  }
}

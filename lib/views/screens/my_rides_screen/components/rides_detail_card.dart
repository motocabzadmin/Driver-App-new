import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RideDetailsCard extends StatelessWidget {
  final String date;
  final String pickupLocation;
  final String dropoffLocation;
  final String amount;

  const RideDetailsCard({
    super.key,
    required this.date,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Date and Amount row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            date.toText(
              color: AppColors.greyQuaternary,
              fontSize: 12,
              fontWeight: w400,
            ),
            currencyString(amount).toText(
              color: AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : AppColors.darkPrimary,
              fontSize: 14,
              fontWeight: w400,
            )
          ],
        ),
        10.height,
        // Pickup and Drop-off info
        SizedBox(
          height: 88.h,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Constants.pickUp.tr.toText(
                    fontSize: 10,
                    fontWeight: w400,
                    color: AppColors.isDarkMode()
                        ? AppColors.darkQuinary
                        : AppColors.black.withValues(alpha: 0.5),
                  ),
                  // Pickup Location
                  SizedBox(
                    width: 330.w,
                    child: pickupLocation.toText(
                      fontSize: 14,
                      fontWeight: w400,
                      overflow: TextOverflow.ellipsis,
                      color: AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.darkPrimary,
                    ),
                  ),
                  Spacer(),
                  Constants.dropOff.tr.toText(
                    fontSize: 10,
                    fontWeight: w400,
                    color: AppColors.isDarkMode()
                        ? AppColors.darkQuinary
                        : AppColors.black.withValues(alpha: 0.5),
                  ),
                  4.height,
                  // Drop Off Location
                  SizedBox(
                    width: 330.w,
                    child: dropoffLocation.toText(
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
    );
  }
}

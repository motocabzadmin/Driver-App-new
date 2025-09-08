import 'package:driver/models/order_model/sub_model/driver_bid_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:flutter/material.dart';

class RecentBidCard extends StatelessWidget {
  const RecentBidCard(
      {super.key,
      required this.driver,
      required this.distance,
      required this.distanceType});
  final DriverBidsModel driver;
  final String distance;
  final String distanceType;

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 95.w,
      height: 44.h,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color:
            AppColors.isDarkMode() ? AppColors.black : AppColors.whitePrimary,
        border: AppColors.isDarkMode()
            ? null
            : Border.all(color: AppColors.black.withValues(alpha: 0.1)),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: (AppColors.isDarkMode()
                    ? AppColors.whitePrimary
                    : AppColors.darkPrimary)
                .withValues(alpha: 0.25), // Shadow color with opacity
            blurRadius: 4, // Spread the shadow (matches "4px" in the CSS)
            offset: Offset(0, 0), // Horizontal and vertical offsets
          ),
        ],
      ),
      child: Row(
        children: [
          driver.image == null
              ? svgAssetImage(
                  AppColors.isDarkMode()
                      ? Images.iconBlankProfile
                      : Images.iconBlankProfileLight,
                  height: 20.h,
                  width: 20.h,
                )
              : CircleAvatar(
                  backgroundImage: NetworkImage(driver.image!),
                  radius: 10,
                ),
          5.width,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                // width: 45.w,
                child: driver.driverName.toString().toText(
                      fontSize: 12,
                      fontWeight: w400,
                      color: AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.darkPrimary,
                    ),
              ),
              6.height,
              SizedBox(
                // width: 45.w,
                child: currencyString("${driver.bidAmount?.toStringAsFixed(0)}")
                    .toText(
                  fontSize: 10,
                  fontWeight: w400,
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

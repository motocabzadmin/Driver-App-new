import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerCard extends StatelessWidget {
  const CustomerCard(
      {super.key,
      required this.imageString,
      required this.fullName,
      required this.rating,
      required this.rideCount});
  final String imageString;
  final String fullName;
  final double rating;
  final int rideCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        imageString == ""
            ? svgAssetImage(
                AppColors.isDarkMode()
                    ? Images.iconBlankProfile
                    : Images.iconBlankProfileLight,
                height: 40.h,
                width: 40.h,
              )
            : CircleAvatar(
                backgroundImage: NetworkImage(imageString),
                radius: 20,
              ),
        12.width,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 200.w,
              child: fullName.toText(
                fontSize: 14,
                fontWeight: w700,
                overflow: TextOverflow.visible,
                maxLine: 2,
                color: AppColors.isDarkMode()
                    ? AppColors.whitePrimary
                    : AppColors.darkPrimary,
              ),
            ),
            4.height,
            // Rating
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                svgAssetImage(
                  rating == 0 ? Images.iconBlankStar : Images.iconStar,
                  height: 18.w,
                  width: 18.w,
                ),
                5.width,
                "$rating ($rideCount ${Constants.rides.tr})".toText(
                  fontSize: 14,
                  fontWeight: w400,
                  color: (AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.darkPrimary)
                      .withValues(alpha: 0.5),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

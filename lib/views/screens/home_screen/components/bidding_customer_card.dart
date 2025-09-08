import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/rating_widget.dart';
import 'package:flutter/material.dart';

class BiddingCustomerCard extends StatelessWidget {
  const BiddingCustomerCard({
    super.key,
    this.imageString = "",
    required this.fullName,
    required this.rating,
    required this.ratingCount,
    required this.currentBid,
    required this.distance,
  });
  final String imageString;
  final String fullName;
  final double rating;
  final int ratingCount;
  final String currentBid;
  final String distance;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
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
                    RatingWidget(rating: rating),
                    5.width,
                    "$rating ($ratingCount)".toText(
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
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            currentBid.toString().toText(
                  fontSize: 16,
                  fontWeight: w700,
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary,
                ),
            4.height,
            "~ $distance".toText(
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
    );
  }
}
